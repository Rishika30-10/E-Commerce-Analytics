# 🛒 E-Commerce Analytics Database

A complete MySQL database project simulating an e-commerce platform with **sales analytics, customer segmentation, revenue reports, and product insights**.

## Database Schema

```
ecommerce_analytics/
├── regions        → 5 regions across India
├── customers      → 20 customers with tier segmentation
├── categories     → 10 product categories (with sub-categories)
├── products       → 20 products across all categories
├── orders         → 30 orders with status tracking
├── order_items    → line items per order
└── reviews        → product ratings and reviews
```

## ER Diagram (Relationships)
```
regions ──< customers ──< orders ──< order_items >── products >── categories
                                                         │
                                                       reviews
```

## Files

| File | Description |
|---|---|
| `01_schema.sql` | CREATE TABLE statements with constraints |
| `02_data.sql` | Sample INSERT data (20 customers, 20 products, 30 orders) |
| `03_queries.sql` | 20 analytical queries — JOINs, CTEs, window functions |
| `04_stored_procedures.sql` | 3 procedures, 1 function, 2 triggers |
| `05_views.sql` | 3 reporting views |

## SQL Concepts Covered

`JOINs` `Subqueries` `CTEs` `Window Functions` `RANK / DENSE_RANK / NTILE` `LAG / LEAD` `Stored Procedures` `Triggers` `Functions` `Views` `CASE WHEN` `Aggregations` `Date Functions`

## Key Analytical Queries

- Monthly revenue trend with MoM growth %
- Customer RFM segmentation (Recency, Frequency, Monetary)
- Product profitability with margin %
- Frequently bought together (product pairs)
- Top customers per region using window functions
- Repeat vs one-time customer analysis
- Gender-based purchasing behavior

## How to Run in PyCharm

1. Open PyCharm → **Database** tab (right side panel)
2. Click **+** → **Data Source** → **MySQL**
3. Enter your MySQL credentials → **Test Connection** → **OK**
4. Open each `.sql` file and run in order:
   - `01_schema.sql` → `02_data.sql` → `03_queries.sql` → `04_stored_procedures.sql` → `05_views.sql`
5. Right-click any query → **Execute**

## Tech Stack
`MySQL 8.0` `SQL`

---

> Made by [Your Name](https://github.com/yourusername)
