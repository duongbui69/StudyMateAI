using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs.Auth;

public class ResetPasswordDTO : ForgotPasswordDTO
{
    [Required, RegularExpression(@"^[0-9]{6}$", ErrorMessage = "OTP phải gồm 6 chữ số.")]
    public string Otp { get; set; } = "";

    [Required, StringLength(72, MinimumLength = 8, ErrorMessage = "Mật khẩu phải từ 8 đến 72 ký tự.")]
    public string NewPassword { get; set; } = "";

    [Required, Compare(nameof(NewPassword), ErrorMessage = "Mật khẩu xác nhận không khớp.")]
    public string ConfirmPassword { get; set; } = "";
}
