# Building the Native `.pbix` in Power BI Desktop

> **Environment Transparency Note:** Power BI Desktop (`PBIDesktop.exe`) is **not installed** in the execution environment where this portfolio was generated. Because `.pbix` is a proprietary Microsoft binary container compiled by Power BI Desktop, no fake binary placeholder file has been placed here. Instead, **every production asset required to assemble `EnterpriseOperationsDashboard.pbix` in ~10 minutes** is included in this folder, alongside a **fully interactive 7-page offline HTML dashboard** (`Interactive_Executive_Dashboard.html`) and **10 high-resolution rendered PNG screenshots** (`../DashboardScreenshots/`).

## Quick Assembly Steps (Windows / Power BI Desktop)
1. **Launch Power BI Desktop** → *File → Options → Data Load* → Disable **Auto date/time** for performance.
2. **Import Clean Data:** Click *Get Data → Text/CSV* and load the prepared Star Schema tables from `../Dataset/`:
   - `dim_calendar.csv` (Mark as Date Table on column `date`)
   - `dim_customers.csv`, `dim_customer_summary.csv`, `dim_products.csv`, `dim_sellers.csv`, `dim_geolocation_zip.csv`
   - `fact_orders.csv`, `fact_order_items.csv`, `fact_payments.csv`, `fact_reviews.csv`
   - `planning_marketing_assumptions.csv`, `planning_finance_budget.csv`, `planning_inventory_parameters.csv`
   - *(Optional: to replicate the raw ETL in Power Query, paste scripts from `PowerQuery_M_ETL_Scripts.pq`.)*
3. **Create Relationships:** Wire the relationships exactly as specified in `StarSchema_Model_Blueprint.md`.
4. **Apply Custom Theme:** *View → Themes → Browse for themes* → select `EnterpriseOperationsDashboard_Theme.json`.
5. **Load DAX Measures:** Create a dedicated blank table named `Measures`, then copy the measures from `DAX_Measures_Library.dax` and `Field_Parameters_And_WhatIf.dax`.
6. **Build the 7 Report Pages:** Match the layouts shown in `../DashboardScreenshots/01_*.png` through `07_*.png` and `Interactive_Executive_Dashboard.html`.
7. **Add Phase 6 Interactivity:**
   - Add Page Navigation buttons (`Insert → Buttons → Navigator → Page navigator`).
   - Create Bookmarks for *All Regions*, *Underperforming SLA Regions*, and *High-ROI Marketing View*.
   - Configure a Drill-Through page (`Category & Region Deep Dive`) and a Report Page Tooltip (`Tooltip_SLA_Detail`, Canvas 320×240 px).
   - Enable Mobile Layout (*View → Mobile Layout*) for Executive Overview and Decision Center.
8. **Save** as `EnterpriseOperationsDashboard.pbix` inside this `PowerBI/` folder.
