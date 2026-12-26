# Star Schema Data Model Blueprint — Power BI Desktop

## 1. Architecture Overview
The semantic model follows an **Enterprise Star Schema** design optimized for VertiPaq compression, fast DAX evaluation, and unambiguous single-direction filter propagation.

## 2. Core Fact Tables
| Table | Grain | Source / Origin | Primary Key / Keys |
|---|---|---|---|
| `fact_orders` | 1 row per order (99,441 rows) | Actual Olist | `order_id` |
| `fact_order_items` | 1 row per order line item (112,650 rows) | Actual Olist | `order_id`, `order_item_id` |
| `fact_payments` | 1 row per payment installment/method (103,886 rows) | Actual Olist | `order_id`, `payment_sequential` |
| `fact_reviews` | 1 row per order (latest review, 98,673 rows) | Actual Olist | `order_id` |
| `planning_marketing_assumptions` | 1 row per month × region × channel (600 rows) | Simulated Planning Benchmark | `year_month`, `region`, `channel` |
| `planning_finance_budget` | 1 row per month × region (100 rows) | Hybrid (Actual GMV/Freight + Benchmark Budget/COGS/OpEx) | `year_month`, `region` |
| `planning_inventory_parameters` | 1 row per category (73 rows) | Derived Velocity + Benchmark Stock-on-Hand | `category_english` |

## 3. Dimension Tables
| Table | Grain | Rows | Key |
|---|---|---|---|
| `dim_calendar` | 1 row per day (2016-09-01 to 2018-12-31) | 852 | `date` |
| `dim_customers` | 1 row per order-customer record | 99,441 | `customer_id` |
| `dim_customer_summary` | 1 row per unique human buyer (RFM & CLV) | 96,096 | `customer_unique_id` |
| `dim_products` | 1 row per SKU | 32,951 | `product_id` |
| `dim_sellers` | 1 row per marketplace seller | 3,095 | `seller_id` |
| `dim_geolocation_zip` | 1 row per unique Brazilian ZIP prefix | ~19,015 | `zip_code_prefix` |

## 4. Relationships & Cardinality
| From Table (Many) | Column | To Table (One) | Column | Cardinality | Cross-Filter |
|---|---|---|---|---|---|
| `fact_orders` | `purchase_date` | `dim_calendar` | `date` | Many-to-One (*:1) | Single |
| `fact_orders` | `customer_id` | `dim_customers` | `customer_id` | One-to-One (1:1) | Single |
| `dim_customers` | `customer_unique_id` | `dim_customer_summary` | `customer_unique_id` | Many-to-One (*:1) | Single |
| `fact_order_items` | `order_id` | `fact_orders` | `order_id` | Many-to-One (*:1) | Single |
| `fact_order_items` | `product_id` | `dim_products` | `product_id` | Many-to-One (*:1) | Single |
| `fact_order_items` | `seller_id` | `dim_sellers` | `seller_id` | Many-to-One (*:1) | Single |
| `fact_payments` | `order_id` | `fact_orders` | `order_id` | Many-to-One (*:1) | Single |
| `fact_reviews` | `order_id` | `fact_orders` | `order_id` | One-to-One / *:1 | Single |
| `planning_marketing_assumptions` | `year_month` | `dim_calendar` | `year_month` (bridge) | Many-to-Many / Bridge Table `dim_year_month` | Single |
| `planning_finance_budget` | `year_month` | `dim_year_month` | `year_month` | Many-to-One (*:1) | Single |

> **Best Practice Note:** Disable Auto Date/Time in Power BI Desktop options to cut model size by ~35%. Mark `dim_calendar` as the official Date Table. Use a small `dim_year_month` bridge and `dim_region` bridge to link `planning_*` tables cleanly to actual fact tables without ambiguous bi-directional paths.

## 5. Seven Report Pages & Phase 6 Features
1. **Executive Overview** — KPI Cards, Overall Health Score, Department Scorecards, Dynamic Title, Smart Narrative.
2. **Sales Performance** — Monthly Revenue & Profit Trend, Regional Sales, Product Categories, Pareto 80/20.
3. **Customer Analytics** — RFM Segmentation, CLV Analysis, Cohort Retention Heatmap, Repeat Purchases.
4. **Marketing Analytics** — Channel Performance, Marketing ROI, Lead Conversion Funnel, CPA/CPL, What-If Budget Simulator.
5. **Inventory & Operations** — Stock Health, Reorder Point Risk, Delivery SLA, Seller/Warehouse Comparison, Late Delivery → Complaint Root Cause.
6. **Finance Analytics** — Budget vs Actual Variance, Cost Breakdown, Profitability, Expense Distribution.
7. **Executive Decision Center** — KPI Scorecards, Department Rankings, Risks, Opportunities, Recommendations, Drill-Through Target Page + Custom Tooltip Page (`Tooltip_Category_Detail`).
