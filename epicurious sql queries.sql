
--  Top-10 entries by rating
SELECT recipe_id, title, rating
FROM recipes
ORDER BY rating DESC
LIMIT 10;

-- Top-20 most common ingredients (tags)
SELECT t.tag_name, COUNT(*) AS usage_count
FROM recipe_tag rt
JOIN tags t ON rt.tag_id = t.tag_id
GROUP BY t.tag_name
ORDER BY usage_count DESC
LIMIT 20;

--  Entries with both "chicken" and "garlic"
SELECT r.recipe_id, r.title, r.rating
FROM recipes r
JOIN recipe_tag rt1 ON r.recipe_id = rt1.recipe_id
JOIN tags t1 ON rt1.tag_id = t1.tag_id
JOIN recipe_tag rt2 ON r.recipe_id = rt2.recipe_id
JOIN tags t2 ON rt2.tag_id = t2.tag_id
WHERE t1.tag_name = 'chicken'
  AND t2.tag_name = 'garlic';

--  High protein ≥12g & low fat ≤15g
SELECT recipe_id, title, protein, fat
FROM recipes
WHERE protein >= 12 AND fat <= 15
ORDER BY protein DESC, fat ASC;

--  Best protein-per-calorie ratio
SELECT recipe_id, title, protein, calories, (protein / calories) AS ratio
FROM recipes
WHERE calories > 0
ORDER BY ratio DESC
LIMIT 20;

-- Frequent ingredient pairs (top 100)
SELECT t1.tag_name AS tag1, t2.tag_name AS tag2, COUNT(*) AS pair_count
FROM recipe_tag rt1
JOIN recipe_tag rt2 ON rt1.recipe_id = rt2.recipe_id AND rt1.tag_id < rt2.tag_id
JOIN tags t1 ON rt1.tag_id = t1.tag_id
JOIN tags t2 ON rt2.tag_id = t2.tag_id
GROUP BY t1.tag_name, t2.tag_name
ORDER BY pair_count DESC
LIMIT 100;

-- Average rating per ingredient (≥30 recipes)
SELECT t.tag_name, AVG(r.rating) AS avg_rating, COUNT(*) AS recipe_count
FROM recipe_tag rt
JOIN recipes r ON rt.recipe_id = r.recipe_id
JOIN tags t ON rt.tag_id = t.tag_id
GROUP BY t.tag_name
HAVING COUNT(*) >= 30
ORDER BY avg_rating DESC;

-- Top-30 categories by count
SELECT t.tag_name, COUNT(*) AS usage_count
FROM recipe_tag rt
JOIN tags t ON rt.tag_id = t.tag_id
GROUP BY t.tag_name
ORDER BY usage_count DESC
LIMIT 30;

-- Best average rating by category (≥20 recipes)
SELECT t.tag_name, AVG(r.rating) AS avg_rating, COUNT(*) AS recipe_count
FROM recipe_tag rt
JOIN recipes r ON rt.recipe_id = r.recipe_id
JOIN tags t ON rt.tag_id = t.tag_id
GROUP BY t.tag_name
HAVING COUNT(*) >= 20
ORDER BY avg_rating DESC;

--  Ingredients most used in high-rated entries
SELECT t.tag_name, COUNT(*) AS usage_count
FROM recipe_tag rt
JOIN recipes r ON rt.recipe_id = r.recipe_id
JOIN tags t ON rt.tag_id = t.tag_id
WHERE r.rating >= 4.5
GROUP BY t.tag_name
ORDER BY usage_count DESC
LIMIT 30;
