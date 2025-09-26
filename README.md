# DataScienceProject1

# Graph vs Relational Database Benchmark Project

This project benchmarks **Neo4j (graph)** and **MySQL (relational)** databases on two datasets:

- **Epicurious Recipes Dataset** (real-world, high-dimensional tag data).
- **Northwind Dataset** (classic business schema for orders/customers).

The goal: **evaluate how graph vs relational models handle the same data, document architecture, and ensure reproducibility.**

---

## Epicurious Recipes Dataset (Kaggle)

### 🔗 Dataset

- **Source**: [Epicurious Recipes (Kaggle)](https://www.kaggle.com/hugodarwood/epirecipes)
- Adapted for **Neo4j Aura Free (cloud free tier)**.
- Cleaned to ~5,000 recipes and ~100 tags.

### 🧹 Data Preparation

Steps applied:

- **Filtering**: Selected subset of recipes (by rating/sample).
- **Normalization**: Converted 680+ wide tag columns into a `recipe_tag.csv` link table.
- **De-duplication**: Removed duplicate recipes/tags.
- **Type handling**: Converted nutrition fields (calories, protein, fat, sodium) into integers.
- **Encoding fixes**: Corrected characters (e.g., _bon appétit_).

**Tools used:**

- Python with pandas (`drop_duplicates()`, `fillna(0)`, `astype(int)`).

### Final Dataset Files

- `recipes.csv` → `recipe_id, title, rating, calories, protein, fat, sodium`
- `tags.csv` → `tag_id, tag_name`
- `recipe_tag.csv` → `recipe_id, tag_id`

### 🗄 Schema Design

**Neo4j (Graph Model)**

- **Nodes:**
  - `(:Recipe {recipe_id, title, rating, calories, protein, fat, sodium})`
  - `(:Tag {tag_id, tag_name})`
- **Relationships:**
  - `(r:Recipe)-[:Has_Tag]->(t:Tag)`

**MySQL (Relational Model)**

- **Tables:** `recipes`, `tags`, `recipe_tag`
- Schema creation script: **`creating schema and table for epicurious.sql`**

### How to Reproduce

**Neo4j**

1. Sign up for [Neo4j Aura Free](https://neo4j.com/cloud/aura/).
2. Import CSVs via **Data Importer**.
3. Map:
   - `recipes.csv` → Recipe
   - `tags.csv` → Tag
   - `recipe_tag.csv` → Has_Tag relationship
4. Run Cypher queries from `Epicurious_Cypher`

**MySQL**

1. Install **MySQL Workbench**.
2. Run `creating schema and table for epicurious.sql` to create tables.
3. Import CSVs into respective tables.
4. Run `Epiqurious sql queries`.

---

## 🏢 Northwind Dataset

### 🔗 Dataset

- **Source**: [Northwind Database Sample](https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs)
- Classic business dataset for orders, products, suppliers, and customers.

### Setup

- Tables & schema creation scripts: **`creating schema and table for northwind.sql`**
- Queries & results: documented in the report.

### Reproducibility

1. Run `creating schema and table for northwind.sql` to create tables.
2. Import provided dataset (CSV inserts included in repo).
3. Execute queries from `northwind_cypher` and `northwind_cypher`

---

## References

- [Epicurious Recipes Dataset (Kaggle)](https://www.kaggle.com/hugodarwood/epirecipes)
- [Northwind Database Sample (GitHub)](https://github.com/Microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs)
- [Neo4j Aura Free](https://neo4j.com/cloud/aura/)
- [MySQL Workbench Download](https://dev.mysql.com/downloads/workbench/)
