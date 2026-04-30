using System.Text.Json.Serialization;

namespace GroceryListWebApi.Models;

public class Ingredient
{
    // These must match your SSMS screenshot exactly
    public int IngredientId { get; set; }
    public string? Quantity { get; set; } // Note: Your DB is nvarchar(50)
    public int RecipeId { get; set; }
    public string? Name { get; set; }
    public string? Category { get; set; }
    public string? Unit { get; set; }
    public decimal PricePerUnit { get; set; }
    public bool IsPurchased { get; set; }
    public string? Notes { get; set; }

    [JsonIgnore]
    public Recipe? Recipe { get; set; }
}