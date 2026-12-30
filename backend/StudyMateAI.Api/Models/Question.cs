using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Question
{
    [Key]
    public int QuestionId { get; set; }
    public int QuizId { get; set; }
    public int TopicId { get; set; }
    public int? SourceChunkId { get; set; }
    [Required]
    public string Content { get; set; } = "";
    [Required, StringLength(50)]
    public string Type { get; set; } = "";
    public int Difficulty { get; set; }
    public string? SampleAnswer { get; set; }
    public string? Explanation { get; set; }

    [ForeignKey(nameof(QuizId))]
    public Quiz Quiz { get; set; } = null!;
    [ForeignKey(nameof(TopicId))]
    public Topic Topic { get; set; } = null!;
    [ForeignKey(nameof(SourceChunkId))]
    public DocumentChunk? SourceChunk { get; set; }
    public ICollection<QuestionOption> Options { get; set; } = [];
    public ReviewSchedule? ReviewSchedule { get; set; }
}
