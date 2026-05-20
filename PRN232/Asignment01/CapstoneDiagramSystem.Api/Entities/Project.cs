using CapstoneDiagramSystem.Api.Entities.Enums;

namespace CapstoneDiagramSystem.Api.Entities;

public class Project
{
    public int Id { get; set; }

    public string Name { get; set; } = string.Empty;

    public string? Description { get; set; }

    public int? SupervisorId { get; set; }

    public ProjectStatus Status { get; set; } = ProjectStatus.Draft;

    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public User? Supervisor { get; set; }

    public ICollection<ProjectMember> Members { get; set; } = new List<ProjectMember>();
}
