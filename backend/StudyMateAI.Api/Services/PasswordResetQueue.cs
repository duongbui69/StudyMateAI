using System.Threading.Channels;

namespace StudyMateAI.Api;

public class PasswordResetQueue : BackgroundService
{
    private readonly Channel<string> _requests = Channel.CreateBounded<string>(100);
    private readonly IServiceScopeFactory _scopes;
    private readonly ILogger<PasswordResetQueue> _logger;

    public PasswordResetQueue(IServiceScopeFactory scopes, ILogger<PasswordResetQueue> logger)
    {
        _scopes = scopes;
        _logger = logger;
    }

    public bool TryEnqueue(string email)
    {
        return _requests.Writer.TryWrite(email);
    }

    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        await foreach (var email in _requests.Reader.ReadAllAsync(stoppingToken))
        {
            try
            {
                await using var scope = _scopes.CreateAsyncScope();
                var auth = scope.ServiceProvider.GetRequiredService<IAuthService>();
                await auth.SendResetOtpAsync(email);
            }
            catch (Exception ex)
            {
                _logger.LogError("Không xử lý được yêu cầu đặt lại mật khẩu ({ErrorType}).", ex.GetType().Name);
            }
        }
    }
}
