USE GroceryTrackerDB;
GO

-- 1. The Users Table (The Parent)
CREATE TABLE Users (
    UserId INT PRIMARY KEY IDENTITY(1,1), -- IDENTITY means it auto-counts 1, 2, 3...
    Username NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100)
);

-- 2. The Recipes Table (The Middle Link)
CREATE TABLE Recipes (
    RecipeId INT PRIMARY KEY IDENTITY(1,1),
    RecipeName NVARCHAR(200) NOT NULL,
    PlannedDate DATETIME NOT NULL,
    UserId INT NOT NULL, 
    -- This is the Foreign Key you asked for! 
    -- It ensures every recipe belongs to a real user.
    CONSTRAINT FK_Recipe_User FOREIGN KEY (UserId) REFERENCES Users(UserId)
);

-- 3. The Ingredients Table (The Details)
CREATE TABLE Ingredients (
    IngredientId INT PRIMARY KEY IDENTITY(1,1),
    ItemName NVARCHAR(100) NOT NULL,
    Quantity NVARCHAR(50),
    RecipeId INT NOT NULL,
    -- This Foreign Key links the ingredient back to the specific recipe.
    CONSTRAINT FK_Ingredient_Recipe FOREIGN KEY (RecipeId) REFERENCES Recipes(RecipeId)
);