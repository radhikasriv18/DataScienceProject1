
-- 1. Top 10 most common tags across recipes
SELECT t.tag_name, COUNT(rt.recipe_id) AS recipe_count
FROM recipe_tag rt
JOIN tags t ON rt.tag_id = t.tag_id
GROUP BY t.tag_name
ORDER BY recipe_count DESC
LIMIT 10;

-- 2. Recipes with the highest rating
SELECT recipe_id, title, rating
FROM recipes
ORDER BY rating DESC
LIMIT 10;

-- 3. Recipes with more than one tag
SELECT r.title, COUNT(rt.tag_id) AS tag_count
FROM recipes r
JOIN recipe_tag rt ON r.recipe_id = rt.recipe_id
GROUP BY r.title
HAVING tag_count > 1
ORDER BY tag_count DESC
LIMIT 10;

-- 4. All tags assigned to 'Chocolate Cake'
SELECT r.title, t.tag_name
FROM recipes r
JOIN recipe_tag rt ON r.recipe_id = rt.recipe_id
JOIN tags t ON rt.tag_id = t.tag_id
WHERE r.title = 'Chocolate Cake';

-- 5. Number of recipes per tag (distribution)
SELECT t.tag_name, COUNT(rt.recipe_id) AS recipe_count
FROM tags t
LEFT JOIN recipe_tag rt ON t.tag_id = rt.tag_id
GROUP BY t.tag_name
ORDER BY recipe_count DESC;

-- 6. Recipes with 'chicken' tag
SELECT r.title, r.rating, r.calories
FROM recipes r
JOIN recipe_tag rt ON r.recipe_id = rt.recipe_id
JOIN tags t ON rt.tag_id = t.tag_id
WHERE t.tag_name = 'chicken';

-- 7. Recipes tagged both 'dinner' and 'healthy'
SELECT r.title
FROM recipes r
JOIN recipe_tag rt1 ON r.recipe_id = rt1.recipe_id
JOIN tags t1 ON rt1.tag_id = t1.tag_id
JOIN recipe_tag rt2 ON r.recipe_id = rt2.recipe_id
JOIN tags t2 ON rt2.tag_id = t2.tag_id
WHERE t1.tag_name = 'dinner' AND t2.tag_name = 'healthy';

-- 8. Average calories grouped by tag
SELECT t.tag_name, AVG(r.calories) AS avg_calories
FROM tags t
JOIN recipe_tag rt ON t.tag_id = rt.tag_id
JOIN recipes r ON rt.recipe_id = r.recipe_id
GROUP BY t.tag_name
ORDER BY avg_calories DESC
LIMIT 10;

-- 9. Find recipes that share at least 2 tags
SELECT r1.title AS recipe1, r2.title AS recipe2, COUNT(*) AS shared_tags
FROM recipe_tag rt1
JOIN recipe_tag rt2 
  ON rt1.tag_id = rt2.tag_id AND rt1.recipe_id < rt2.recipe_id
JOIN recipes r1 ON rt1.recipe_id = r1.recipe_id
JOIN recipes r2 ON rt2.recipe_id = r2.recipe_id
GROUP BY r1.title, r2.title
HAVING shared_tags >= 2
ORDER BY shared_tags DESC
LIMIT 10;

-- 10. Top 5 recipes by protein content
SELECT title, protein
FROM recipes
WHERE protein IS NOT NULL
ORDER BY protein DESC
LIMIT 5;
