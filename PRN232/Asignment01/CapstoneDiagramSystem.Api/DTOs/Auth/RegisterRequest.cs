using CapstoneDiagramSystem.Api.Entities.Enums;

namespace CapstoneDiagramSystem.Api.DTOs.Auth
{
    public class RegisterRequest
    {
        public string FullName { get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string Password { get; set; } = string.Empty;
        public UserRole Role { get; set; } = UserRole.Student;
    }
}

