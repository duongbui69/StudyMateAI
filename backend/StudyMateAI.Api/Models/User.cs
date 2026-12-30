using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class User
{
    [Key]
    public int UserId { get; set; }
    public int RoleId { get; set; }
    [Required, StringLength(150)]
    public string FullName { get; set; } = "";
    [Required, EmailAddress, StringLength(254)]
    public string Email { get; set; } = "";
    [StringLength(255)]
    public string? PasswordHash { get; set; }
    [StringLength(255)]
    public string? GoogleId { get; set; }
    [Required, StringLength(32)]
    public string Status { get; set; } = "Active";
    public bool EmailVerified { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    [ForeignKey(nameof(RoleId))]
    public Role Role { get; set; } = null!;
    public ICollection<Document> Documents { get; set; } = [];
    public ICollection<Subscription> Subscriptions { get; set; } = [];
    public ICollection<Payment> Payments { get; set; } = [];
}
