using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.Data;

namespace StudyMateAI.Api;

public class RoleRepository : IRoleRepository
{
    private readonly AppDbContext _context;

    public RoleRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<int?> GetDefaultRoleIdAsync()
    {
        return await _context.Roles
            .Where(r => r.RoleName == "User")
            .Select(r => (int?)r.RoleId)
            .SingleOrDefaultAsync();
    }
}
