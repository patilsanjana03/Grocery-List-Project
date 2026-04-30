using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using GroceryListWebApi.Data;
using GroceryListWebApi.Models;

namespace GroceryListWebApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class IngredientsController : ControllerBase
{
    private readonly AppDbContext _context;

    public IngredientsController(AppDbContext context)
    {
        _context = context;
    }

    // GET: api/Ingredients/ByRecipe/1
    // Returns all ingredients for a specific recipe
    [HttpGet("ByRecipe/{recipeId}")]
    public async Task<ActionResult<IEnumerable<Ingredient>>> GetIngredientsByRecipe(int recipeId)
    {
        var recipeExists = await _context.Recipes.AnyAsync(r => r.RecipeId == recipeId);

        if (!recipeExists)
            return NotFound($"Recipe with ID {recipeId} was not found.");

        return await _context.Ingredients
            .Where(i => i.RecipeId == recipeId)
            .ToListAsync();
    }

    // POST: api/Ingredients
    // Adds a new ingredient to an existing recipe
    // Request body example: { "itemName": "Garlic", "quantity": "3 cloves", "recipeId": 1 }
    [HttpPost]
    public async Task<ActionResult<Ingredient>> AddIngredient(Ingredient ingredient)
    {
        var recipeExists = await _context.Recipes.AnyAsync(r => r.RecipeId == ingredient.RecipeId);

        if (!recipeExists)
            return BadRequest($"Recipe with ID {ingredient.RecipeId} does not exist.");

        _context.Ingredients.Add(ingredient);
        await _context.SaveChangesAsync();

        return CreatedAtAction(nameof(GetIngredientsByRecipe),
            new { recipeId = ingredient.RecipeId }, ingredient);
    }

    // DELETE: api/Ingredients/5
    // Removes an ingredient by its ID
    [HttpDelete("{id}")]
    public async Task<IActionResult> DeleteIngredient(int id)
    {
        var ingredient = await _context.Ingredients.FindAsync(id);

        if (ingredient == null)
            return NotFound($"Ingredient with ID {id} was not found.");

        _context.Ingredients.Remove(ingredient);
        await _context.SaveChangesAsync();

        return NoContent();
    }
}