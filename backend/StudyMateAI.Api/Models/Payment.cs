using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Payment
{
    [Key]
    public int PaymentId { get; set; }
    public int UserId { get; set; }
    public int PlanId { get; set; }
    [Range(typeof(decimal), "0", "9999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public decimal Amount { get; set; }
    [Required, StringLength(100)]
    public string TxnRef { get; set; } = "";
    [Required, StringLength(32)]
    public string Status { get; set; } = "Pending";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime? PaidAt { get; set; }
    [StringLength(100)]
    public string? VnpTransactionNo { get; set; }

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
    [ForeignKey(nameof(PlanId))]
    public Plan Plan { get; set; } = null!;
    public Subscription? Subscription { get; set; }
}
