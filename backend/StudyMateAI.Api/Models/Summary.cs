using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Summary
{
    [Key]
    public int SummaryId { get; set; }
    public int DocumentId { get; set; }
    [Required, StringLength(50)]
    public string Level { get; set; } = "";
    [Required]
    public string Content { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
}
