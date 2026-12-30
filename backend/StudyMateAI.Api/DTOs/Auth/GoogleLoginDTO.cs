using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs.Auth;

public class GoogleLoginDTO
{
    [Required, StringLength(16384)]
    public string IdToken { get; set; } = "";

    [StringLength(72)]
    public string? LinkPassword { get; set; }
}
