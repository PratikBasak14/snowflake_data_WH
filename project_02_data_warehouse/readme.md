# Pharma Logistics Data Warehouse
A complete end-to-end Data Warehouse project built on **Snowflake** using the **Medallion Architecture**.

## Project Overview
This project simulates a pharmaceutical supply chain data pipeline. It ingests raw shipment and supplier data, processes it through multiple layers of refinement, and provides a business-ready Star Schema for analytics.

### Key Features:
* **Medallion Architecture**: Organized into Bronze (Raw), Silver (Cleaned), and Gold (Business) layers.
* **SCD Type 2 Implementation**: Advanced SQL logic to track historical changes in supplier locations without losing data.
* **Automated Ingestion**: Uses Snowflake Stages and File Formats for bulk CSV loading.
* **Data Quality**: Deduplication logic and null handling using CTEs.

---

## Architecture
The pipeline follows these three stages:

1.  **Bronze (Landing)**: Raw CSV data is ingested from local files into Snowflake internal stages and loaded into "raw" tables as strings to ensure 100% ingestion success.
2.  **Silver (Refinery)**: 
    * **Shipments**: Data is cast to proper types (Date, Integer, Float) and deduplicated.
    * **Suppliers**: Implemented **Slowly Changing Dimension (SCD) Type 2** to track address changes over time using `MERGE` and `INSERT` logic.
3.  **Gold (Analytics)**: A Star Schema consisting of:
    * `fact_shipments`: Transactional data with calculated metrics (Total Cost).
    * `dim_suppliers`: A view of currently active suppliers for clean BI reporting.

---

## 🛠️ Tech Stack
* **Database**: Snowflake
* **Language**: SQL (Snowflake Dialect)
* **Tooling**: VS Code Snowflake Extension
* **Version Control**: Git & GitHub

---

##  How to Run
1.  **Setup**: Run `01_setup.sql` to create the roles, warehouses, and databases.
2.  **Ingestion**: Upload the `.csv` files in the `data/` folder to the Snowflake stage and run the `copy into` commands in the `01_bronze/` scripts.
3.  **Transformation**: Execute the scripts in `02_silver/` to clean the data and build the SCD Type 2 history.
4.  **Reporting**: Run the `03_gold/` scripts to generate the final analytical views.

---

## 📊 Business Insights
The Gold layer enables queries such as:
* "Which suppliers have the highest rate of cancelled shipments?"