# UrbanCart SQL Analysis (PostgreSQL)

End-to-end SQL analysis of **UrbanCart**, a Bangladeshi e-commerce dataset —
1,200 orders, 100 customers, 41 products, 4,800 order items and 1,200 payments
(Sep–Dec 2025). All analysis is done in **PostgreSQL** (pgAdmin), answering
24 business questions (Q1–Q4, Q6–Q25).

🎨 **Interactive report (Figma prototype):**
https://www.figma.com/design/b5SAEayTMvafq4Lc2RYWUi — press Present ▶ and click through the sections.

## Key findings

- **Revenue (completed orders): ৳1,353,914** from 713 completed orders;
  average order value **৳1,898.90**.
- **Cancellation is the big leak: 20.5%** of all orders (246 of 1,200).
  Gazipur cancels most (27.18%).
- **Chattogram is the top city** by revenue (৳188,440); **Dhaka is last**
  (৳72,030) despite being the capital — a marketing/assortment gap.
- **Power Bank** is the single highest-revenue product (৳186,200).
  Fashion (22.38%) and Grocery (22.21%) lead category revenue share.
- **Cash on Delivery dominates payments (40.67%)**, followed by bKash (29.08%)
  and Nagad (19.58%). Credit-card orders carry the highest average value.
- October was the peak revenue month (৳471,223).

## Repository contents

| File | What it is |
|---|---|
| `queries.sql` | All 24 PostgreSQL queries with the business question above each one |
| `setup.sql` | `CREATE TABLE` statements + CSV import commands |
| `data/` | The five source CSVs (DimCustomers, DimProducts, FactOrders, FactOrderItems, FactPayment) |

## How to run

1. Create a PostgreSQL database and open pgAdmin's Query Tool.
2. Run the `CREATE TABLE` part of `setup.sql`.
3. Import the CSVs with pgAdmin **Import/Export Data** (Format: csv, Header: on),
   in foreign-key-safe order:
   `customers → products → orders → order_items → payments`.
   Expected row counts: 100 / 41 / 1,200 / 4,800 / 1,200.
4. Run any query from `queries.sql`.

## Conventions

- Revenue counts **completed orders only**; line revenue = `quantity × unit_price` (BDT).
- Dates are stored as `M/D/YYYY` text and converted with
  `TO_DATE(order_date, 'MM/DD/YYYY')`.
- Conditional counts use PostgreSQL `COUNT(*) FILTER (WHERE ...)`.

## Skills demonstrated

Joins (inner/left), aggregation with `GROUP BY`/`HAVING`, `FILTER` conditional
aggregation, CTEs, window functions (`OVER (PARTITION BY ...)`), self-joins for
product-pair (market-basket) analysis, `EXISTS`/`NOT EXISTS`, date handling
with `TO_DATE`/`EXTRACT`, and data import with primary/foreign keys.
