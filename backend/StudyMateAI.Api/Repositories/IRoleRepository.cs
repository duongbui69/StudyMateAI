namespace StudyMateAI.Api;

public interface IRoleRepository
{
    Task<int?> GetDefaultRoleIdAsync();
}
