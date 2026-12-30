using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.Models;

public class Plan
{
    [Key]
    public int PlanId { get; set; }
    [Required, StringLength(100)]
    public string PlanName { get; set; } = "";
    [Range(typeof(decimal), "0", "9999999999999999.99", ParseLimitsInInvariantCulture = true)]
    public decimal Price { get; set; }
    [Range(1, int.MaxValue)]
    public int DurationDays { get; set; }
    [Range(0, int.MaxValue)]
    public int MaxDocuments { get; set; }
    [Range(0, int.MaxValue)]
    public int DailyQuestions { get; set; }
    [Range(0, int.MaxValue)]
    public int DailyQuizzes { get; set; }
    [Range(0, int.MaxValue)]
    public int MonthlyVideos { get; set; }
}
