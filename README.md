# Enterprise Business Operations Analytics & Executive Decision Intelligence (Task 6)

**Maincrafts Technology — Business Analytics (Excel + Power BI) Internship Project**

A complete, enterprise-grade cross-functional analytics solution covering **Phase 1 through Phase 9**, built on the **Olist Brazilian E-Commerce Public Dataset** (`Task_6_Dataset/`, 9 raw CSVs, 99,441 orders, Sep 2016 – Oct 2018, currency: **BRL / R$**).

> **Data Provenance Transparency:** Sales, Customers, Products, Sellers, Payments, Reviews, and Delivery Operations use **100% actual Olist records**. Non-Olist planning domains required by Task 6 (Marketing Campaigns, Finance Budgets/COGS/OpEx, Inventory Stock-on-Hand/ROP) are modeled transparently in separate `planning_*.csv` tables explicitly tagged with `data_origin`.

---

## Executive Snapshot
| Metric | Value | Status / Note |
|---|---|---|
| Total GMV (Actual Olist) | **R$ 13,591,643.70** | 112,650 items sold |
| Total Payment Value | **R$ 16,008,872.12** | 99,441 total orders |
| YoY GMV Growth (Jan–Aug 2018 vs 2017) | **+137.3%** | Strong acquisition engine |
| On-Time Delivery Rate | **91.89%** | Late orders average 2.57★ vs 4.29★ on-time |
| Repeat Purchase Rate | **3.04%** | #1 strategic risk (96.96% single-order buyers) |
| Pareto 80/20 Concentration | **18 / 74 categories = 81.2% GMV** | 8,536 / 32,951 SKUs = 80% GMV |
| Overall Business Health Score | **73.3 / 100** | Amber (weighted across 6 departments) |

---

## Folder Structure & Deliverables
```text
Task_6/
├── Task_6_Dataset/                     # Original raw Olist CSV files (untouched)
├── Dataset/                            # Phase 2 cleaned star-schema CSVs + Calendar + planning tables
├── Excel/
│   ├── DataPreparation.xlsx            # Phase 2: raw audit, ETL log, QA checks, calendar, M guide
│   ├── KPIFramework.xlsx               # Phase 3: 6-dept scorecard, 24 KPIs, live formulas, What-If
│   └── BusinessAnalysis.xlsx           # Phase 4: Pareto/ABC, variance, root cause, correlation, 10 Q&A
├── PowerBI/
│   ├── Interactive_Executive_Dashboard.html  # 7-page offline interactive BI dashboard (Phase 5 & 6)
│   ├── EnterpriseOperationsDashboard_Theme.json
│   ├── DAX_Measures_Library.dax        # 55+ production DAX measures
│   ├── Field_Parameters_And_WhatIf.dax # Dynamic KPI selector & What-If parameters
│   ├── PowerQuery_M_ETL_Scripts.pq     # Power Query M ETL scripts
│   ├── StarSchema_Model_Blueprint.md   # Data model & relationship specification
│   └── Build_PBIX_Instructions.md      # Assembly guide (PBIDesktop not installed in env)
├── Documentation/
│   ├── README.md
│   ├── Business_Process_Analysis.pdf   # Phase 1 deliverable
│   ├── BRD.pdf                         # Phase 9 Business Requirement Document
│   ├── KPI_Dictionary.xlsx             # Phase 9 KPI governance catalog
│   ├── Data_Dictionary.xlsx            # Phase 9 column-level schema catalog
│   ├── Strategic_Insights_Report.pdf   # Phase 7 executive insights
│   ├── Recommendation_Report.pdf       # Phase 8 & 9 recommendations + 90-day roadmap
│   ├── ExecutiveSummary.pdf            # Phase 9 2-page C-suite brief
│   ├── Dashboard_User_Guide.pdf        # Phase 9 dashboard user guide
│   └── Technical_Documentation.pdf     # Phase 9 architecture, ETL, DAX & QA docs
├── Presentation/
│   └── Executive_Board_Presentation.pptx  # 14-slide boardroom deck
├── DashboardScreenshots/               # 10 high-resolution PNG dashboards & Phase 4 charts
└── scripts/                            # Reproducible Python ETL, Excel, PNG, HTML, PDF & PPTX pipeline
```

---

## How to Explore
1. **Quickest Executive View:** Open `PowerBI/Interactive_Executive_Dashboard.html` in any web browser.
2. **Executive Deck:** Open `Presentation/Executive_Board_Presentation.pptx`.
3. **Interactive Excel Models:** Open `Excel/KPIFramework.xlsx` (includes dropdown KPI selector & yellow What-If inputs) and `Excel/BusinessAnalysis.xlsx`.
4. **Full Documentation:** Start with `Documentation/ExecutiveSummary.pdf` and `Documentation/Recommendation_Report.pdf`.

---
*Note on `.pbix`: Microsoft Power BI Desktop is not installed in the build environment. All production Power BI assets (theme JSON, M scripts, DAX library, field parameters, star schema blueprint, and clean CSVs) are provided in `PowerBI/` and `Dataset/` for direct assembly inside Power BI Desktop.*
