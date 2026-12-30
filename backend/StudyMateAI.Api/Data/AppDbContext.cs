using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api.Data;

public class AppDbContext(DbContextOptions<AppDbContext> options) : DbContext(options)
{
    public DbSet<Role> Roles => Set<Role>();
    public DbSet<User> Users => Set<User>();
    public DbSet<Plan> Plans => Set<Plan>();
    public DbSet<Subscription> Subscriptions => Set<Subscription>();
    public DbSet<Payment> Payments => Set<Payment>();
    public DbSet<Document> Documents => Set<Document>();
    public DbSet<DocumentChunk> DocumentChunks => Set<DocumentChunk>();
    public DbSet<Conversation> Conversations => Set<Conversation>();
    public DbSet<Message> Messages => Set<Message>();
    public DbSet<Citation> Citations => Set<Citation>();
    public DbSet<Topic> Topics => Set<Topic>();
    public DbSet<Quiz> Quizzes => Set<Quiz>();
    public DbSet<Question> Questions => Set<Question>();
    public DbSet<QuestionOption> QuestionOptions => Set<QuestionOption>();
    public DbSet<Attempt> Attempts => Set<Attempt>();
    public DbSet<AttemptAnswer> AttemptAnswers => Set<AttemptAnswer>();
    public DbSet<Vocabulary> Vocabularies => Set<Vocabulary>();
    public DbSet<ReviewSchedule> ReviewSchedules => Set<ReviewSchedule>();
    public DbSet<AttemptChoice> AttemptChoices => Set<AttemptChoice>();
    public DbSet<QuestionReport> QuestionReports => Set<QuestionReport>();
    public DbSet<UserToken> UserTokens => Set<UserToken>();
    public DbSet<AuditLog> AuditLogs => Set<AuditLog>();
    public DbSet<UsageLog> UsageLogs => Set<UsageLog>();
    public DbSet<Summary> Summaries => Set<Summary>();
    public DbSet<Video> Videos => Set<Video>();
    public DbSet<Grammar> Grammars => Set<Grammar>();

    protected override void OnModelCreating(ModelBuilder b)
    {
        b.Entity<User>().Property(x => x.Email).IsConcurrencyToken();
        b.Entity<UserToken>().HasIndex(x => new { x.UserId, x.TokenType })
            .IsUnique().HasFilter("[UsedAt] IS NULL AND [TokenType] = N'VerifyEmail'");
        b.Entity<User>().HasIndex(x => x.Email).IsUnique();
        b.Entity<Payment>().HasIndex(x => x.TxnRef).IsUnique();

        b.Entity<User>().HasIndex(x => x.GoogleId).IsUnique().HasFilter("[GoogleId] IS NOT NULL");
        b.Entity<Role>().HasIndex(x => x.RoleName).IsUnique();
        b.Entity<DocumentChunk>().HasIndex(x => new { x.DocumentId, x.ChunkIndex }).IsUnique();
        b.Entity<AttemptAnswer>().HasIndex(x => new { x.AttemptId, x.QuestionId }).IsUnique();

        b.Entity<Plan>().ToTable(t => t.HasCheckConstraint("CK_Plan_Limits",
            "[Price] >= 0 AND [DurationDays] > 0 AND [MaxDocuments] >= 0 AND " +
            "[DailyQuestions] >= 0 AND [DailyQuizzes] >= 0 AND [MonthlyVideos] >= 0"));
        b.Entity<Payment>().ToTable(t => t.HasCheckConstraint("CK_Payment_Amount", "[Amount] >= 0"));
        b.Entity<Subscription>().ToTable(t => t.HasCheckConstraint("CK_Subscription_Dates", "[EndDate] >= [StartDate]"));
        b.Entity<Document>().ToTable(t => t.HasCheckConstraint("CK_Document_Size", "[FileSize] >= 0 AND [PageCount] >= 0"));
        b.Entity<DocumentChunk>().ToTable(t => t.HasCheckConstraint("CK_DocumentChunk_Position",
            "[ChunkIndex] >= 0 AND ([PageNumber] IS NULL OR [PageNumber] >= 1)"));
        b.Entity<Attempt>().ToTable(t => t.HasCheckConstraint("CK_Attempt_Dates",
            "[SubmittedAt] IS NULL OR [SubmittedAt] >= [StartedAt]"));
        b.Entity<AttemptAnswer>().ToTable(t => t.HasCheckConstraint("CK_AttemptAnswer_Time", "[TimeSpentSeconds] >= 0"));
        b.Entity<ReviewSchedule>().ToTable(t => t.HasCheckConstraint("CK_ReviewSchedule_Progress",
            "[IntervalDays] >= 0 AND [Repetition] >= 0"));

        b.Entity<Plan>().Property(x => x.Price).HasPrecision(18, 2);
        b.Entity<Payment>().Property(x => x.Amount).HasPrecision(18, 2);
        b.Entity<Attempt>().Property(x => x.Score).HasPrecision(5, 2);
        b.Entity<AttemptAnswer>().Property(x => x.Score).HasPrecision(5, 2);

        // Số chiều phải khớp với model embedding bạn dùng
        b.Entity<DocumentChunk>().Property(x => x.Embedding).HasColumnType("vector(1536)");

        // Quan hệ 1 - 0..1
        b.Entity<Subscription>()
            .HasOne(x => x.Payment).WithOne(x => x.Subscription)
            .HasForeignKey<Subscription>(x => x.PaymentId);
        b.Entity<ReviewSchedule>()
            .HasOne(x => x.Question).WithOne(x => x.ReviewSchedule)
            .HasForeignKey<ReviewSchedule>(x => x.QuestionId);
        b.Entity<ReviewSchedule>()
            .HasOne(x => x.Vocabulary).WithOne(x => x.ReviewSchedule)
            .HasForeignKey<ReviewSchedule>(x => x.VocabularyId);

        b.Entity<AttemptChoice>()
            .HasOne(x => x.AttemptAnswer).WithOne(x => x.Choice)
            .HasForeignKey<AttemptChoice>(x => x.AttemptAnswerId);

        b.Entity<ReviewSchedule>().ToTable(t => t.HasCheckConstraint(
            "CK_ReviewSchedule_OneTarget",
            "([QuestionId] IS NULL AND [VocabularyId] IS NOT NULL) OR " +
            "([QuestionId] IS NOT NULL AND [VocabularyId] IS NULL)"));

        // SQL Server không cho nhiều đường cascade tới cùng một bảng,
        // nên mặc định NoAction, chỉ bật Cascade cho các cặp (con, cha) dưới đây.
        var cascade = new HashSet<(Type, Type)>
        {
            (typeof(DocumentChunk), typeof(Document)),
            (typeof(Conversation), typeof(Document)),
            (typeof(Message), typeof(Conversation)),
            (typeof(Citation), typeof(Message)),
            (typeof(Topic), typeof(Document)),
            (typeof(Quiz), typeof(Document)),
            (typeof(Question), typeof(Quiz)),
            (typeof(QuestionOption), typeof(Question)),
            (typeof(Attempt), typeof(Quiz)),
            (typeof(AttemptAnswer), typeof(Attempt)),
            (typeof(Vocabulary), typeof(Document)),
            (typeof(AttemptChoice), typeof(AttemptAnswer)),
            (typeof(QuestionReport), typeof(Question)),
            (typeof(UserToken), typeof(User)),
            (typeof(Summary), typeof(Document)),
            (typeof(Video), typeof(Document)),
            (typeof(Grammar), typeof(Document)),
        };

        foreach (var fk in b.Model.GetEntityTypes().SelectMany(e => e.GetForeignKeys()))
        {
            fk.DeleteBehavior = cascade.Contains((fk.DeclaringEntityType.ClrType, fk.PrincipalEntityType.ClrType))
                ? DeleteBehavior.Cascade
                : DeleteBehavior.NoAction;
        }
    }
}
