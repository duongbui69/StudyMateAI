using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace StudyMateAI.Api.Models;

public class Subscription
{
    [Key]
    public int SubscriptionId { get; set; }
    public int UserId { get; set; }
    public int PlanId { get; set; }
    public int? PaymentId { get; set; }     // null = gói miễn phí
    public DateTime StartDate { get; set; }
    public DateTime EndDate { get; set; }
    [Required, StringLength(32)]
    public string Status { get; set; } = "Active";

    [ForeignKey(nameof(UserId))]
    public User User { get; set; } = null!;
    [ForeignKey(nameof(PlanId))]
    public Plan Plan { get; set; } = null!;
    [ForeignKey(nameof(PaymentId))]
    public Payment? Payment { get; set; }
}
