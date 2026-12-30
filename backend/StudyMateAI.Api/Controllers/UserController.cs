using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using StudyMateAI.Api.DTOs;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

[ApiController]
[Route("api/users")]
[Authorize(Roles = "Admin")]
public class UserController : ControllerBase
{
    private readonly IUserRepository _userRepo;

    public UserController(IUserRepository userRepo)
    {
        _userRepo = userRepo;
    }

    [HttpGet]
    public async Task<ActionResult<IEnumerable<UserResponse>>> GetAll()
    {
        var users = await _userRepo.getAllUserAsync();
        return Ok(users.Select(ToResponse));
    }

    [HttpGet("{id:int}")]
    public async Task<ActionResult<UserResponse>> GetById(int id)
    {
        var user = await _userRepo.getByIdUser(id);
        if (user is null) return NotFound();
        return Ok(ToResponse(user));
    }

    [HttpGet("by-email")]
    public async Task<ActionResult<UserResponse>> GetByEmail([FromQuery] string email)
    {
        var user = await _userRepo.getByEmailUser(email.Trim());
        if (user is null) return NotFound();
        return Ok(ToResponse(user));
    }

    [HttpPost]
    public async Task<ActionResult<UserResponse>> Create(CreateUserRequest request)
    {
        var email = request.Email.Trim();
        if (await _userRepo.EmailExistsAsync(email))
            return Conflict("Email đã được sử dụng.");

        if (System.Text.Encoding.UTF8.GetByteCount(request.Password) > 72)
            return BadRequest("Mật khẩu vượt quá 72 byte UTF-8.");

        var roleId = await _userRepo.GetDefaultRoleIdAsync();
        if (roleId is null) return Problem("Chưa cấu hình vai trò User.");

        var user = new User
        {
            FullName = request.FullName.Trim(),
            Email = email,
            RoleId = roleId.Value,
            PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.Password)
        };
        await _userRepo.AddUserAsync(user);
        if (!await TrySaveAsync()) return Conflict("Email đã được sử dụng.");
        return CreatedAtAction(nameof(GetById), new { id = user.UserId }, ToResponse(user));
    }

    [HttpPut("{id:int}")]
    public async Task<ActionResult<UserResponse>> Update(int id, UpdateUserRequest request)
    {
        var user = await _userRepo.getByIdUser(id);
        if (user is null) return NotFound();

        var email = request.Email.Trim();
        if (user.Email != email)
        {
            var existing = await _userRepo.getByEmailUser(email);
            if (existing != null && existing.UserId != id)
                return Conflict("Email đã được sử dụng.");

            user.Email = email;
            user.EmailVerified = false;
        }

        user.FullName = request.FullName.Trim();
        // getByIdUser trả về entity đang được EF Core theo dõi.
        if (!await TrySaveAsync()) return Conflict("Email đã được sử dụng.");
        return Ok(ToResponse(user));
    }

    [HttpDelete("{id:int}")]
    public async Task<IActionResult> Delete(int id)
    {
        var user = await _userRepo.getByIdUser(id);
        if (user is null) return NotFound();
        if (user.Role.RoleName == "Admin") return Conflict("Không thể xóa tài khoản Admin.");

        _userRepo.Delete(user);
        try
        {
            await _userRepo.SaveChangesAsync();
            return NoContent();
        }
        catch (DbUpdateException ex) when (ex.InnerException is SqlException { Number: 547 })
        {
            return Conflict("Tài khoản còn dữ liệu liên kết.");
        }
    }

    private async Task<bool> TrySaveAsync()
    {
        try
        {
            await _userRepo.SaveChangesAsync();
            return true;
        }
        catch (DbUpdateException ex) when (ex.InnerException is SqlException { Number: 2601 or 2627 })
        {
            return false;
        }
    }

    private static UserResponse ToResponse(User user) =>
        new(user.UserId, user.FullName, user.Email, user.RoleId,
            user.Status, user.EmailVerified, user.CreatedAt);
}
