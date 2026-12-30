namespace StudyMateAI.Api.DTOs.Auth;

public class AuthResponseDTO
{
    public int UserId { get; set; }

    public string FullName { get; set; } = "";

    public string Email { get; set; } = "";

    public string RoleName { get; set; } = "";

    public bool EmailVerified { get; set; }

    public string AccessToken { get; set; } = "";

    public DateTime ExpiresAt { get; set; }
}