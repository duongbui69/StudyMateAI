using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Document
{
    [Key]
    public int DocumentId { get; set; }
    public int UserId { get; set; }
    [Required, StringLength(255)]
    public string Title { get; set; } = "";
    [Required, StringLength(2048)]
    public string FilePath { get; set; } = "";
    [StringLength(100)]
    public string? Category { get; set; }
    [Required, StringLength(32)]
    public string Status { get; set; } = "Processing";
    public DateTime UploadedAt { get; set; } = DateTime.UtcNow;
    [Range(typeof(long), "0", "9223372036854775807")]
    public long FileSize { get; set; }
    [Range(0, int.MaxValue)]
    public int PageCount { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
    public ICollection<DocumentChunk> Chunks { get; set; } = [];
    public ICollection<Conversation> Conversations { get; set; } = [];
    public ICollection<Topic> Topics { get; set; } = [];
    public ICollection<Quiz> Quizzes { get; set; } = [];
    public ICollection<Vocabulary> Vocabularies { get; set; } = [];
}
