using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public interface IUserRepository
{
    Task<IEnumerable<User>> getAllUserAsync();
    Task<User?> getByIdUser(int userId);
    Task<User?> getByEmailUser(string email);
    Task<User?> getByGoogleIdAsync(string googleId);
    Task<bool> LinkGoogleAsync(User user, string googleId);
    Task<bool> EmailExistsAsync(string email);
    Task<int?> GetDefaultRoleIdAsync();
    Task AddUserAsync(User user);
    void Update(User user);
    void Delete(User user);
    Task<int> SaveChangesAsync();
}
