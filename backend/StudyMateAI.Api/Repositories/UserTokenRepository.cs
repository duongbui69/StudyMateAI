using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.Data;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public class UserTokenRepository : IUserTokenRepository
{
    private readonly AppDbContext _context;

    public UserTokenRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<UserToken?> LatestAsync(int userId, string tokenType = "VerifyEmail")
    {
        return await _context.UserTokens
            .Where(t => t.UserId == userId && t.TokenType == tokenType)
            .OrderByDescending(t => t.TokenId)
            .FirstOrDefaultAsync();
    }

    public void Add(UserToken token)
    {
        _context.UserTokens.Add(token);
    }
}
