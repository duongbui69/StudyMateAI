using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Video
{
    [Key]
    public int VideoId { get; set; }
    public int DocumentId { get; set; }
    [Required]
    public string Script { get; set; } = "";
    [StringLength(2048)]
    public string? VideoPath { get; set; }
    [StringLength(2048)]
    public string? SubtitlePath { get; set; }
    [Required, StringLength(32)]
    public string Status { get; set; } = "Draft";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
}
