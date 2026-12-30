using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.DTOs.Auth;

namespace StudyMateAI.Api;

[ApiController]
[Route("api/auth")]
[EnableRateLimiting("auth")]
public class AuthController : ControllerBase
{
    private readonly IAuthService _authService;

    public AuthController(IAuthService authService)
    {
        _authService = authService;
    }

    [HttpPost("register")]
    public Task<IActionResult> Register(RegisterDTO request)
    {
        return RespondAsync(_authService.RegisterAsync(request));
    }

    [HttpPost("resend-otp")]
    public Task<IActionResult> Resend(ResendOtpDTO request)
    {
        return RespondAsync(_authService.ResendAsync(request));
    }

    [HttpPost("verify-email")]
    public Task<IActionResult> Verify(VerifyEmailDTO request)
    {
        return RespondAsync(_authService.VerifyAsync(request));
    }

    [HttpPost("forgot-password")]
    public IActionResult ForgotPassword(ForgotPasswordDTO request, [FromServices] PasswordResetQueue queue)
    {
        if (!queue.TryEnqueue(request.Email))
            return StatusCode(503, new { message = "Hệ thống đang bận. Vui lòng thử lại sau." });

        return Accepted(new { message = "Nếu tài khoản đủ điều kiện, bạn sẽ nhận được OTP qua email. Vui lòng chờ 60 giây trước khi yêu cầu lại." });
    }

    [HttpPost("reset-password")]
    public Task<IActionResult> ResetPassword(ResetPasswordDTO request)
    {
        if (System.Text.Encoding.UTF8.GetByteCount(request.NewPassword) > 72)
            return Task.FromResult<IActionResult>(BadRequest(new { message = "Mật khẩu vượt quá 72 byte UTF-8." }));

        return RespondAsync(_authService.ResetPasswordAsync(request));
    }

    [HttpGet("google/client-id")]
    public IActionResult GoogleClientId([FromServices] IGoogleAuthService google)
    {
        return Ok(new { clientId = google.ClientId });
    }

    [HttpPost("google")]
    public async Task<ActionResult<AuthResponseDTO>> GoogleLogin(
        GoogleLoginDTO request, [FromServices] IGoogleAuthService google)
    {
        try
        {
            var result = await google.LoginAsync(request.IdToken, request.LinkPassword);
            return result.Status switch
            {
                GoogleLoginStatus.Success => Ok(result.Response),
                GoogleLoginStatus.ConfirmLink => Conflict(new { code = "GOOGLE_LINK_REQUIRED", message = "Nhập mật khẩu StudyMate AI để liên kết Google." }),
                GoogleLoginStatus.WrongPassword => Unauthorized(new { message = "Mật khẩu StudyMate AI không đúng." }),
                GoogleLoginStatus.ExistingAccount => Conflict(new { message = "Email đã đăng ký. Hãy đăng nhập bằng phương thức ban đầu." }),
                GoogleLoginStatus.NeedsEmailProof => BadRequest(new { message = "Với email ngoài Gmail hoặc Google Workspace, hãy đăng ký bằng email và xác thực OTP." }),
                GoogleLoginStatus.Unavailable => StatusCode(503, new { message = "Đăng nhập Google chưa sẵn sàng." }),
                _ => Unauthorized(new { message = "Thông tin Google không hợp lệ hoặc tài khoản không hoạt động." })
            };
        }
        catch (DbUpdateConcurrencyException)
        {
            return Conflict(new { message = "Tài khoản đã thay đổi. Vui lòng đăng nhập lại." });
        }
        catch (DbUpdateException ex) when (ex.InnerException is SqlException { Number: 2601 or 2627 })
        {
            return Conflict(new { message = "Tài khoản đã được tạo. Vui lòng đăng nhập lại." });
        }
    }

    [HttpPost("login")]
    public async Task<ActionResult<AuthResponseDTO>> Login(LoginDTO request)
    {
        var result = await _authService.LoginAsync(request);
        if (result.RequiresVerification)
            return StatusCode(403, new { code = "EMAIL_NOT_VERIFIED", message = "Vui lòng xác thực email." });
        if (result.Session == null)
            return Unauthorized(new { message = "Email hoặc mật khẩu không đúng hoặc tài khoản đã bị khóa." });
        return Ok(result.Session);
    }

    private async Task<IActionResult> RespondAsync(Task<AuthStatus> action)
    {
        try
        {
            return await action switch
            {
                AuthStatus.Sent => Ok(new { message = "Nếu yêu cầu hợp lệ, hãy kiểm tra email. Dùng gửi lại OTP nếu đã đăng ký." }),
                AuthStatus.PasswordReset => Ok(new { message = "Đã đặt lại mật khẩu. Hãy đăng nhập bằng mật khẩu mới." }),
                AuthStatus.Verified => Ok(new { message = "Xác thực thành công. Bạn có thể đăng nhập." }),
                AuthStatus.TooSoon => StatusCode(429, new { message = "Mỗi lần gửi OTP phải cách nhau ít nhất 60 giây." }),
                AuthStatus.Unavailable => Problem("Dịch vụ xác thực chưa sẵn sàng. Hãy thử gửi lại OTP sau.", statusCode: 503),
                _ => BadRequest(new { message = "Dữ liệu không hợp lệ hoặc OTP đã hết hiệu lực." })
            };
        }
        catch (DbUpdateConcurrencyException)
        {
            return Conflict("Yêu cầu đã thay đổi. Hãy thử lại.");
        }
        catch (DbUpdateException ex) when (ex.InnerException is SqlException { Number: 2601 or 2627 })
        {
            return Conflict("Yêu cầu trùng lặp.");
        }
    }
}
