using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Topic
{
    [Key]
    public int TopicId { get; set; }
    public int DocumentId { get; set; }
    public string TopicName { get; set; } = "";

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
    public ICollection<Question> Questions { get; set; } = [];
}
