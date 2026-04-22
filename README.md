# Zepto Inventory & Pricing Analysis — SQL Project

A beginner-to-intermediate SQL project analyzing real-world e-commerce inventory data from **Zepto**, one of India's fastest-growing quick-commerce platforms. This project covers end-to-end data work: schema setup, data cleaning, exploration, and business-driven insights.

---

## Project Overview

This project answers key business questions around pricing, discounts, stock availability, and inventory weight using structured SQL queries on Zepto's product catalog. It simulates the kind of analysis a data or business analyst might perform to support decisions in retail or e-commerce.

**Tools Used:** PostgreSQL · pgAdmin  
**Dataset Source:** [Kaggle — Zepto Inventory Dataset](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset)

---

## Repository Structure

```
zepto-sql-analysis/
├── zepto_analysis.sql     ← All queries: schema, cleaning, and analysis
└── README.md
```

---

## Database Schema

```sql
CREATE TABLE zepto (
    sku_id               SERIAL PRIMARY KEY,
    category             VARCHAR(120),
    name                 VARCHAR(150) NOT NULL,
    mrp                  NUMERIC(8,2),
    discountPercent      NUMERIC(5,2),
    availableQuantity    INTEGER,
    discountedSellingPrice NUMERIC(8,2),
    weightInGms          INTEGER,
    outOfStock           BOOLEAN,
    quantity             INTEGER
);
```

Each row represents a unique SKU (Stock Keeping Unit). The same product may appear multiple times with different weights, packaging, or discount tiers — which is typical of real e-commerce catalog data.

---

## Data Cleaning Steps

Before running any analysis, the raw data was cleaned in three steps:

1. **Null check** — Verified no critical columns contained NULL values
2. **Removed invalid entries** — Deleted rows where `mrp = 0` (products with no price are analytically meaningless)
3. **Paise → Rupees conversion** — The original dataset stored prices in paise; both `mrp` and `discountedSellingPrice` were divided by 100 to convert to rupees
4. **Column rename** — Fixed the typo `avaiableQuantity` → `availableQuantity`

---

## Exploratory Data Analysis

| Check | Query Goal |
|---|---|
| Row count | Total number of SKUs in the dataset |
| Sample rows | Quick visual inspection of data quality |
| NULL values | Confirmed data completeness across all key columns |
| Distinct categories | Found all 14 product categories |
| Stock status | Split between in-stock vs. out-of-stock products |
| Duplicate names | Identified products listed multiple times (expected — different weights/sizes) |

---

## Business Analysis Queries

### Q1 — Top 10 Best-Value Products by Discount
Ranked products by discount percentage to identify which items offer the steepest markdowns — useful for promotional or marketing decisions.

### Q2 — High-MRP Products That Are Out of Stock
Surfaced premium-priced products currently unavailable, highlighting potential lost revenue from stockouts.

### Q3 — Estimated Revenue by Category
Calculated `discountedSellingPrice × availableQuantity` per category to estimate potential revenue if all current stock sells — giving a view of which categories drive the most value.

### Q4 — Premium Products with Low Discounts
Filtered for products priced above ₹500 with less than 10% discount — identifying items where customers pay near full price, relevant for margin analysis.

### Q5 — Top 5 Categories by Average Discount
Identified which product categories offer the highest average discounts, useful for understanding pricing strategy across segments.

### Q6 — Price Per Gram (Value Efficiency)
For products weighing 100g or more, calculated `discountedSellingPrice / weightInGms` to find the best value-for-weight products — a practical metric for comparing packaged goods.

### Q7 — Weight Segmentation (Low / Medium / Bulk)
Bucketed all products into weight tiers using a `CASE` statement:
- **Low** — under 1,000g
- **Medium** — 1,000g to 4,999g
- **Bulk** — 5,000g and above

### Q8 — Total Inventory Weight by Category
Calculated total physical stock weight per category (`weightInGms × availableQuantity`), which can inform logistics and warehouse planning.

---

## Key Insights

- **14 distinct product categories** exist in the dataset
- A significant portion of SKUs are **out of stock**, representing potential lost sales
- The **paise-to-rupee conversion** was a critical data quality fix — without it, all monetary analysis would be inflated by 100×
- Some product names appear **multiple times** due to variations in weight/packaging — this is intentional catalog behavior, not dirty data
- **Price-per-gram analysis** reveals meaningful variation in value across similar product types

---

## How to Run This Project

1. Set up a PostgreSQL database (e.g., via pgAdmin)
2. Create the table using the schema at the top of `zepto_analysis.sql`
3. Import `zepto_v2.csv` using pgAdmin's Import/Export tool (make sure to skip the `sku_id` column — it is auto-generated)
4. Run the queries in order — cleaning steps first, then analysis

---

## About

This is my first data analytics project, built to practice SQL for real-world business analysis.  
Feel free to fork, star ⭐, or reach out with feedback!
