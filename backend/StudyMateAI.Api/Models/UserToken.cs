using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class UserToken
{
    [Key]
    public int TokenId { get; set; }
    public int UserId { get; set; }
    public string TokenType { get; set; } = "";   // VerifyEmail, ResetPassword
    public string TokenHash { get; set; } = "";
    public DateTime ExpiresAt { get; set; }
    public DateTime? UsedAt { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}
