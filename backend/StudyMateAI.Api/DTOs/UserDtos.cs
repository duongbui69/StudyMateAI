using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs;

public class UpdateUserRequest
{
    [Required, StringLength(150)]
    public string FullName { get; set; } = "";

    [Required, EmailAddress, StringLength(254)]
    public string Email { get; set; } = "";
}

public class CreateUserRequest : UpdateUserRequest
{
    [Required, StringLength(128, MinimumLength = 8)]
    public string Password { get; set; } = "";
}

public record UserResponse(int UserId, string FullName, string Email,
    int RoleId, string Status, bool EmailVerified, DateTime CreatedAt);
