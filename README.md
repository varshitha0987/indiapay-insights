# IndiaPay Insights – Digital Payments Data Analytics

## Project Overview

IndiaPay Insights is a data analytics project focused on understanding digital payment trends across India. The project uses Python for data extraction and transformation, PostgreSQL for data storage, SQL for data analysis, and Power BI for interactive dashboard development.

The objective is to analyse transaction performance, user adoption, merchant growth, and regional payment trends to generate meaningful business insights.

## Project Objective

This project demonstrates an end-to-end data analytics workflow, from raw data extraction to interactive business intelligence reporting. It provides practical experience in handling structured datasets, querying relational databases, validating data, and communicating insights through visualisation.

## Technologies Used

- **Python** – Data extraction and transformation
- **Pandas** – Data cleaning and manipulation
- **PostgreSQL** – Database management and storage
- **SQL** – Data analysis and querying
- **Power BI** – Interactive dashboards and visualisation

## Project Workflow

1. **Data Extraction:** Extracted structured data from JSON files using Python.
2. **Data Transformation:** Used Pandas to process, clean, and organise the extracted data.
3. **Database Integration:** Loaded the transformed datasets into PostgreSQL.
4. **Data Validation:** Checked records, duplicates, and consistency between aggregated and district-level datasets.
5. **SQL Analysis:** Developed SQL queries to analyse transaction trends, year-over-year growth, user adoption, and merchant performance.
6. **Dashboard Development:** Connected PostgreSQL to Power BI and created interactive dashboards.

## Dashboard Pages

### 1. Executive Overview

Provides a high-level summary of digital payment performance through key performance indicators and overall trends.
<img width="1445" height="810" alt="Executive Overview png" src="https://github.com/user-attachments/assets/d6cc2b7b-0be5-4b83-81e2-82ced70554ac" />

### 2. Transaction Insights

Explores transaction volume, transaction value, yearly growth, and state-wise transaction performance.
<img width="1446" height="810" alt="Transaction_insights png" src="https://github.com/user-attachments/assets/ba170ee9-ba9c-4f59-8dd1-767107be8b20" />

### 3. User & Merchant Insights

Analyses registered user growth, merchant registrations, and adoption trends over time.
<img width="1447" height="811" alt="User   Merchant_insights png" src="https://github.com/user-attachments/assets/20ee5a94-8b21-4f1b-9ae0-eb000f4f8a7d" />

### 4. Regional Insights

Provides state-level and district-level comparisons to understand regional differences in digital payment activity.
<img width="1442" height="812" alt="Regional_insights png" src="https://github.com/user-attachments/assets/2adb8b65-d9e0-4aa1-b6f3-a4112937c5bc" />

## Key Business Questions

- Which states contribute the highest transaction volume and transaction value?
- How has transaction activity changed year over year?
- Which states experienced the highest transaction growth?
- How has the number of registered users changed over time?
- Which states have the highest user adoption?
- How has merchant registration evolved over the years?
- Which regions show stronger digital payment adoption?

## Business Insights

The analysis of digital payment data revealed the following insights:

- **Transaction Performance:** Maharashtra recorded the highest transaction volume, with approximately 58.09 billion transactions. However, Karnataka led in total transaction value at approximately ₹69.31 trillion.

- **Transaction Growth:** Manipur recorded the highest year-over-year transaction count growth in 2025 at 72.67%, followed by Mizoram (65.88%) and Meghalaya (60.12%).

- **User Growth:** Registered users increased consistently, reaching approximately 676.84 million by Q4 2025. The highest year-over-year growth occurred in 2019 at 74.61%, while growth moderated to 13.05% in 2025.

- **Merchant Growth:** Registered merchants reached approximately 48.65 million by Q4 2025. The highest year-over-year growth occurred in 2019 at 907.75%, while growth moderated to 11.49% in 2025.

- **Regional User Adoption:** Uttar Pradesh recorded the highest number of registered users, with approximately 90.56 million in Q2 2026, followed by Maharashtra (84.08 million) and Karnataka (52.53 million).

*Note: 2026 data is available only through Q2 in this analysis. Therefore, 2026 figures represent a partial year and should not be directly compared with complete previous years.*

## Skills Demonstrated

- Python-based data extraction and transformation
- Data cleaning and preprocessing
- PostgreSQL database management
- SQL querying and analytical techniques
- Data validation and consistency checks
- Power BI dashboard development
- DAX measures and interactive reporting
- Business insights and data interpretation

## How to Run the Project

1. Clone the repository.
2. Install Python and the required libraries.
3. Configure PostgreSQL and create the required database.
4. Run the Python ETL script to extract, transform, and load the data.
5. Execute the SQL queries for analysis.
6. Open the Power BI report to explore the interactive dashboards.

## Project Structure

```text
IndiaPay-Insights/
│
├── python/
│   └── etl_pipeline.ipynb
│
├── sql/
│   └── IndiaPay_Insights.sql
│
├── powerbi/
│   └── IndiaPay_Dashboards.pbix
│
├── screenshots/
│   ├── executive overview.png
│   ├── transaction_insights.png
│   ├── user & merchant_insights.png
│   └── regional_insights.png
|
├── README.md
└── .gitignore
```

## Conclusion

This project provided valuable insights into digital payment trends, user adoption, merchant growth, and regional performance across India. The analysis highlighted consistent growth in digital payment activity, along with variations in regional performance and moderating growth rates.

Overall, IndiaPay Insights demonstrates how data analytics can transform raw data into meaningful business insights and support data-driven decision-making.&#x20;

## --

**IndiaPay Insights – Digital Payments Data Analytics**
