# Cyclistic | Bike-Share Data Analysis

`BigQuery SQL` `Tableau` `Excel` `Data Cleaning` `Feature Engineering` `Data Aggregation` `Exploratory Data Analysis`

## Overview

Analysis of Q1 2025 bike-share trip data to identify behavioral differences between casual riders and annual members and inform membership conversion strategies.

## Dataset

| Table | Records |
|---|---:|
| `JanData2025` | 138,689 |
| `FebData2025` | 151,880 |
| `MarData2025` | 298,155 |
| **Total Raw Records** | **588,724** |
| `q1_2025_cleaned` | 417,656 |

## Methodology

### Data Processing

- Consolidated three monthly datasets using `UNION ALL`.
- Filtered trips to durations between 1 and 1,440 minutes.
- Excluded records with missing starting or ending stations.
- Retained 70.9% of the original dataset.

### Feature Engineering

- Calculated trip duration using `TIMESTAMP_DIFF`.
- Extracted day-of-week and hourly variables using `EXTRACT`.
- Classified round-trip and one-way rides using `CASE`.

### Exploratory Data Analysis

- Aggregated trip counts using `COUNT` and `GROUP BY`.
- Calculated average ride duration using `AVG`.
- Filtered records using `WHERE`.
- Ranked station popularity using `ORDER BY` and `LIMIT`.
- Visualized ridership patterns in Tableau.

## Results

<p align="center">
  <img width="600" alt="Hourly Ridership by Membership Type" src="https://github.com/user-attachments/assets/126efff2-df0c-4186-b6f8-2e88dadcf06f" />
</p>

- Annual member ridership peaks at 8 AM and 5 PM.
- Casual riders average 16.93 minutes per trip compared to 10.03 minutes for members.
- Casual trips are 68.8% longer on average.
- 12,013 casual trips lasted at least 30 minutes.
- Streeter Dr & Grand Ave recorded the highest casual ridership with 2,162 trips.

## Business Application

Use temporal riding patterns, trip duration, and station-level demand to inform the timing, messaging, and placement of membership promotions.

## Project Documentation

- [SQL Walkthrough](walkthrough.md)
- [Complete SQL Script](sql/cyclistic_analysis.sql)
- [Key Findings and Limitations](findings.md)

---

*COOP Careers Data Analytics Fellowship · Fall 2026*
