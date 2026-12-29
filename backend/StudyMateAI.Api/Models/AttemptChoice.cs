using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

// Phương án đã chọn của câu trắc nghiệm (1 - 0..1 với AttemptAnswer)
public class AttemptChoice
{
    [Key]
    [DatabaseGenerated(DatabaseGeneratedOption.None)]
    public int AttemptAnswerId { get; set; }
    public int SelectedOptionId { get; set; }

    [ForeignKey(nameof(AttemptAnswerId))]
    public AttemptAnswer AttemptAnswer { get; set; } = null!;
    [ForeignKey(nameof(SelectedOptionId))]
    public QuestionOption SelectedOption { get; set; } = null!;
}
