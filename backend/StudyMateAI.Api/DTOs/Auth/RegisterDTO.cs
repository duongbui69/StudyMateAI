using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.DTOs.Auth;

public class RegisterDTO
{
    [Required(ErrorMessage = "Họ tên không được để trống")]
    [StringLength(150, MinimumLength = 2,
        ErrorMessage = "Họ tên phải từ 2 đến 150 ký tự")]
    public string FullName { get; set; } = "";

    [Required(ErrorMessage = "Email không được để trống")]
    [EmailAddress(ErrorMessage = "Email không hợp lệ")]
    [StringLength(254)]
    public string Email { get; set; } = "";

    [Required(ErrorMessage = "Mật khẩu không được để trống")]
    [StringLength(72, MinimumLength = 8,
        ErrorMessage = "Mật khẩu phải từ 8 đến 72 ký tự")]
    public string Password { get; set; } = "";

    [Required(ErrorMessage = "Vui lòng xác nhận mật khẩu")]
    [Compare(nameof(Password),
        ErrorMessage = "Mật khẩu xác nhận không khớp")]
    public string ConfirmPassword { get; set; } = "";
}