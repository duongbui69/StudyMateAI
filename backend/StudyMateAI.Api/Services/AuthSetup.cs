using System.Threading.RateLimiting;
using Microsoft.IdentityModel.Tokens;

namespace StudyMateAI.Api;

public static class AuthSetup
{
    public static void AddStudyMateAuth(this IServiceCollection services, IConfiguration config)
    {
        static byte[] ReadKey(IConfiguration config, string name)
        {
            if (config[name] is not string value || Convert.FromBase64String(value).Length < 32)
                throw new InvalidOperationException($"Configure {name} with at least 32 random bytes in Base64.");
            return Convert.FromBase64String(value);
        }

        var key = new SymmetricSecurityKey(ReadKey(config, "Auth:JwtKey"));
        ReadKey(config, "Auth:OtpKey");
        services.AddSingleton(key);
        services.AddSingleton<PasswordResetQueue>();
        services.AddHostedService(provider => provider.GetRequiredService<PasswordResetQueue>());
        services.AddScoped<IUserTokenRepository, UserTokenRepository>();
        services.AddScoped<IGoogleAuthService, GoogleAuthService>();
        services.AddScoped<IAuthService, AuthService>();
        services.AddScoped<IEmailService, EmailService>();
        services.AddSingleton<IJwtService, JwtService>();
        services.AddAuthentication("StudyMate").AddJwtBearer("StudyMate", options =>
        {
            options.MapInboundClaims = false;
            options.TokenValidationParameters = new TokenValidationParameters
            {
                ValidIssuer = JwtService.Issuer, ValidAudience = JwtService.Audience,
                ValidateIssuerSigningKey = true, IssuerSigningKey = key,
                ValidAlgorithms = [SecurityAlgorithms.HmacSha256],
                RoleClaimType = "role", NameClaimType = "sub",
                ClockSkew = TimeSpan.FromSeconds(15)
            };
        });
        services.AddRateLimiter(options =>
        {
            options.RejectionStatusCode = 429;
            options.AddPolicy("auth", context => RateLimitPartition.GetFixedWindowLimiter(
                context.Connection.RemoteIpAddress?.ToString() ?? "unknown",
                _ => new FixedWindowRateLimiterOptions { PermitLimit = 20, Window = TimeSpan.FromMinutes(1) }));
        });
    }
}
