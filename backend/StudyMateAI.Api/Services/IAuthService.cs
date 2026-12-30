using StudyMateAI.Api.DTOs.Auth;

namespace StudyMateAI.Api;

public enum AuthStatus { Sent, PasswordReset, Verified, Invalid, Unavailable, TooSoon }

public interface IAuthService
{
    Task SendResetOtpAsync(string email);
    Task<AuthStatus> ResetPasswordAsync(ResetPasswordDTO request);
    Task<AuthStatus> RegisterAsync(RegisterDTO request);
    Task<AuthStatus> ResendAsync(ResendOtpDTO request);
    Task<AuthStatus> VerifyAsync(VerifyEmailDTO request);
    Task<(AuthResponseDTO? Session, bool RequiresVerification)> LoginAsync(LoginDTO request);
}
