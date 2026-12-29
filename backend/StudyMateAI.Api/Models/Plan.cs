using System.ComponentModel.DataAnnotations;

namespace StudyMateAI.Api.Models;

public class Plan
{
    [Key]
    public int PlanId { get; set; }
    public string PlanName { get; set; } = "";
    public decimal Price { get; set; }
    public int DurationDays { get; set; }
    public int MaxDocuments { get; set; }
    public int DailyQuestions { get; set; }
    public int DailyQuizzes { get; set; }
    public int MonthlyVideos { get; set; }
}
