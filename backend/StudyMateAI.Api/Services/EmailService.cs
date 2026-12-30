using MailKit.Net.Smtp;
using MailKit.Security;
using MimeKit;

namespace StudyMateAI.Api;

public class EmailService : IEmailService
{
    private readonly IConfiguration _config;
    private readonly ILogger<EmailService> _logger;

    public EmailService(IConfiguration config, ILogger<EmailService> logger)
    {
        _config = config;
        _logger = logger;
    }

    public async Task<bool> SendOtpAsync(string email, string otp, bool resetPassword = false)
    {
        var title = resetPassword ? "Đặt lại mật khẩu" : "Xác thực tài khoản";
        var purpose = resetPassword ? "đặt lại mật khẩu" : "hoàn tất quá trình xác thực";
        var smtp = _config.GetSection("Smtp");
        var host = smtp["Host"];
        var username = smtp["Username"];
        var password = smtp["Password"];
        if (string.IsNullOrWhiteSpace(host) || string.IsNullOrWhiteSpace(username)
            || string.IsNullOrWhiteSpace(password))
        {
            _logger.LogError("Thiếu cấu hình SMTP.");
            return false;
        }
        try
        {
            var port = smtp.GetValue("Port", 587);
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("StudyMate AI", smtp["From"] ?? username));
            message.To.Add(new MailboxAddress("", email));
            message.Subject = $"{title} StudyMate AI";

            var builder = new BodyBuilder
            {
                TextBody = $"Mã để {purpose} trên StudyMate AI là {otp}. Mã có hiệu lực trong 10 phút. Không chia sẻ mã này cho bất kỳ ai. Nếu bạn không yêu cầu, hãy bỏ qua email này.",
                HtmlBody = $@"
<!DOCTYPE html>
<html lang=""vi"">
<head>
  <meta charset=""UTF-8"">
  <meta name=""viewport"" content=""width=device-width, initial-scale=1.0"">
</head>
<body style=""margin:0; padding:0; background-color:#f4f6fb; font-family:-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Arial, sans-serif; color:#1f2937;"">
  <table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""padding:32px 16px;"">
    <tr>
      <td align=""center"">
        <table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""max-width:480px; background:#ffffff; border-radius:16px; overflow:hidden; box-shadow:0 8px 24px rgba(15, 23, 42, 0.08);"">
          <tr>
            <td style=""background:linear-gradient(135deg, #4f46e5, #2563eb); padding:28px 32px; text-align:center;"">
              <div style=""font-size:22px; font-weight:700; color:#ffffff; letter-spacing:0.3px;"">StudyMate AI</div>
              <div style=""font-size:13px; color:#e0e7ff; margin-top:4px;"">Trợ lý học tập thông minh</div>
            </td>
          </tr>
          <tr>
            <td style=""padding:32px;"">
              <h2 style=""margin:0 0 12px; font-size:20px; font-weight:600; color:#111827;"">{title} của bạn</h2>
              <p style=""margin:0 0 24px; font-size:14px; line-height:1.6; color:#4b5563;"">
                Chào bạn, hãy nhập mã OTP bên dưới để {purpose} trên <strong>StudyMate AI</strong>.
              </p>

              <div style=""background:#f3f4ff; border:1px dashed #6366f1; border-radius:12px; padding:20px; text-align:center; margin-bottom:24px;"">
                <div style=""font-size:12px; text-transform:uppercase; letter-spacing:1.2px; color:#4f46e5; font-weight:600; margin-bottom:6px;"">Mã xác thực</div>
                <div style=""font-size:34px; font-weight:700; letter-spacing:8px; color:#1e1b4b; font-family:'Courier New', Courier, monospace;"">{otp}</div>
              </div>

              <p style=""margin:0 0 12px; font-size:13px; line-height:1.6; color:#6b7280;"">
                &#9200; Mã có hiệu lực trong <strong>10 phút</strong>.
              </p>
              <p style=""margin:0; font-size:13px; line-height:1.6; color:#6b7280;"">
                &#128274; Tuyệt đối không chia sẻ mã này với bất kỳ ai. Nếu bạn không gửi yêu cầu này, vui lòng bỏ qua email này.
              </p>
            </td>
          </tr>
          <tr>
            <td style=""background:#f9fafb; border-top:1px solid #e5e7eb; padding:18px 32px; text-align:center;"">
              <div style=""font-size:12px; color:#9ca3af;"">
                &copy; {DateTime.Now.Year} StudyMate AI &bull; Email được gửi tự động, vui lòng không trả lời.
              </div>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</body>
</html>"
            };

            message.Body = builder.ToMessageBody();


            using var timeout = new CancellationTokenSource(TimeSpan.FromSeconds(20));
            using var client = new SmtpClient();
            await client.ConnectAsync(host, port,
                port == 465 ? SecureSocketOptions.SslOnConnect : SecureSocketOptions.StartTls, timeout.Token);
            await client.AuthenticateAsync(username, password, timeout.Token);
            await client.SendAsync(message, timeout.Token);
            return true;
        }
        catch (Exception ex)
        {
            _logger.LogError("Không gửi được email xác thực ({ErrorType}).", ex.GetType().Name);
            return false;
        }
    }
}
