namespace Backend_API.Models;

public class Employee
{
    public int Id { get; set; }

    public required string Name { get; set; }

    public required string Role { get; set; }

    public required string Email { get; set; }

    public required string PhotoUrl { get; set; }
}



