CREATE TABLE recipes (
    recipe_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    rating FLOAT,
    calories INT,
    protein INT,
    fat INT,
    sodium INT
);

CREATE TABLE tags (
    tag_id INT PRIMARY KEY,
    tag_name VARCHAR(100) NOT NULL
);

CREATE TABLE recipe_tag (
    recipe_id INT,
    tag_id INT,
    PRIMARY KEY (recipe_id, tag_id),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id),
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id)
);
