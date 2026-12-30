using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs.Auth;

public class ForgotPasswordDTO
{
    [Required, EmailAddress, StringLength(254)]
    public string Email { get; set; } = "";
}
