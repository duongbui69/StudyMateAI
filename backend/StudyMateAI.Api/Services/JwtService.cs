using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using Microsoft.IdentityModel.Tokens;
using StudyMateAI.Api.DTOs.Auth;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public class JwtService : IJwtService
{
    private readonly SymmetricSecurityKey _key;

    public JwtService(SymmetricSecurityKey key)
    {
        _key = key;
    }

    public const string Issuer = "StudyMateAI.Api";
    public const string Audience = "StudyMateAI.Client";

    public AuthResponseDTO Create(User user)
    {
        var now = DateTime.UtcNow;
        var expires = now.AddMinutes(30);
        var token = new JwtSecurityToken(Issuer, Audience,
        [
            new Claim("sub", user.UserId.ToString()),
            new Claim("email", user.Email),
            new Claim("role", user.Role.RoleName),
            new Claim("jti", Guid.NewGuid().ToString("N"))
        ], now, expires, new SigningCredentials(_key, SecurityAlgorithms.HmacSha256));

        return new AuthResponseDTO
        {
            UserId = user.UserId, Email = user.Email, FullName = user.FullName,
            RoleName = user.Role.RoleName, EmailVerified = user.EmailVerified,
            AccessToken = new JwtSecurityTokenHandler().WriteToken(token), ExpiresAt = expires
        };
    }
}
