using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class AuditLog
{
    [Key]
    public int AuditLogId { get; set; }
    public int AdminId { get; set; }
    [Required, StringLength(100)]
    public string Action { get; set; } = "";
    [Required, StringLength(100)]
    public string TargetType { get; set; } = "";
    public int TargetId { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(AdminId))]
    public User Admin { get; set; } = null!;
}
