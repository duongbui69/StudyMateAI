using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class ReviewSchedule
{
    [Key]
    public int ReviewId { get; set; }
    public int? QuestionId { get; set; }     // chỉ 1 trong 2 khóa này có giá trị
    public int? VocabularyId { get; set; }
    public double EaseFactor { get; set; } = 2.5;
    [Range(0, int.MaxValue)]
    public int IntervalDays { get; set; }
    [Range(0, int.MaxValue)]
    public int Repetition { get; set; }
    public DateOnly NextReviewDate { get; set; }
    public DateTime? LastReviewedAt { get; set; }

    [ForeignKey(nameof(QuestionId))]
    public Question? Question { get; set; }
    [ForeignKey(nameof(VocabularyId))]
    public Vocabulary? Vocabulary { get; set; }
}
