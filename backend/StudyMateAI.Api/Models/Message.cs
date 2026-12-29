using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Message
{
    [Key]
    public int MessageId { get; set; }
    public int ConversationId { get; set; }
    public string Sender { get; set; } = "";
    public string Content { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(ConversationId))]
    public Conversation Conversation { get; set; } = null!;
    public ICollection<Citation> Citations { get; set; } = [];
}
