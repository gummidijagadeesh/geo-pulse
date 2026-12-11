# Geo Pulse 

Project Overview

Geo Pulse is a geospatial data engineering project designed to analyze anonymized mobile device location data and understand store-level visitor activity.

The project focuses on transforming location data into structured datasets that can support retail analytics and location intelligence.

Business Problem

Retail businesses need to understand:

- How many unique visitors visit each store?
- How visitor activity changes hourly.
- Which mobile devices enter a store's catchment area?
- How geospatial data can support location-based business decisions.

Technology Stack

- Programming: Python, SQL
- Data Warehouse: Snowflake
- Transformation: dbt
- Big Data / Geospatial Processing: Apache Spark, Apache Sedona (development/learning)
- Development: VS Code, Jupyter Notebook

Project Structure

geo-pulse/
│
├── data_generation/
├── dbt_snowflake/
├── snowflake/
├── spark_sessions/
├── logs/
├── data_validation.ipynb
├── cleaned_data.csv
├── cleaned_store_data.csv
├── requirement.txt
└── README.md

Data Pipeline

1. Generate anonymized mobile device location data.
2. Clean and validate the input datasets.
3. Load data into Snowflake.
4. Transform raw data using dbt.
5. Develop geospatial processing using store catchment areas.
6. Analyze unique visitors per store per hour.

Geospatial Analytics

The intended geospatial workflow includes:

- Store catchment area analysis.
- 500-metre store catchment polygons.
- Spatial joins between device locations and store areas.
- Unique visitor analysis by store and hour.

Project Goals

Build an end-to-end data engineering workflow combining cloud data warehousing, data transformation and geospatial analytics.

Project Status

Under development. Features and implementation details will be updated as the project progresses.
