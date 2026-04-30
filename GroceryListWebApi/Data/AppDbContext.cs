using Microsoft.EntityFrameworkCore;
using GroceryListWebApi.Models;

namespace GroceryListWebApi.Data; // Ensure this matches your folder name

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<User> Users { get; set; }
    public DbSet<Recipe> Recipes { get; set; }
    public DbSet<Ingredient> Ingredients { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // 1. Tell EF that IngredientId is the Primary Key
        modelBuilder.Entity<Ingredient>()
            .HasKey(i => i.IngredientId);

        // 2. Map the relationship
        modelBuilder.Entity<Ingredient>()
            .HasOne(i => i.Recipe)
            .WithMany(r => r.Ingredients)
            .HasForeignKey(i => i.RecipeId);

        base.OnModelCreating(modelBuilder);
    }
}