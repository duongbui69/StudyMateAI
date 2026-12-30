using System.Security.Cryptography;
using System.Text;
using StudyMateAI.Api.DTOs.Auth;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public class AuthService : IAuthService
{
    private const string ResetType = "ResetPassword";
    private readonly IUserRepository _userRepo;
    private readonly IUserTokenRepository _userTokenRepo;
    private readonly IEmailService _emailService;
    private readonly IJwtService _jwtService;
    private readonly byte[] _otpKey;

    public AuthService(IUserRepository userRepo,
        IUserTokenRepository userTokenRepo,
        IEmailService emailService,
        IJwtService jwtService,
        IConfiguration config)
    {
        _userRepo = userRepo;
        _userTokenRepo = userTokenRepo;
        _emailService = emailService;
        _jwtService = jwtService;
        _otpKey = Convert.FromBase64String(config["Auth:OtpKey"]!);
    }

    public async Task<AuthStatus> RegisterAsync(RegisterDTO request)
    {
        var email = request.Email.Trim().ToLowerInvariant();
        if (Encoding.UTF8.GetByteCount(request.Password) > 72 || request.FullName.Trim().Length < 2)
            return AuthStatus.Invalid;

        if (await _userRepo.EmailExistsAsync(email)) return AuthStatus.Sent;
        var roleId = await _userRepo.GetDefaultRoleIdAsync();
        if (roleId == null) return AuthStatus.Unavailable;

        var user = new User
        {
            Email = email, FullName = request.FullName.Trim(), RoleId = roleId.Value,
            PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.Password, workFactor: 12)
        };
        await _userRepo.AddUserAsync(user);
        return await SendAsync(user, null);
    }

    public async Task<AuthStatus> ResendAsync(ResendOtpDTO request)
    {
        var user = await _userRepo.getByEmailUser(request.Email.Trim().ToLowerInvariant());
        if (user == null || user.EmailVerified || user.Status != "Active") return AuthStatus.Sent;
        return await SendAsync(user, await _userTokenRepo.LatestAsync(user.UserId));
    }

    private async Task<AuthStatus> SendAsync(User user, UserToken? previous, string tokenType = "VerifyEmail")
    {
        var now = DateTime.UtcNow;
        if (previous != null && previous.CreatedAt > now.AddMinutes(-1)) return AuthStatus.TooSoon;
        if (previous != null && previous.UsedAt == null) previous.UsedAt = now;

        var otp = RandomNumberGenerator.GetInt32(1000000).ToString("D6");
        var token = new UserToken
        {
            User = user, TokenType = tokenType, CreatedAt = now, ExpiresAt = now.AddMinutes(10),
            TokenHash = Convert.ToHexString(Hash(user.Email, otp, tokenType))
        };
        _userTokenRepo.Add(token);
        await _userRepo.SaveChangesAsync();
        if (await _emailService.SendOtpAsync(user.Email, otp, tokenType == ResetType)) return AuthStatus.Sent;

        token.UsedAt = DateTime.UtcNow;
        await _userRepo.SaveChangesAsync();
        return AuthStatus.Unavailable;
    }

    private byte[] Hash(string email, string otp, string tokenType)
    {
        return HMACSHA256.HashData(_otpKey, Encoding.UTF8.GetBytes($"{tokenType}:{email}:{otp}"));
    }

    public async Task<AuthStatus> VerifyAsync(VerifyEmailDTO request)
    {
        var user = await _userRepo.getByEmailUser(request.Email.Trim().ToLowerInvariant());
        if (user == null || user.EmailVerified || user.Status != "Active") return AuthStatus.Invalid;
        if (!await ConsumeOtpAsync(user, request.Otp, "VerifyEmail")) return AuthStatus.Invalid;
        user.EmailVerified = true;
        await _userRepo.SaveChangesAsync();
        return AuthStatus.Verified;
    }

    public async Task SendResetOtpAsync(string email)
    {
        var user = await _userRepo.getByEmailUser(email.Trim().ToLowerInvariant());
        if (user == null || !user.EmailVerified || user.Status != "Active" || user.PasswordHash == null)
            return;

        var previous = await _userTokenRepo.LatestAsync(user.UserId, ResetType);
        await SendAsync(user, previous, ResetType);
    }

    public async Task<AuthStatus> ResetPasswordAsync(ResetPasswordDTO request)
    {
        if (string.IsNullOrWhiteSpace(request.NewPassword) || request.NewPassword.Length < 8 ||
            request.NewPassword != request.ConfirmPassword || Encoding.UTF8.GetByteCount(request.NewPassword) > 72)
            return AuthStatus.Invalid;

        var user = await _userRepo.getByEmailUser(request.Email.Trim().ToLowerInvariant());
        if (user == null || !user.EmailVerified || user.Status != "Active" || user.PasswordHash == null)
            return AuthStatus.Invalid;

        if (!await ConsumeOtpAsync(user, request.Otp, ResetType)) return AuthStatus.Invalid;

        user.PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.NewPassword, workFactor: 12);
        await _userRepo.SaveChangesAsync();
        return AuthStatus.PasswordReset;
    }

    // Khi OTP đúng, lưu UsedAt cùng thay đổi tài khoản trong một lần SaveChanges.
    private async Task<bool> ConsumeOtpAsync(User user, string otp, string tokenType)
    {
        var token = await _userTokenRepo.LatestAsync(user.UserId, tokenType);
        var now = DateTime.UtcNow;
        if (token == null || token.UsedAt != null || token.ExpiresAt <= now || token.FailedAttempts >= 5)
            return false;

        if (!CryptographicOperations.FixedTimeEquals(Hash(user.Email, otp, tokenType),
            Convert.FromHexString(token.TokenHash)))
        {
            if (++token.FailedAttempts >= 5) token.UsedAt = now;
            await _userRepo.SaveChangesAsync();
            return false;
        }

        token.UsedAt = now;
        return true;
    }

    public async Task<(AuthResponseDTO? Session, bool RequiresVerification)> LoginAsync(LoginDTO request)
    {
        if (Encoding.UTF8.GetByteCount(request.Password) > 72) return (null, false);
        var user = await _userRepo.getByEmailUser(request.Email.Trim().ToLowerInvariant());
        if (user?.PasswordHash == null || user.Status != "Active" ||
            !BCrypt.Net.BCrypt.Verify(request.Password, user.PasswordHash)) return (null, false);
        if (!user.EmailVerified) return (null, true);
        return (_jwtService.Create(user), false);
    }
}
