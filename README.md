# Cyclistic | Bike-Share Data Analysis

`BigQuery SQL` `Tableau` `Excel` `Data Cleaning` `Feature Engineering` `Exploratory Data Analysis`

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

- Data consolidation using `UNION ALL`
- Data cleaning and validation
- Feature engineering using `CASE`, `EXTRACT`, and `TIMESTAMP_DIFF`
- Data aggregation using `COUNT`, `AVG`, and `GROUP BY`
- Frequency-based ranking
- Data visualization in Tableau

## Results

<p align="center">
  <img width="600" alt="Hourly Ridership by Membership Type" src="https://github.com/user-attachments/assets/126efff2-df0c-4186-b6f8-2e88dadcf06f" />
</p>

- Annual member ridership peaks at 8 AM and 5 PM.
- Casual trips are 68.8% longer on average.
- Streeter Dr & Grand Ave recorded the highest casual ridership with 2,162 trips.

---

*COOP Careers Data Analytics Fellowship · Fall 2026*
