# JioSaavn Tier 3 Retention & Revenue Analysis

## Overview

This project analyzes user retention and revenue across device tiers for a music streaming platform similar to JioSaavn, with a focus on Tier 3 (budget devices). It shows how device performance impacts retention and quantifies the revenue at risk, using:

- **SQL** for data-extraction logic  
- **Python (Google Colab)** for analysis and modeling  
- **Excel** for business-friendly dashboards  

All datasets are synthetic but designed to be realistic.

---

## Key Results

From the analysis outputs (`Data/jiosaavn_insights.csv` and `Data/jiosaavn_executive_summary.csv`):

- Tier 1 D30 retention: **65.1%**  
- Tier 3 D30 retention: **23.4%**  
- Retention gap: **41.6 percentage points** → Tier 3 is **64% worse** than Tier 1 [file:152][file:151]  
- RAM vs D30 retention correlation: **0.983** (near-perfect positive correlation) [file:152][file:151]  
- Estimated annual revenue lost from Tier 3 churn: **₹2,189 crore**  
- Estimated recovery if Tier 3 D30 improves by +8pp: **₹24 crore** [file:152][file:151]  

These metrics illustrate that low-end devices (Tier 3) are a major driver of avoidable churn and revenue loss.

---

## Repository Structure
Data_Analysis/
├── Data/ 
│   ├── retention_data.csv 
│   ├── performance_data.csv
│   ├── revenue_data.csv
│   ├── jiosaavn_insights.csv
│   └── jiosaavn_executive_summary.csv
│ ├── Python/
│   └── analysis.ipynb
│ ├── SQL/
│   ├── 01_retention_by_device.sql
│   ├── 02_performance_correlation.sql
│   └── 03_revenue_impact.sql
│ ├── Excel/
│   └── jiosaavn_business_case.xlsx
│ └── README.md

---

## Analysis Workflow

### 1. SQL (data logic)

The three SQL scripts describe how data would be pulled from a production warehouse:

1. **01_retention_by_device.sql** – groups users into device tiers and computes D7/D30 retention, skip rate, and session length (feeds `retention_data.csv`).  
2. **02_performance_correlation.sql** – aggregates device specs (RAM, age) and performance (load time, skips) vs D30 retention (feeds `performance_data.csv`).  
3. **03_revenue_impact.sql** – computes users, churned users, ARPU, total and lost revenue by tier (feeds `revenue_data.csv`).  

The CSVs in `Data/` are synthetic outputs consistent with these queries.

### 2. Python (analysis)

`Python/analysis.ipynb`:

- Loads all CSVs from `Data/`.  
- Computes Tier 1 vs Tier 3 retention gap and percentage difference. [file:152]  
- Calculates correlation and simple regression between RAM, device age, and D30 retention. [file:152]  
- Estimates annual revenue loss from Tier 3 churn and potential uplift from improving D30 retention by +8pp. [file:152][file:151]  
- Exports:
  - `jiosaavn_insights.csv` – detailed metrics table.  
  - `jiosaavn_executive_summary.csv` – compact, presentation-ready summary. [file:152][file:151]

### 3. Excel (dashboard)

`Excel/jiosaavn_business_case.xlsx` contains:

- **Retention sheet** – charts for D30 retention by device tier.  
- **Performance sheet** – RAM vs retention and load time vs retention visualizations.  
- **Financials sheet** – lost annual revenue by tier.  
- **Executive Summary sheet** – table built from `jiosaavn_executive_summary.csv` plus narrative. [file:151]

---

## How to Run

1. Clone the repo:
2. git clone https://github.com/atharva-0932/Data_Analysis.git
3. cd Data_Analysis
4. 
2. Open `Python/analysis.ipynb` in Google Colab or Jupyter and run all cells.  
3. Open `Excel/jiosaavn_business_case.xlsx` to explore the dashboard and key metrics.

---

## Purpose

This project is intended as a Business Insights / Data Analyst style case study:

- Demonstrates SQL for analytics on user/device/revenue tables.  
- Demonstrates Python for statistical analysis and metric computation.  
- Demonstrates Excel dashboarding and business storytelling around retention and revenue.


