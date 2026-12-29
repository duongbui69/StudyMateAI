using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Video
{
    [Key]
    public int VideoId { get; set; }
    public int DocumentId { get; set; }
    public string Script { get; set; } = "";
    public string? VideoPath { get; set; }
    public string? SubtitlePath { get; set; }
    public string Status { get; set; } = "Draft";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
}
