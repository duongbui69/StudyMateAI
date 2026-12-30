using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class QuestionOption
{
    [Key]
    public int OptionId { get; set; }
    public int QuestionId { get; set; }
    [Required]
    public string Content { get; set; } = "";
    public bool IsCorrect { get; set; }

    [ForeignKey(nameof(QuestionId))]
    public Question Question { get; set; } = null!;
}
