using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Document
{
    [Key]
    public int DocumentId { get; set; }
    public int UserId { get; set; }
    public string Title { get; set; } = "";
    public string FilePath { get; set; } = "";
    public string? Category { get; set; }
    public string Status { get; set; } = "Processing";
    public DateTime UploadedAt { get; set; } = DateTime.UtcNow;
    public long FileSize { get; set; }
    public int PageCount { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
    public ICollection<DocumentChunk> Chunks { get; set; } = [];
    public ICollection<Conversation> Conversations { get; set; } = [];
    public ICollection<Topic> Topics { get; set; } = [];
    public ICollection<Quiz> Quizzes { get; set; } = [];
    public ICollection<Vocabulary> Vocabularies { get; set; } = [];
}
