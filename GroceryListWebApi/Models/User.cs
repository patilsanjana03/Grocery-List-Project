using System.Collections.Generic;

namespace GroceryListWebApi.Models;

public class User
{
    public int UserId { get; set; }
    public string? Username { get; set; }
    public string? Email { get; set; }

    // Relationship: One User has many Recipes
    public List<Recipe> Recipes { get; set; } = new();
}