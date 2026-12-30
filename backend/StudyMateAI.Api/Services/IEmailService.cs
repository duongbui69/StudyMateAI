namespace StudyMateAI.Api;

public interface IEmailService
{
    Task<bool> SendOtpAsync(string email, string otp, bool resetPassword = false);
}
