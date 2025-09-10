# Blinkit Sales Analysis Dashboard & SQL Validation

## Overview

This project delivers an end-to-end **sales analysis** for Blinkit grocery data using both Power BI and SQL. It enables data integrity through SQL-based metric validation, ensuring that every dashboard visualization accurately reflects the source data. All business KPIs and insights were designed to align with real-world decision-making and operational improvement.

## Project Structure

| Folder/File                    | Description                                |
|------------------------------- |--------------------------------------------|
| `BlinkIT-Grocery-Data.csv`     | Raw sales data for Blinkit, used as a single source of truth |
| `Blinkit-Analysis.pptx`        | Slide deck summarizing the business goals, requirements, and insight rationale |
| `SQLQuery1.sql`                | Full SQL workflow for data prep, cleaning, KPI calculation, and detailed analysis |
| `BlinkIT.pbix`                 | Power BI dashboard implementing all KPIs and visuals |

## Business Requirements

- **Comprehensive sales analysis** of Blinkit performance, customer satisfaction, and inventory distribution using KPIs and visual analytics.
- **Validation and cross-verification:** All Power BI KPIs are double-checked against results generated from SQL queries on the same dataset.

## Key KPIs and Insights

- **Total Sales:** Overall revenue generated from all items sold.
- **Average Sales:** Average revenue per sale across the dataset.
- **Number of Items:** Total records/items sold.
- **Average Rating:** Average customer satisfaction for products.
- **Segmented Analyses:** KPIs broken down by fat content, item type, outlet attributes, and location.
- **Outlet Performance:** Assessment by establishment year, outlet size, outlet location, and outlet type.
- **Sales Distribution:** Sales percent by outlet size and detailed outlet-type insights.

## Analytical Use Cases

- **Sales by Fat Content:** Which fat types (Low Fat, Regular) drive sales volume and customer satisfaction?
- **Sales by Item Type:** Identify top and underperforming product categories.
- **Sales by Outlet Segments:** Which stores and locations lead in revenue and best ratings?

Power BI's interactive visuals and SQL's transparency together ensure completely reproducible and auditable results.

## Workflow

### 1. Data Preparation

- Dataset: `BlinkIT-Grocery-Data.csv` (includes fields like Item Type, Outlet Year, Store Size, Fat Content, Sales, Ratings…)
- Data cleaning and categorization automated in SQL (see `SQLQuery1.sql`, e.g., normalization of fat content labels).

### 2. SQL Analysis Scripts

- Calculate total/average sales, item counts, and ratings (overall and segmented).
- Advanced breakdowns by fat content, item type, outlet attributes.
- Pivot and group-by queries to supply every Power BI metric with a precise SQL reference.

### 3. Power BI Dashboard

- Imports the same CSV, implements KPIs as cards and visuals.
- Follows the business and chart requirements outlined in the included PPT.
- Visually explores:
    - Sales and avg. sales trends
    - Item category and fat content segments
    - Store size, outlet type, location analysis
    - KPI percentage calculations for store and item types
    - *All figures can be validated with the supplied SQL queries.*

### 4. Cross-Verification

- Each dashboard metric is checked against the result of its SQL equivalent to ensure **absolute accuracy**.
- Any difference is investigated and resolved, strengthening trust in the dashboard output.

## How to Reproduce

1. **Clone the repository.**
2. **Load `BlinkIT-Grocery-Data.csv`** into your preferred SQL database.
3. **Execute `SQLQuery1.sql`** to validate dashboard values and explore varied analyses.
4. **Open the Power BI dashboard** (add the .pbix file) to interactively explore data and crosscheck values.
5. **Review `Blinkit-Analysis.pptx`** for an executive summary and insight context.





