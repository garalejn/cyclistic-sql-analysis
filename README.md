# Bike-Share Data Analysis

`BigQuery SQL` `Tableau` `Excel` `Data Cleaning` `Feature Engineering` `Data Aggregation` `Exploratory Data Analysis`

## Overview

Cyclistic (a bike-share company) aims to increase annual membership conversions by identifying behavioral differences between casual riders and annual members.

Three monthly datasets (`JanData2025`, `FebData2025`, and `MarData2025`) containing 588,724 trip records were consolidated into `q1_2025`. Data cleaning and feature engineering were performed to construct `q1_2025_cleaned` and `q1_2025_processed`, resulting in 417,656 analysis-ready records. See [SQL Walkthrough](walkthrough.md).

SQL and Tableau were used to analyze ridership patterns, trip duration, and station popularity to inform targeted membership conversion strategies.

## Methodology

Data Processing
- Consolidated three monthly datasets using `UNION ALL`
- Filtered trips to durations between 1 and 1,440 minutes
- Excluded records with missing starting or ending stations
- Retained 70.9% of the original dataset

Feature Engineering
- Calculated trip duration using `TIMESTAMP_DIFF`
- Extracted day-of-week and hourly variables using `EXTRACT`
- Classified round-trip and one-way rides using `CASE`

Exploratory Data Analysis
- Aggregated trip counts using `COUNT` and `GROUP BY`
- Calculated average ride duration using `AVG`
- Filtered records using `WHERE`
- Ranked station popularity using `ORDER BY` and `LIMIT`
- Visualized ridership patterns in Tableau

## Results

<p align="center">
  <img width="600" alt="Hourly Ridership by Membership Type" src="https://github.com/user-attachments/assets/126efff2-df0c-4186-b6f8-2e88dadcf06f" />
</p>

- Annual member ridership peaks at 8 AM and 5 PM
- Casual riders average 16.93 minutes per trip compared to 10.03 minutes for members
- Casual trips are 68.8% longer on average
- 12,013 casual trips lasted at least 30 minutes
- Streeter Dr & Grand Ave recorded the highest casual ridership with 2,162 trips
- See [Results](results.md)

## Recommendations

- Target casual riders with membership promotions during peak afternoon hours
- Evaluate membership pricing incentives for riders with longer trip durations
- Prioritize marketing campaigns at stations with high casual rider traffic
- Monitor membership conversion rates to evaluate campaign effectiveness
