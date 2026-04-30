SELECT 
    u.Username AS [User Name],
    r.RecipeName AS [Dish Name],
    r.PlannedDate,
    i.IngredientId AS [Id],
    i.RecipeId AS [Link ID],
    i.Name,
    i.Category,
    i.Quantity,
    i.Unit,
    i.PricePerUnit,
    i.IsPurchased,
    i.Notes
FROM Users u
JOIN Recipes r ON u.UserId = r.UserId
JOIN Ingredients i ON r.RecipeId = i.RecipeId
ORDER BY u.Username, r.PlannedDate;