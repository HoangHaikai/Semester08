using CapstoneDiagramSystem.Api.Data;
using CapstoneDiagramSystem.Api.DTOs.Auth;
using CapstoneDiagramSystem.Api.Entities;
using CapstoneDiagramSystem.Api.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace CapstoneDiagramSystem.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly AppDbContext _db;
        private readonly JwtService _jwtService;

        public AuthController(AppDbContext db, JwtService jwtService)
        {
            _db = db;
            _jwtService = jwtService;
        }
        [HttpPost("register")]
        public async Task<IActionResult> Register (RegisterRequest request)
        {
            var email = request.Email.Trim().ToLower();
            var existed = await _db.Users.AnyAsync(x => x.Email == email);
            if (existed) return BadRequest("Email already exist.");
            var user = new User
            {
                FullName = request.FullName.Trim(),
                Email = email,
                PasswordHash = BCrypt.Net.BCrypt.HashPassword(request.Password),
                Role = request.Role,
                CreatedAt = DateTime.UtcNow
            };
            _db.Users.Add(user);
            await _db.SaveChangesAsync();
            return Ok("Register success.");
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login (LoginRequest request)
        {
            var email = request.Email.Trim().ToLower();
            var user = await _db.Users.FirstOrDefaultAsync(x => x.Email == email);
            if (user is null) return Unauthorized("Invalid email or password.");
            var isValid = BCrypt.Net.BCrypt.Verify(request.Password, user.PasswordHash);
            if (!isValid) return Unauthorized("Invalid email or password.");
            var token = _jwtService.GenerateToken(user);
            return Ok(new AuthResponse
            {
                Token = token,
                Email = user.Email,
                Role = user.Role.ToString()
            });
        }
    }
}
