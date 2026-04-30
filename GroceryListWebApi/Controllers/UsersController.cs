using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using GroceryListWebApi.Data;
using GroceryListWebApi.Models;

namespace GroceryListWebApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class UsersController : ControllerBase
{
    private readonly AppDbContext _context;

    public UsersController(AppDbContext context)
    {
        _context = context;
    }

    // GET: api/Users
    // Returns all users with their recipes (and each recipe's ingredients)
    [HttpGet]
    public async Task<ActionResult<IEnumerable<User>>> GetAllUsers()
    {
        return await _context.Users
            .Include(u => u.Recipes)
                .ThenInclude(r => r.Ingredients)
            .ToListAsync();
    }

    // GET: api/Users/3
    // Returns one specific user by their ID
    [HttpGet("{id}")]
    public async Task<ActionResult<User>> GetUserById(int id)
    {
        var user = await _context.Users
            .Include(u => u.Recipes)
                .ThenInclude(r => r.Ingredients)
            .FirstOrDefaultAsync(u => u.UserId == id);

        if (user == null)
            return NotFound($"User with ID {id} was not found.");

        return user;
    }

    // POST: api/Users
    // Adds a new user
    // Request body example: { "username": "Neha Singh", "email": "neha@email.com" }
    [HttpPost]
    public async Task<ActionResult<User>> CreateUser(User user)
    {
        _context.Users.Add(user);
        await _context.SaveChangesAsync();

        return CreatedAtAction(nameof(GetUserById), new { id = user.UserId }, user);
    }
}