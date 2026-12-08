# Cyclistic | Bike-Share Data Analysis

`BigQuery SQL` `Tableau` `Feature Engineering` `Data Aggregation` `Customer Segmentation`

## Project Overview

Cyclistic is a fictional bike-share company serving two customer segments: casual riders who purchase short-term passes and annual members who pay for a yearly subscription.

This project analyzes 588,724 bike-share trip records from Q1 2025 using BigQuery SQL and Tableau to identify differences in riding behavior between these customer segments.

## Business Objective

Identify how casual riders and annual members differ in their riding habits and leverage these insights to develop targeted marketing strategies that encourage casual riders to become annual members.

## Dataset

| BigQuery Table | Records |
|---|---:|
| `JanData2025` | 138,689 |
| `FebData2025` | 151,880 |
| `MarData2025` | 298,155 |
| `Total_Raw_Records` | **588,724** |
| `q1_2025_cleaned` | 417,656 |

## Technical Skills

- Data consolidation using `UNION ALL`
- Data validation and quality checks
- Timestamp manipulation and feature engineering
- Aggregations using `COUNT`, `AVG`, and `GROUP BY`
- Customer segmentation
- Frequency-based ranking

## Analytical Focus

- Ride frequency by membership type
- Hourly and weekly riding patterns
- Average trip duration
- Round-trip vs. one-way usage
- Bike-type preferences
- Popular bike-share stations

## Featured Visualization

### Hourly Ridership by Membership Type

![Hourly Ridership](images/hourly_ridership.png)

## Project Navigation

| Resource | Description |
|---|---|
| [SQL Walkthrough](walkthrough.md) | Selected queries and analytical techniques |
| [Key Findings](findings.md) | Visualizations, results, and business implications |
| [Complete SQL Code](sql/cyclistic_analysis.sql) | Full SQL analysis |
| [Visualizations](images/) | Collection of data visualizations |

---

*COOP Careers Data Analytics Fellowship.*
