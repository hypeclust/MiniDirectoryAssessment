using Backend_API.Data;
using Backend_API.Models;
using Microsoft.AspNetCore.Mvc;

namespace Backend_API.Controllers;

[ApiController]
[Route("api/[controller]")]
public class EmployeesController : ControllerBase
{
    private readonly IEmployeeStore _store;

    public EmployeesController(IEmployeeStore store)
    {
        _store = store;
    }

    [HttpGet]
    public ActionResult<IEnumerable<Employee>> GetEmployees([FromQuery] string? search)
    {
        Console.WriteLine($"  [EmployeesController] GET /api/employees - Search: '{search ?? "none"}'");
        var employees = _store.GetAll();

        if (!string.IsNullOrWhiteSpace(search))
        {
            var normalized = search.Trim().ToLowerInvariant();
            employees = employees.Where(employee =>
                employee.Name.ToLowerInvariant().Contains(normalized));
        }

        var count = employees.Count();
        Console.WriteLine($"  [EmployeesController] Returning {count} employee(s)");
        return Ok(employees);
    }

    [HttpGet("{id:int}")]
    public ActionResult<Employee> GetEmployee(int id)
    {
        Console.WriteLine($"  [EmployeesController] GET /api/employees/{id}");
        var employee = _store.GetById(id);
        if (employee is null)
        {
            Console.WriteLine($"  [EmployeesController] Employee {id} not found");
            return NotFound();
        }

        Console.WriteLine($"  [EmployeesController] Returning employee: {employee.Name}");
        return Ok(employee);
    }

    [HttpPost]
    public ActionResult<Employee> CreateEmployee([FromBody] Employee employee)
    {
        Console.WriteLine($"  [EmployeesController] POST /api/employees - Creating: {employee.Name}");
        
        if (string.IsNullOrWhiteSpace(employee.Name))
        {
            return BadRequest(new { error = "Name is required" });
        }
        
        if (string.IsNullOrWhiteSpace(employee.Role))
        {
            return BadRequest(new { error = "Role is required" });
        }
        
        if (string.IsNullOrWhiteSpace(employee.Email))
        {
            return BadRequest(new { error = "Email is required" });
        }

        var normalizedEmail = employee.Email.Trim();
        if (_store.ExistsByEmail(normalizedEmail))
        {
            return Conflict(new { error = $"An employee with email '{normalizedEmail}' already exists." });
        }

        // Set default photo URL if not provided
        if (string.IsNullOrWhiteSpace(employee.PhotoUrl))
        {
            employee.PhotoUrl = "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400";
        }

        employee.Name = employee.Name.Trim();
        employee.Role = employee.Role.Trim();
        employee.Email = normalizedEmail;
        employee.PhotoUrl = employee.PhotoUrl.Trim();

        var createdEmployee = _store.Create(employee);
        Console.WriteLine($"  [EmployeesController] Created employee with ID: {createdEmployee.Id}");
        
        return CreatedAtAction(
            nameof(GetEmployee),
            new { id = createdEmployee.Id },
            createdEmployee);
    }
}


