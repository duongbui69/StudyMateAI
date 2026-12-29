using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class QuestionReport
{
    [Key]
    public int ReportId { get; set; }
    public int QuestionId { get; set; }
    public string Reason { get; set; } = "";
    public string Status { get; set; } = "Pending";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(QuestionId))]
    public Question Question { get; set; } = null!;
}
