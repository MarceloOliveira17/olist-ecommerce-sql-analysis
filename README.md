Brazilian E-Commerce Analytics Project (Olist)
📌 Project Overview

This project focuses on an end-to-end SQL analysis of the Olist E-commerce dataset. The goal was to build a relational database from scratch, handle data ingestion, and extract meaningful business insights regarding revenue, logistics, and product performance.
🛠️ Tech Stack

    Database: PostgreSQL (Cloud hosted via Supabase)

    Tooling: DBeaver (SQL Client)

    Version Control: Git & GitHub

📊 Database Schema

The database follows a relational structure with the following core entities:

    olist_customers: Customer location and unique identifiers.

    olist_orders: Order timestamps and status.

    olist_order_items: Price, freight, and product-to-order mapping.

    olist_products: Product categories and technical specs.

    product_category_name_translation: Mapping between Portuguese and English category names.

🔍 Key Business Insights
1. Revenue Leaders

By joining the items and translation tables, I identified that Health & Beauty is the top-performing category by revenue.

    Query Logic: Triple JOIN with aggregation on price and grouping by the English category name.

2. Logistics Performance (SLA)

I calculated the average delivery time per state to identify potential bottlenecks in the supply chain.

    Key Finding: Some states show significantly higher delivery times, suggesting a need for localized distribution centers.

3. Data Integrity & Cleaning

During the ETL process, I identified 775 orphan orders (orders without associated items). This insight is crucial for data quality reports and highlights potential system synchronization issues in the source data.
🚀 How to Run

    The schema definition can be found in /sql/schema.sql.

    Analytical queries are available in /sql/analysis_queries.sql.

    The database is hosted on Supabase, ensuring high availability and cloud accessibility.