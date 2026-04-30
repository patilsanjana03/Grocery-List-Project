using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using GroceryListWebApi.Data;
using GroceryListWebApi.Models;

namespace GroceryListWebApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class RecipesController : ControllerBase
{
    private readonly AppDbContext _context;

    public RecipesController(AppDbContext context)
    {
        _context = context; // This is where _context is defined!
    }

    [HttpGet("GetGroceryList")]
    public async Task<ActionResult<IEnumerable<Recipe>>> GetGroceryList(DateTime? plannedDate)
    {
        if (_context.Recipes == null) return NotFound();

        var query = _context.Recipes
            .Include(r => r.Ingredients)
            .AsQueryable();

        if (plannedDate.HasValue)
        {
            query = query.Where(r => r.PlannedDate.Date == plannedDate.Value.Date);
        }

        return await query.ToListAsync();
    }
}