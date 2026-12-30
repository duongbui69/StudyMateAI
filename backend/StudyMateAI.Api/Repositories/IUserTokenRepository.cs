using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public interface IUserTokenRepository
{
    Task<UserToken?> LatestAsync(int userId, string tokenType = "VerifyEmail");
    void Add(UserToken token);
}
