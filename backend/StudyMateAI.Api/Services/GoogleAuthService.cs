using Google.Apis.Auth;
using StudyMateAI.Api.DTOs.Auth;
using StudyMateAI.Api.Models;

namespace StudyMateAI.Api;

public class GoogleAuthService : IGoogleAuthService
{
    private readonly IUserRepository _userRepo;
    private readonly IJwtService _jwtService;
    public string? ClientId { get; }

    public GoogleAuthService(IUserRepository userRepo, IJwtService jwtService, IConfiguration config)
    {
        _userRepo = userRepo;
        _jwtService = jwtService;
        var clientId = config["Google:ClientId"]?.Trim();
        if (clientId?.EndsWith(".apps.googleusercontent.com", StringComparison.Ordinal) == true)
            ClientId = clientId;
    }

    public async Task<(GoogleLoginStatus Status, AuthResponseDTO? Response)> LoginAsync(string idToken, string? linkPassword = null)
    {
        if (ClientId == null) return (GoogleLoginStatus.Unavailable, null);
        GoogleJsonWebSignature.Payload payload;
        try
        {
            var settings = new GoogleJsonWebSignature.ValidationSettings
            {
                Audience = new[] { ClientId }
            };
            payload = await GoogleJsonWebSignature.ValidateAsync(idToken, settings);
        }
        catch (Exception ex) when (ex is InvalidJwtException or FormatException or ArgumentException)
        {
            return (GoogleLoginStatus.Invalid, null);
        }
        catch (Exception ex) when (ex is HttpRequestException or OperationCanceledException)
        {
            return (GoogleLoginStatus.Unavailable, null);
        }

        return await LoginVerifiedAsync(payload, linkPassword);
    }

    internal async Task<(GoogleLoginStatus Status, AuthResponseDTO? Response)> LoginVerifiedAsync(
        GoogleJsonWebSignature.Payload payload, string? linkPassword = null)
    {
        if (!payload.EmailVerified || string.IsNullOrWhiteSpace(payload.Subject) ||
            payload.Subject.Length > 255 || string.IsNullOrWhiteSpace(payload.Email) || payload.Email.Length > 254)
            return (GoogleLoginStatus.Invalid, null);

        var email = payload.Email.Trim().ToLowerInvariant();
        var user = await _userRepo.getByGoogleIdAsync(payload.Subject);
        if (user == null)
        {
            // Không liên kết tài khoản chỉ dựa trên email trùng nhau.
            var existing = await _userRepo.getByEmailUser(email);
            if (existing != null)
            {
                if (existing.GoogleId != null || existing.PasswordHash == null ||
                    !existing.EmailVerified || existing.Status != "Active" ||
                    !string.Equals(existing.Email, email, StringComparison.OrdinalIgnoreCase))
                    return (GoogleLoginStatus.ExistingAccount, null);

                if (linkPassword == null) return (GoogleLoginStatus.ConfirmLink, null);
                if (string.IsNullOrWhiteSpace(linkPassword) ||
                    System.Text.Encoding.UTF8.GetByteCount(linkPassword) > 72 ||
                    !BCrypt.Net.BCrypt.Verify(linkPassword, existing.PasswordHash))
                    return (GoogleLoginStatus.WrongPassword, null);

                if (!await _userRepo.LinkGoogleAsync(existing, payload.Subject))
                    return (GoogleLoginStatus.Invalid, null);
                return (GoogleLoginStatus.Success, _jwtService.Create(existing));
            }
            if (linkPassword != null) return (GoogleLoginStatus.Invalid, null);

            if (!email.EndsWith("@gmail.com", StringComparison.Ordinal) && string.IsNullOrWhiteSpace(payload.HostedDomain))
                return (GoogleLoginStatus.NeedsEmailProof, null);

            var roleId = await _userRepo.GetDefaultRoleIdAsync();
            if (roleId == null) return (GoogleLoginStatus.Unavailable, null);

            var name = payload.Name?.Trim();
            if (string.IsNullOrWhiteSpace(name)) name = email;
            user = new User
            {
                GoogleId = payload.Subject,
                FullName = name.Length > 150 ? name[..150] : name,
                Email = email,
                EmailVerified = true,
                RoleId = roleId.Value
            };
            await _userRepo.AddUserAsync(user);
            await _userRepo.SaveChangesAsync();
            user = await _userRepo.getByIdUser(user.UserId);
        }

        if (user == null || user.GoogleId != payload.Subject || !user.EmailVerified ||
            user.Status != "Active" || !string.Equals(user.Email, email, StringComparison.OrdinalIgnoreCase))
            return (GoogleLoginStatus.Invalid, null);

        return (GoogleLoginStatus.Success, _jwtService.Create(user));
    }
}
