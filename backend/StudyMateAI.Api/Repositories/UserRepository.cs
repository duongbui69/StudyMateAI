using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.Data;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public class UserRepository : IUserRepository
{
    private readonly AppDbContext _context;
    private readonly IRoleRepository _roleRepo;

    public UserRepository(AppDbContext context, IRoleRepository roleRepo)
    {
        _context = context;
        _roleRepo = roleRepo;
    }

    public async Task<int?> GetDefaultRoleIdAsync()
    {
        return await _roleRepo.GetDefaultRoleIdAsync();
    }

    public async Task AddUserAsync(User user)
    {
        await _context.Users.AddAsync(user);
    }

    public void Delete(User user)
    {
        _context.Users.Remove(user);
    }

    public async Task<bool> LinkGoogleAsync(User user, string googleId)
    {
        var updated = await _context.Users
            .Where(u => u.UserId == user.UserId && u.GoogleId == null && u.Email == user.Email &&
                u.EmailVerified && u.Status == "Active" && u.RoleId == user.RoleId &&
                u.PasswordHash == user.PasswordHash)
            .ExecuteUpdateAsync(update => update.SetProperty(u => u.GoogleId, googleId));
        return updated == 1;
    }

    public async Task<bool> EmailExistsAsync(string email)
    {
        return await _context.Users
            .AnyAsync(u => u.Email == email);
    }

    public async Task<IEnumerable<User>> getAllUserAsync()
    {
        var query = await _context.Users.AsNoTracking().ToListAsync();
        return query;
    }

    public async Task<User?> getByEmailUser(string email)
    {
        return await _context.Users
            .Include(u => u.Role)
            .FirstOrDefaultAsync(u => u.Email == email);
    }

    public async Task<User?> getByGoogleIdAsync(string googleId)
    {
        return await _context.Users
            .Include(u => u.Role)
            .FirstOrDefaultAsync(u => u.GoogleId == googleId);
    }

    public async Task<User?> getByIdUser(int userId)
    {
        return await _context.Users
            .Include(u => u.Role)
            .FirstOrDefaultAsync(u => u.UserId == userId);
    }

    public async Task<int> SaveChangesAsync()
    {
        return await _context.SaveChangesAsync();
    }

    public void Update(User user)
    {
        _context.Users.Update(user);
    }
}
