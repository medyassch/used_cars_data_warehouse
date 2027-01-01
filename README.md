# Used Cars Data Warehouse & Business Intelligence

An end-to-end Data Warehousing and Business Intelligence project focused on analyzing used car sales data through ETL processes, dimensional modeling, SQL, and interactive Power BI dashboards.

## 1. Project Overview

This project aims to transform raw used car sales data into a structured data warehouse to support business analysis and data-driven decision-making.

The solution combines Talend Open Studio for ETL processes, MySQL for data warehousing, and Power BI for interactive reporting and visualization.

The project explores vehicle sales performance, pricing differences, market reference values, seller activity, and geographical distribution.

## 2. Project Objectives

- Extract and process raw used car sales data.
- Design a dimensional data warehouse using a Star Schema approach.
- Build dimension and fact tables using Talend.
- Load and manage structured data in MySQL.
- Analyze selling prices in comparison with market reference values (MMR).
- Explore sales patterns across vehicle brands, locations, and sellers.
- Develop an interactive Power BI dashboard to support business analysis.

## 3. Project Architecture

The project follows an ETL and Business Intelligence workflow:

```text
CSV Dataset
     |
     v
Talend Open Studio
(Extract, Transform, Load)
     |
     v
MySQL Data Warehouse
     |
     v
Power BI
(Data Modeling & Visualization)
     |
     v
Business Analysis & Insights
```

### Technologies Used

| Technology | Purpose |
|---|---|
| Talend Open Studio 8.0.1 | ETL and data integration |
| MySQL | Data warehouse and relational database |
| SQL | Database creation and data modeling |
| Power BI | Data modeling, visualization, and reporting |
| CSV | Source dataset |

## 4. Dataset

**Dataset:** Vehicle Sales Data  
**Source:** [Kaggle – Vehicle Sales Data](https://www.kaggle.com/datasets/syedanwarafridi/vehicle-sales-data)  
**Original file:** `car_prices.csv`

The dataset contains approximately **558,837 records** and **16 columns** describing used vehicle sales.

### Main Attributes

| Attribute | Description |
|---|---|
| `year` | Vehicle model year |
| `make` | Vehicle manufacturer |
| `model` | Vehicle model |
| `trim` | Vehicle trim level |
| `body` | Vehicle body type |
| `transmission` | Transmission type |
| `state` | State associated with the sale |
| `condition` | Vehicle condition value |
| `odometer` | Vehicle mileage |
| `color` | Exterior color |
| `interior` | Interior color |
| `seller` | Seller name |
| `mmr` | Manheim Market Report value |
| `sellingprice` | Recorded selling price |
| `saledate` | Sale date and time |

### Data Quality Observations

An initial inspection of the raw CSV identified missing values in several attributes, including:

- `transmission`: 65,352 missing values.
- `body`: 13,195 missing values.
- `condition`: 11,820 missing values.
- `make`: 10,301 missing values.
- `model`: 10,399 missing values.

No exact full-row duplicates were detected in the raw dataset.

**Note:** These observations describe the original source file, not the final loaded warehouse. They do not imply that all missing values were cleaned or imputed during ETL.

The original dataset is referenced through Kaggle rather than redistributed in this repository.

## 5. ETL Process – Talend

Talend Open Studio for Data Integration 8.0.1 was used to implement the ETL workflow.

The process consists of two main stages:

### 5.1 Dimension Loading

The dimension-loading Job extracts relevant attributes from the source CSV and separates them into three dimension datasets.

| Dimension | Attributes |
|---|---|
| `dim_car` | Make, model, color, interior, transmission |
| `dim_seller` | Seller |
| `dim_location` | State |

**Main Talend Components:**

- `tFileInputDelimited`: Reads the source CSV file.
- `tMap`: Maps and separates source attributes.
- `tUniqRow`: Identifies unique dimension records.
- `tMysqlOutput`: Loads dimension data into MySQL.

### 5.2 Fact Table Loading

The fact-loading workflow uses the source data and existing dimension tables to populate the central fact table.

**Main Talend Components:**

- `tFileInputDelimited`: Reads sales records.
- `tMysqlInput`: Retrieves existing dimension records.
- `tMap`: Performs lookups and maps dimension identifiers.
- `tMysqlOutput`: Loads sales records into the fact table.

The lookup process retrieves the corresponding surrogate keys for cars, sellers, and locations.

**Implementation note:** The inspected Talend archive contains multiple saved versions of the fact-loading Job. The definitive executed version and successful runtime execution still require confirmation.

## 6. SQL Data Warehouse Design

The data warehouse is implemented in MySQL using a dimensional model based on a Star Schema.

**Database:** `cars_dtwh`

### Dimension Tables

**Dim_Car**

Stores vehicle attributes such as manufacturer, model, color, interior, and transmission.

**Dim_Seller**

Stores seller information.

**Dim_Location**

Stores geographical information associated with vehicle sales.

### Fact Table

**Fact_Car_Sales**

Contains sales-related measures and foreign keys connecting sales records to the dimension tables.

Main attributes:

- `id_sales`
- `id_Location`
- `DateSale`
- `id_seller`
- `id_car`
- `sellingprice`
- `odometer`
- `mmr`

### Data Model

```text
              Dim_Car
                 |
                 |
Dim_Seller -- Fact_Car_Sales -- Dim_Location
```

The fact table connects vehicle sales records with their corresponding car, seller, and location dimensions.

## 7. Power BI Dashboard

The Power BI report provides an interactive view of the used car sales dataset.

The analysis focuses on the following areas:

### Brand Performance
Explore vehicle sales across manufacturers, including Nissan, Ford, and Toyota.

### Pricing Analysis
Compare recorded selling prices with MMR values to examine pricing differences.

### Geographical Analysis
Explore the geographical distribution of vehicle sales across different states.

### Customer Preferences
Analyze vehicle preferences based on transmission types and exterior colors.

The dashboard is available as a Power BI `.pbix` file in the `powerbi/` directory.

To explore the report, download the file and open it using Power BI Desktop.

## 8. Repository Structure

```text
used_cars_data_warehouse/
│
├── data/
│
├── used_cars_analysis.sql
│
│
├── powerbi/
│   └── used_cars_dashboard.pbix, Dashboard_Image.jfif
│
└── README.md
```

The original CSV dataset is hosted on Kaggle due to its file size and is not included in this repository.

## 9. Project Validation & Limitations

The project documentation is based on inspection of the supplied CSV, SQL script, Power BI file metadata, and Talend Job definitions.

The following points still require additional validation:

- Confirm the final fact-loading Talend Job version.
- Verify successful end-to-end ETL execution.
- Validate the actual row counts in MySQL.
- Check referential integrity between fact and dimension tables.
- Review Power BI measures, relationships, and report pages.
- Document verified business insights based on the dashboard.

No unverified execution metrics or business results are presented.

## 10. Author

**Mohamed Yassine Chalbat**

Data Analyst | BI Developer | Applied AI

- **GitHub:** [medyassch](https://github.com/medyassch)
- **LinkedIn:** [Mohamed Yassine Chalbat](https://www.linkedin.com/in/mohamed-yassine-chalbat-001209332/)
