-- =====================================================
-- PROJECT: Urban Mobility & Transportation Demand Intelligence
-- DATABASE: urban_mobility_db
-- TABLE: yellow_taxi_trips
-- PURPOSE: Data Quality Checks
-- =====================================================

--
-- CHECK 1: Total number of records
-- Purpose: Verify that all expected records were imported.
-- CHECK 1: Total number of records

SELECT
    COUNT(*) AS TOTAL_RECORDS
FROM
    YELLOW_TAXI_TRIPS;


-- CHECK 2: Missing values in important columns
-- Purpose: Identify NULL values in critical trip columns.

SELECT
    COUNT(*) FILTER (WHERE trip_distance IS NULL) AS missing_distance,
    COUNT(*) FILTER (WHERE fare_amount IS NULL) AS missing_fare,
    COUNT(*) FILTER (WHERE tpep_pickup_datetime IS NULL) AS missing_pickup_time,
    COUNT(*) FILTER (WHERE tpep_dropoff_datetime IS NULL) AS missing_dropoff_time
FROM yellow_taxi_trips;

-- CHECK 3: Identify extreme trip distances
-- Purpose: Find unusually high trip distances.

SELECT
    COUNT(*) AS extreme_distance_trips,
    MAX(trip_distance) AS maximum_distance
FROM yellow_taxi_trips
WHERE trip_distance > 100;


-- CHECK 4: Identify zero-distance trips
-- Purpose: Understand how many trips have zero recorded distance.

SELECT
    COUNT(*) AS zero_distance_trips
FROM yellow_taxi_trips
WHERE trip_distance = 0;


-- CHECK 5: Identify negative fare amounts
-- Purpose: Find trips with negative base fares.

SELECT
    COUNT(*) AS negative_fare_trips,
    SUM(fare_amount) AS total_negative_fare
FROM yellow_taxi_trips
WHERE fare_amount < 0;


-- CHECK 6: Identify invalid trip durations
-- Purpose: Find trips with zero or negative duration.

SELECT
    COUNT(*) AS invalid_duration_trips
FROM yellow_taxi_trips
WHERE trip_duration_min <= 0;


-- CHECK 7: Identify unusually long trip durations
-- Purpose: Find trips lasting more than 3 hours.

SELECT
    COUNT(*) AS long_duration_trips,
    MAX(trip_duration_min) AS maximum_duration_min
FROM yellow_taxi_trips
WHERE trip_duration_min > 180;