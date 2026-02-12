# Star-Schema-design
Designed and implemented a Star Schema data model using MySQL including fact and dimension tables with analytical queries.

## 📌 Objective
Design and implement a Star Schema for retail sales data using MySQL Workbench.

## 🏗️ Data Model Structure
### ⭐ Fact Table
- fact_sales

### 📊 Dimension Tables
- dim_customer
- dim_product
- dim_date

(Note: superstore_raw was used as staging table for ETL process.)

## ⚙️ Steps Performed

1. Created raw staging table and inserted mini dataset.
2. Created dimension tables using DISTINCT values.
3. Created fact table with foreign key relationships.
4. Inserted transactions mapped to dimension IDs.
5. Created indexes on join keys.
6. Executed analytical queries using star schema joins.
7. Validated record counts and checked for missing key matches.
8. Exported EER diagram as star_schema_diagram.png.

## 📈 Analytical Queries

- Total Sales by Category
- Monthly Sales Trend
- Sales by Customer Segment
- 
## 🛠️ Tools Used
- MySQL Workbench
- SQL
- Star Schema Data Modeling
- 
## ✅ Validation

- Raw table records = 15
- Fact table records = 15
- No missing foreign key matches
