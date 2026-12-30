using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Vocabulary
{
    [Key]
    public int VocabularyId { get; set; }
    public int DocumentId { get; set; }
    [Required, StringLength(255)]
    public string Word { get; set; } = "";
    [Required]
    public string Meaning { get; set; } = "";
    public string? Example { get; set; }

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
    public ReviewSchedule? ReviewSchedule { get; set; }
}
