using Backend_API.Models;

namespace Backend_API.Data;

public interface IEmployeeStore
{
    IEnumerable<Employee> GetAll();
    Employee? GetById(int id);
    bool ExistsByEmail(string email);
    Employee Create(Employee employee);
}

public class EmployeeStore : IEmployeeStore
{
    private static readonly List<Employee> Employees =
    [
        new()
        {
            Id = 1,
            Name = "John Doe",
            Role = "Software Engineer",
            Email = "john.doe@example.com",
            PhotoUrl = "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400"
        },
        new()
        {
            Id = 2,
            Name = "Jane Smith",
            Role = "Product Manager",
            Email = "jane.smith@example.com",
            PhotoUrl = "https://images.unsplash.com/photo-1544723795-3fb6469f5b39?w=400"
        },
        new()
        {
            Id = 3,
            Name = "Bob Johnson",
            Role = "Project Manager",
            Email = "bob.johnson@example.com",
            PhotoUrl = "https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=400"
        },
        new()
        {
            Id = 4,
            Name = "Alice Williams",
            Role = "Business Analyst",
            Email = "alice.williams@example.com",
            PhotoUrl = "https://images.unsplash.com/photo-1504593811423-6dd665756598?w=400"
        },
        new()
        {
            Id = 5,
            Name = "Charlie Brown",
            Role = "Designer",
            Email = "charlie.brown@example.com",
            PhotoUrl = "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400"
        }
    ];

    public IEnumerable<Employee> GetAll() => Employees;

    public Employee? GetById(int id) => Employees.FirstOrDefault(employee => employee.Id == id);

    public bool ExistsByEmail(string email) =>
        Employees.Any(employee => employee.Email.Equals(email, StringComparison.OrdinalIgnoreCase));

    public Employee Create(Employee employee)
    {
        var newId = Employees.Count > 0 ? Employees.Max(e => e.Id) + 1 : 1;
        var newEmployee = new Employee
        {
            Id = newId,
            Name = employee.Name,
            Role = employee.Role,
            Email = employee.Email,
            PhotoUrl = employee.PhotoUrl
        };
        Employees.Add(newEmployee);
        return newEmployee;
    }
}

