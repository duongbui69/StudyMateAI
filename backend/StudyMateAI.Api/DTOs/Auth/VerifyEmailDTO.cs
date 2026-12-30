using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs.Auth;

public class VerifyEmailDTO
{
    [Required(ErrorMessage = "Email không được để trống")]
    [EmailAddress(ErrorMessage = "Email không hợp lệ")]
    [StringLength(254)]
    public string Email { get; set; } = "";

    [Required(ErrorMessage = "Vui lòng nhập mã OTP")]
    [RegularExpression(@"^[0-9]{6}$",
        ErrorMessage = "Mã OTP phải gồm 6 chữ số")]
    public string Otp { get; set; } = "";
}