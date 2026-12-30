using StudyMateAI.Api.DTOs.Auth;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public interface IJwtService
{
    AuthResponseDTO Create(User user);
}
