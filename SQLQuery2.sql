-- 1. CLEAN START: Resets IDs and deletes old messy data
DELETE FROM Ingredients;
DELETE FROM Recipes;
DBCC CHECKIDENT ('Recipes', RESEED, 0);
DBCC CHECKIDENT ('Ingredients', RESEED, 0);

-- 2. CREATE 35 RECIPES (5 Users x 7 Days)
-- Monday April 20th to Sunday April 26th
INSERT INTO Recipes (RecipeName, PlannedDate, UserId) VALUES 
-- Rahul Sharma (User 1)
('Chicken Curry', '2026-04-20', 1), ('Fish Fry', '2026-04-21', 1), ('Egg Roast', '2026-04-22', 1), ('Mutton Kebabs', '2026-04-23', 1), ('Prawns Masala', '2026-04-24', 1), ('Grilled Chicken', '2026-04-25', 1), ('Mutton Biryani', '2026-04-26', 1),
-- Priya Das (User 2)
('Paneer Tikka', '2026-04-20', 2), ('Dal Tadka', '2026-04-21', 2), ('Palak Paneer', '2026-04-22', 2), ('Chana Masala', '2026-04-23', 2), ('Baingan Bharta', '2026-04-24', 2), ('Aloo Gobhi', '2026-04-25', 2), ('Veg Biryani', '2026-04-26', 2),
-- Kevin Peterson (User 3)
('Oats & Milk', '2026-04-20', 3), ('Greek Salad', '2026-04-21', 3), ('Protein Shake', '2026-04-22', 3), ('Quinoa Bowl', '2026-04-23', 3), ('Tofu Stir Fry', '2026-04-24', 3), ('Fruit Bowl', '2026-04-25', 3), ('Boiled Veggies', '2026-04-26', 3),
-- Sanjana Patil (User 4 - YOU)
('Pasta Alfredo', '2026-04-20', 4), ('Veggie Pizza', '2026-04-21', 4), ('Lasagna', '2026-04-22', 4), ('Mushroom Risotto', '2026-04-23', 4), ('Cheese Ravioli', '2026-04-24', 4), ('Potato Gnocchi', '2026-04-25', 4), ('Spaghetti', '2026-04-26', 4),
-- Amit Patel (User 5)
('Maggi Noodles', '2026-04-20', 5), ('Bread Toast', '2026-04-21', 5), ('Masala Omelette', '2026-04-22', 5), ('Veg Poha', '2026-04-23', 5), ('Rava Upma', '2026-04-24', 5), ('Club Sandwich', '2026-04-25', 5), ('Curd Rice', '2026-04-26', 5);

-- 3. ADD INGREDIENTS FOR ALL USERS (Monday April 20th Recipes)
INSERT INTO Ingredients (RecipeId, [Name], Category, Quantity, Unit, PricePerUnit, IsPurchased, Notes) VALUES 
-- USER 1: Rahul - Chicken Curry (RecipeId 1)
(1, 'Chicken', 'Meat', 1.000, 'kg', 280.00, 0, 'Fresh curry cut'),
(1, 'Onions', 'Vegetables', 3.000, 'piece', 5.00, 0, 'Medium sized'),
(1, 'Cooking Oil', 'Oils', 0.150, 'litre', 110.00, 0, NULL),
(1, 'Ginger-Garlic Paste', 'Spices', 0.050, 'kg', 60.00, 0, 'Homemade preferred'),

-- USER 2: Priya - Paneer Tikka (RecipeId 8)
(8, 'Paneer', 'Dairy', 0.500, 'kg', 200.00, 0, 'Soft cubes'),
(8, 'Yogurt (Curd)', 'Dairy', 0.250, 'kg', 40.00, 0, 'Hung curd'),
(8, 'Capsicum', 'Vegetables', 2.000, 'piece', 15.00, 0, 'Green and Red'),
(8, 'Kashmiri Red Chilli', 'Spices', 0.020, 'kg', 30.00, 0, 'For color'),

-- USER 3: Kevin - Oats & Milk (RecipeId 15)
(15, 'Rolled Oats', 'Grains', 0.500, 'kg', 120.00, 0, 'Gluten free'),
(15, 'Milk', 'Dairy', 1.000, 'litre', 65.00, 0, 'Full cream'),
(15, 'Honey', 'Sweetener', 0.200, 'kg', 150.00, 0, 'Organic'),
(15, 'Almonds', 'Nuts', 0.100, 'kg', 90.00, 0, 'Sliced'),

-- USER 4: Sanjana - Pasta Alfredo (RecipeId 22)
(22, 'Penne Pasta', 'Grains', 0.500, 'kg', 85.00, 0, 'Durum wheat'),
(22, 'Fresh Cream', 'Dairy', 0.200, 'litre', 115.00, 0, NULL),
(22, 'Garlic', 'Vegetables', 0.050, 'kg', 20.00, 0, 'Finely minced'),
(22, 'Parmesan Cheese', 'Dairy', 0.100, 'kg', 350.00, 0, 'Grated'),

-- USER 5: Amit - Maggi Noodles (RecipeId 29)
(29, 'Maggi Noodles', 'Instant', 4.000, 'piece', 14.00, 0, 'Masala flavor'),
(29, 'Carrots', 'Vegetables', 0.100, 'kg', 10.00, 0, 'Finely chopped'),
(29, 'Green Peas', 'Vegetables', 0.100, 'kg', 15.00, 0, 'Frozen'),
(29, 'Butter', 'Dairy', 0.020, 'kg', 25.00, 0, 'Salted');