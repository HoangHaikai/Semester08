namespace CapstoneDiagramSystem.Api.Entities;

public class ProjectMember
{
    public int ProjectId { get; set; }

    public int UserId { get; set; }

    public string MemberRole { get; set; } = "Member";

    public Project Project { get; set; } = null!;

    public User User { get; set; } = null!;
}
