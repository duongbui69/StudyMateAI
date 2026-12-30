using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Conversation
{
    [Key]
    public int ConversationId { get; set; }
    public int DocumentId { get; set; }
    [Required, StringLength(255)]
    public string Title { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
    public ICollection<Message> Messages { get; set; } = [];
}
