# SQL Walkthrough

## 01 — Data Consolidation

**Query 4 | UNION ALL**

Combined three monthly datasets into a single quarterly dataset.

```sql
SELECT * FROM cyclistic.JanData2025
UNION ALL
SELECT * FROM cyclistic.FebData2025
UNION ALL
SELECT * FROM cyclistic.MarData2025;
```

**Result:** 588,724 trip records.

## 02 — Data Cleaning

**Query 16 | Filtering and Table Creation**

Filtered trips by duration and excluded records with missing station names.

```sql
CREATE OR REPLACE TABLE cyclistic.q1_2025_cleaned AS
SELECT *
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE)
      BETWEEN 1 AND 1440
AND start_station_name IS NOT NULL
AND end_station_name IS NOT NULL;
```

**Result:** 417,656 records retained.

## 03 — Feature Engineering

**Query 24 | TIMESTAMP_DIFF, EXTRACT, CASE**

Created derived variables for ride duration, day of week, hour of day, and trip classification.

```sql
CREATE OR REPLACE TABLE cyclistic.q1_2025_processed AS
SELECT *,
    TIMESTAMP_DIFF(ended_at, started_at, MINUTE)
        AS ride_length_minutes,
    EXTRACT(DAYOFWEEK FROM started_at) AS day_number,
    EXTRACT(HOUR FROM started_at) AS hour_number,
    CASE
        WHEN start_station_name = end_station_name
            THEN 'Round Trip'
        ELSE 'One Way'
    END AS trip_type
FROM cyclistic.q1_2025_cleaned;
```

## 04 — Weekly Ridership

**Query 28 | Multi-Column Aggregation**

Aggregated ride frequency by membership type and day of the week.

```sql
SELECT
    member_casual,
    day_number,
    COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, day_number
ORDER BY member_casual, day_number;
```

<!-- Insert weekly ridership results here -->

## 05 — Hourly Ridership

**Query 29 | COUNT and GROUP BY**

Grouped trips by hour and membership type to evaluate demand patterns.

```sql
SELECT
    member_casual,
    hour_number,
    COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, hour_number
ORDER BY member_casual, hour_number;
```

<!-- Insert hourly ridership results here -->

## 06 — Average Ride Duration

**Query 30 | AVG and ROUND**

Calculated mean trip duration for each customer segment.

```sql
SELECT
    member_casual,
    ROUND(AVG(ride_length_minutes), 2)
        AS avg_ride_length
FROM cyclistic.q1_2025_processed
GROUP BY member_casual;
```

<!-- Insert average ride duration results here -->

## 07 — Long-Duration Trips

**Query 31 | Filtered Aggregation**

Counted trips lasting at least 30 minutes by membership type.

```sql
SELECT
    member_casual,
    COUNT(*) AS long_rides
FROM cyclistic.q1_2025_processed
WHERE ride_length_minutes >= 30
GROUP BY member_casual;
```

| Rider Type | Long Rides |
|---|---:|
| Casual | 12,013 |
| Member | 13,217 |

## 08 — Station Popularity

**Query 34 | Frequency-Based Ranking**

Ranked the ten most frequently used starting stations among casual riders.

```sql
SELECT start_station_name
FROM cyclistic.q1_2025_processed
WHERE member_casual = 'casual'
GROUP BY start_station_name
ORDER BY COUNT(*) DESC
LIMIT 10;
```

<!-- Insert station ranking results here -->

---

[Complete SQL Code](sql/cyclistic_analysis.sql) |
[Key Findings](findings.md) |
[README](README.md)
