using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace GroceryListWebApi.Models;

public class Recipe
{
    public int RecipeId { get; set; }
    public string? RecipeName { get; set; }
    public DateTime PlannedDate { get; set; }

    public int UserId { get; set; }

    // This prevents the loop: Recipe -> User -> Recipe
    [JsonIgnore]
    public User? User { get; set; }

    // Relationship: One Recipe has many Ingredients
    public List<Ingredient> Ingredients { get; set; } = new();
}