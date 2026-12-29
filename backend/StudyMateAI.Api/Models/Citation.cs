using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace StudyMateAI.Api.Models;

// Bảng trung gian N-N: Message <-> DocumentChunk
[PrimaryKey(nameof(MessageId), nameof(ChunkId))]
public class Citation
{
    public int MessageId { get; set; }
    public int ChunkId { get; set; }

    [ForeignKey(nameof(MessageId))]
    public Message Message { get; set; } = null!;
    [ForeignKey(nameof(ChunkId))]
    public DocumentChunk Chunk { get; set; } = null!;
}
