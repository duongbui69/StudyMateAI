using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class UsageLog
{
    [Key]
    public int UsageLogId { get; set; }
    public int UserId { get; set; }
    [Required, StringLength(100)]
    public string Feature { get; set; } = "";
    public DateTime UsedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
}
