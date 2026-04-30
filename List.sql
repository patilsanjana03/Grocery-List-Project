USE GroceryTrackerDB;
GO

-- 1. Insert 5 Different Users
INSERT INTO Users (Username, Email) VALUES 
('Rahul Sharma', 'rahul@email.com'),
('Priya Das', 'priya@email.com'),
('Amit Patel', 'amit@email.com'),
('Sara Khan', 'sara@email.com'),
('Kevin Peterson', 'kevin@email.com');

-- 2. Insert Recipes for these Users
INSERT INTO Recipes (RecipeName, PlannedDate, UserId) VALUES 
('Butter Chicken', '2026-04-15', 1),       -- For Rahul
('Paneer Tikka', '2026-04-15', 2),          -- For Priya
('Veggie Pasta', '2026-04-16', 3),          -- For Amit
('Beef Stir Fry', '2026-04-17', 4),         -- For Sara
('Oatmeal Breakfast', '2026-04-15', 5);     -- For Kevin

-- 3. Insert Ingredients linked to the Recipes
INSERT INTO Ingredients (ItemName, Quantity, RecipeId) VALUES 
-- Ingredients for Butter Chicken (Recipe 1)
('Chicken Breast', '500g', 1),
('Tomato Puree', '200ml', 1),
('Heavy Cream', '100ml', 1),

-- Ingredients for Paneer Tikka (Recipe 2)
('Paneer', '250g', 2),
('Yogurt', '1 cup', 2),
('Capsicum', '2 units', 2),

-- Ingredients for Veggie Pasta (Recipe 3)
('Penne Pasta', '400g', 3),
('Marinara Sauce', '1 jar', 3),

-- Ingredients for Beef Stir Fry (Recipe 4) — WAS MISSING IN ORIGINAL
('Beef Strips', '400g', 4),
('Soy Sauce', '3 tbsp', 4),
('Bell Peppers', '2 units', 4),

-- Ingredients for Oatmeal Breakfast (Recipe 5)
('Rolled Oats', '1 cup', 5),
('Blueberries', '50g', 5);