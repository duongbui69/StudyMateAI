using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class UserToken
{
    [Key]
    public int TokenId { get; set; }
    public int UserId { get; set; }
    [Required, StringLength(50)]
    public string TokenType { get; set; } = "";   // VerifyEmail, ResetPassword
    [Required, StringLength(255)]
    public string TokenHash { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    [ConcurrencyCheck]
    public int FailedAttempts { get; set; }
    public DateTime ExpiresAt { get; set; }
    [ConcurrencyCheck]
    public DateTime? UsedAt { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}
