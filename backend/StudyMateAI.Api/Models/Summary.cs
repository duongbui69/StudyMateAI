using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Summary
{
    [Key]
    public int SummaryId { get; set; }
    public int DocumentId { get; set; }
    public string Level { get; set; } = "";
    public string Content { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
}
