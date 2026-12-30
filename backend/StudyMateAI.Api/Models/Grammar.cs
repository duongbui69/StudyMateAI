using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Grammar
{
    [Key]
    public int GrammarId { get; set; }
    public int DocumentId { get; set; }
    [Required, StringLength(1000)]
    public string Structure { get; set; } = "";
    [Required]
    public string Meaning { get; set; } = "";
    public string? Example { get; set; }

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
}
