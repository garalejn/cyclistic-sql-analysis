-- QUERY 1:PREVIEW FIRST ROW
SELECT *
FROM cyclistic.JanData2025
LIMIT 10;

-- QUERY 2 AND 3
-- January
SELECT COUNT (*) AS total_rows
FROM cyclistic.JanData2025;
# Expected: 138689

-- February
SELECT COUNT (*) AS total_rows
FROM cyclistic.FebData2025;
# Expected: 151880

-- March
SELECT COUNT (*) AS total_rows
FROM cyclistic.MarData2025;
# Expected: 298155

-- QUERY 4: COMBINING DATASETS
SELECT * FROM cyclistic.JanData2025
UNION ALL
SELECT * FROM cyclistic.FebData2025
UNION ALL
SELECT * FROM cyclistic.MarData2025;

-- QUERY 5
SELECT COUNT(*) AS total_rows
FROM cyclistic.q1_2025;
# Expected: 588724

-- QUERY 6: PREVIEW COMBINED DATA
SELECT *
FROM cyclistic.q1_2025
LIMIT 10;

-- QUERY 7: ESTABLISH BASELINE W/ COUNT
SELECT COUNT(*) AS total_count
FROM cyclistic.q1_2025;

-- QUERY 8a: COUNT MEMBER RIDES
SELECT COUNT(*) AS member_rides
FROM cyclistic.q1_2025
WHERE member_casual = 'member';
# Expected: 450948

-- QUERY 8b: COUNT CASUAL RIDES
SELECT COUNT(*) AS casual_rides
FROM cyclistic.q1_2025
WHERE member_casual = 'casual';
# Expected: 137776

-- QUERY 9a: CHECK FOR MISSING USER TYPE
SELECT COUNT(*) AS missing_member_casual
FROM cyclistic.q1_2025
WHERE member_casual IS NULL;
# Expected: 0

-- QUERY 9b: CHECK FOR MISSING START TIMES
SELECT COUNT(*) AS missing_started_at
FROM cyclistic.q1_2025
WHERE started_at IS NULL;
# Expected: 0

-- QUERY 9c: CHECK FOR MISSING END TIMES
SELECT COUNT(*) AS missing_ended_at
FROM cyclistic.q1_2025
WHERE ended_at IS NULL;
# Expected: 0

-- QUERY 9d: CHECK FOR MISSING START STATION
SELECT COUNT(*) AS missing_start_station
FROM cyclistic.q1_2025
WHERE start_station_name IS NULL;
# Expected: 0

-- QUERY 9e: CHECK FOR MISSING END STATION
SELECT COUNT(*) AS missing_end_station
FROM cyclistic.q1_2025
WHERE end_station_name IS NULL;
# Expected: 109306

--QUERY 10: PREVIEW RIDES W/ COMPLETE STATION DATA
SELECT COUNT(*) AS rides_with_station
FROM cyclistic.q1_2025
WHERE start_station_name IS NOT NULL
AND end_station_name IS NOT NULL;
# Expected: 420649

-- QUERY 11: IDENTIFY RIDES <1 MIN (F STARTS)
SELECT *
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE) < 1
LIMIT 100;

-- QUERY 12: IDENTIFY RIDES > 24 HRS (FAULTY RETURNS)
SELECT *
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE) > 1440
LIMIT 100;

--QUERY 13: TEST COMBINED FILTERING W/ AND
SELECT COUNT(*) AS valid_ride_count
FROM cyclistic.q1_2025
WHERE timestamp_diff(ended_at, started_at, MINUTE) >= 1
AND TIMESTAMP_DIFF(ended_at, started_at, MINUTE) <= 1440;
# Expected: 576200

-- QUERY 14: ALT FILTERING W/ BETWEEM
SELECT COUNT(*) AS valid_ride_count_alt
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE) BETWEEN 1 AND 1440;
# Expected: 576200

-- QUERY 15: FINAL COMBINED PREVIEW
SELECT COUNT(*) AS valid_ride_count
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE) BETWEEN 1 AND 1440
AND start_station_name IS NOT NULL
AND end_station_name IS NOT NULL;
# Expected: 417656

-- QUERY 16: DATA CLEANING
CREATE OR REPLACE TABLE cyclistic.q1_2025_cleaned AS
SELECT *
FROM cyclistic.q1_2025
WHERE TIMESTAMP_DIFF(ended_at, started_at, MINUTE) BETWEEN 1 AND 1440
AND start_station_name IS NOT NULL
AND end_station_name IS NOT NULL;

-- QUERY 17: VERIFY CLEANED TABLE
SELECT COUNT(*) AS total_rows
FROM cyclistic.q1_2025_cleaned;
# Expected: 417656

-- QUERY 18
SELECT
  ride_id,
  started_at,
  ended_at,
  start_station_name,
  end_station_name,
  member_casual
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 19: CALCULATE RIDE DURATION
SELECT
  ride_id,
  started_at,
  ended_at,
  TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS ride_length_minutes
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 20: EXTRACT DAY OF WEEK
SELECT
  ride_id,
  started_at,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_number
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 21: EXTRACT HOUR OF DAY
SELECT
  ride_id,
  started_at,
  EXTRACT(HOUR FROM started_at) AS hours_number
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 22: CATEGORIZE TRIP TYPE W/ CASE
SELECT
  ride_id,
  start_station_name,
  end_station_name,
  CASE
    WHEN start_station_name = end_station_name THEN 'Round Trip'
    ELSE 'One Way'
  END AS trip_type
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 23: PREVIEW COMBINED FEATURES
SELECT
  ride_id,
  member_casual,
  TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS ride_length_minutes,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_number,
  EXTRACT(HOUR FROM started_at) AS hour_number,
  CASE
    WHEN start_station_name = end_station_name THEN 'Round Trip'
    ELSE 'One Way'
  END AS trip_type
FROM cyclistic.q1_2025_cleaned
LIMIT 10;

-- QUERY 24: CREATE PROCESSED DATASET
CREATE OR REPLACE TABLE cyclistic.q1_2025_processed AS
SELECT *,
TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS ride_length_minutes,
  EXTRACT(DAYOFWEEK FROM started_at) AS day_number,
  EXTRACT(HOUR FROM started_at) AS hour_number,
  CASE
    WHEN start_station_name = end_station_name THEN 'Round Trip'
    ELSE 'One Way'
  END AS trip_type
FROM cyclistic.q1_2025_cleaned;

-- QUERY 25: VERIFY ROW COUNT
SELECT COUNT(*) AS total_rows
FROM cyclistic.q1_2025_processed;
# Expected: 417656

-- QUERY 26: PREVIEW PROCESSED FEATURES
SELECT
  ride_id,
  member_casual,
  ride_length_minutes,
  day_number,
  hour_number,
  trip_type
FROM cyclistic.q1_2025_processed
LIMIT 10;

-- QUERY 27: COMPARE TOTAL RIDES BY USER TYPE
SELECT
  member_casual,
  COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual;
# Expected: casual 97504, member 97504


-- QUERY 28: COMPARE RIDES BY DAY OF WEEK AND USER TYPE
SELECT
  member_casual,
  day_number,
  COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, day_number
ORDER BY member_casual, day_number;

-- QUERY 29: COMPARE RIDES BY HOUR OF DAY AND USER TYPE
SELECT
  member_casual,
  hour_number,
  COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, hour_number
ORDER BY member_casual, hour_number;

-- QUERY 30: CUSTOMER BEHAVIOR ANALYSIS
SELECT
  member_casual,
  ROUND(AVG(ride_length_minutes), 2) AS avg_ride_length
FROM cyclistic.q1_2025_processed
GROUP BY member_casual;

-- QUERY 31: COUNT RIDES > 30 MIN BY USER TYPE
SELECT
  member_casual,
  COUNT(*) AS long_rides
FROM cyclistic.q1_2025_processed
WHERE ride_length_minutes >= 30
GROUP BY member_casual;
# Expected: casual 12013, member 13217

-- QUERY 32: COMPARE RIDES BY TRIP & USER TYPE
SELECT
  member_casual,
  trip_type,
  COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, trip_type
ORDER BY member_casual, trip_type;

-- QUERY 33: COMPARE RIDES BY BIKE & USER TYPE
SELECT
  member_casual,
  rideable_type,
  COUNT(*) AS total_rides
FROM cyclistic.q1_2025_processed
GROUP BY member_casual, rideable_type
ORDER BY member_casual, rideable_type;

-- QUERY 34: RANK TOP 10 START STATIONS FOR CASUALS
SELECT start_station_name
FROM cyclistic.q1_2025_processed
WHERE member_casual = 'casual'
GROUP BY start_station_name
ORDER BY COUNT(*) DESC
LIMIT 10;

--QUERY 35: RANK TOP 10 END STATIONS FOR CASUAL
SELECT end_station_name
FROM cyclistic.q1_2025_processed
WHERE member_casual = 'casual'
GROUP BY end_station_name
ORDER BY COUNT(*) DESC
LIMIT 10;
