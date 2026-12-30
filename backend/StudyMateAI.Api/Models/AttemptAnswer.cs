using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class AttemptAnswer
{
    [Key]
    public int AttemptAnswerId { get; set; }
    public int AttemptId { get; set; }
    public int QuestionId { get; set; }
    public string? AnswerText { get; set; }
    public bool? IsCorrect { get; set; }         // null = chưa chấm
    public decimal? Score { get; set; }
    public string? AiFeedback { get; set; }
    [Range(0, int.MaxValue)]
    public int TimeSpentSeconds { get; set; }

    [ForeignKey(nameof(AttemptId))]
    public Attempt Attempt { get; set; } = null!;
    [ForeignKey(nameof(QuestionId))]
    public Question Question { get; set; } = null!;
    public AttemptChoice? Choice { get; set; }
}
