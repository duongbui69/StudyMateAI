using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Attempt
{
    [Key]
    public int AttemptId { get; set; }
    public int QuizId { get; set; }
    public decimal? Score { get; set; }
    public DateTime StartedAt { get; set; } = DateTime.UtcNow;
    public DateTime? SubmittedAt { get; set; }

    [ForeignKey(nameof(QuizId))]
    public Quiz Quiz { get; set; } = null!;
    public ICollection<AttemptAnswer> Answers { get; set; } = [];
}
