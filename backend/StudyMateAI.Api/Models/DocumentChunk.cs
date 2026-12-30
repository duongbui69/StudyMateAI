using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.Data.SqlTypes;

namespace StudyMateAI.Api.Models;

public class DocumentChunk
{
    [Key]
    public int ChunkId { get; set; }
    public int DocumentId { get; set; }
    [Range(0, int.MaxValue)]
    public int ChunkIndex { get; set; }
    [Required]
    public string Content { get; set; } = "";
    [Range(1, int.MaxValue)]
    public int? PageNumber { get; set; }    // DOCX có thể không có số trang
    public SqlVector<float> Embedding { get; set; }

    [ForeignKey(nameof(DocumentId))]
    public Document Document { get; set; } = null!;
    public ICollection<Citation> Citations { get; set; } = [];
}
