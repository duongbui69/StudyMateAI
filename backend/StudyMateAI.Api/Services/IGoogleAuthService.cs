using StudyMateAI.Api.DTOs.Auth;

namespace StudyMateAI.Api;

public enum GoogleLoginStatus { Success, Invalid, ExistingAccount, ConfirmLink, WrongPassword, Unavailable, NeedsEmailProof }

public interface IGoogleAuthService
{
    string? ClientId { get; }
    Task<(GoogleLoginStatus Status, AuthResponseDTO? Response)> LoginAsync(string idToken, string? linkPassword = null);
}
