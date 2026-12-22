-- =====================================================
-- PROJECT: Urban Mobility & Transportation Demand Intelligence
-- DATABASE: urban_mobility_db
-- TABLE: yellow_taxi_trips
-- PURPOSE: SQL Business Analysis
-- =====================================================


-- BUSINESS QUESTION 1:
-- Which payment methods generate the highest recorded trip charges?
-- STEP 1: Understand available payment types
-- Purpose: Identify payment type codes present in the dataset.

SELECT
    PAYMENT_TYPE,
    COUNT(*)     AS TOTAL_TRIPS
FROM
    YELLOW_TAXI_TRIPS
GROUP BY
    PAYMENT_TYPE
ORDER BY
    PAYMENT_TYPE;



-- BUSINESS QUESTION 1:
-- Which payment methods generate the highest recorded trip charges?

WITH payment_summary AS (
    SELECT
        payment_type,

        CASE payment_type
            WHEN 0 THEN 'Flex Fare'
            WHEN 1 THEN 'Credit Card'
            WHEN 2 THEN 'Cash'
            WHEN 3 THEN 'No Charge'
            WHEN 4 THEN 'Dispute'
            ELSE 'Other'
        END AS payment_method,

        COUNT(*) AS total_trips,
        SUM(total_amount)::numeric AS total_recorded_charges,
        AVG(total_amount)::numeric AS avg_charge_per_trip

    FROM yellow_taxi_trips
    GROUP BY payment_type
)

SELECT
    payment_method,
    total_trips,
    ROUND(total_recorded_charges, 2) AS total_recorded_charges,
    ROUND(avg_charge_per_trip, 2) AS avg_charge_per_trip,

    ROUND(
        (
            100.0 * total_recorded_charges /
            SUM(total_recorded_charges) OVER ()
        )::numeric,
        2
    ) AS contribution_pct

FROM payment_summary
ORDER BY total_recorded_charges DESC;




-- =====================================================
-- BUSINESS QUESTION 2:
-- Which pickup hours generate the highest average trip charges?
-- =====================================================

-- STEP 1: Analyse trips and charges by pickup hour

SELECT
    pickup_hour,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_recorded_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS avg_charge_per_trip

FROM yellow_taxi_trips
GROUP BY pickup_hour
ORDER BY pickup_hour;


SELECT
    pickup_hour,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_charges
FROM yellow_taxi_trips
GROUP BY pickup_hour
ORDER BY total_charges DESC
LIMIT 5;



SELECT
    pickup_hour,
    COUNT(*) AS total_trips,
    ROUND(AVG(total_amount)::numeric, 2) AS avg_charge
FROM yellow_taxi_trips
GROUP BY pickup_hour
ORDER BY avg_charge DESC
LIMIT 5;


-- =====================================================
-- BUSINESS QUESTION 3:
-- Which days of the week generate the highest trip volume
-- and recorded charges?
-- =====================================================


-- STEP 1: Analyse trip volume and charges by day of week

SELECT
    pickup_day,
    day_type,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_recorded_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS avg_charge_per_trip

FROM yellow_taxi_trips
GROUP BY pickup_day, day_type
ORDER BY
    CASE pickup_day
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;



    -- =====================================================
-- BUSINESS QUESTION 4:
-- Which pickup locations generate the highest trip demand?
-- =====================================================


-- STEP 1: Create NYC taxi zone lookup table

CREATE TABLE taxi_zone_lookup (
    location_id INTEGER PRIMARY KEY,
    borough VARCHAR(50),
    zone VARCHAR(100),
    service_zone VARCHAR(50)
);

-- STEP 2: Import NYC taxi zone lookup data

COPY taxi_zone_lookup (
    location_id,
    borough,
    zone,
    service_zone
)
FROM 'C:/urban-mobility-demand-analysis/data/raw/taxi_zone_lookup.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);


-- STEP 3: Verify taxi zone lookup data

SELECT *
FROM taxi_zone_lookup
LIMIT 10;





-- STEP 4: Top 10 pickup locations by trip demand

SELECT
    z.borough,
    z.zone AS pickup_location,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_recorded_charges

FROM yellow_taxi_trips t

INNER JOIN taxi_zone_lookup z
    ON t.pulocationid = z.location_id

GROUP BY
    z.borough,
    z.zone

ORDER BY total_trips DESC
LIMIT 10;




-- =====================================================
-- BUSINESS QUESTION 5:
-- Which drop-off locations receive the highest number of trips?
-- =====================================================

SELECT
    z.borough,
    z.zone AS dropoff_location,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_recorded_charges
FROM yellow_taxi_trips t
INNER JOIN taxi_zone_lookup z
    ON t.dolocationid = z.location_id
GROUP BY z.borough, z.zone
ORDER BY total_trips DESC
LIMIT 10;

-- =====================================================
-- BUSINESS QUESTION 6:
-- How does trip demand vary by month?
-- =====================================================


SELECT
    source_month,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_recorded_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS avg_charge_per_trip
FROM yellow_taxi_trips
GROUP BY source_month
ORDER BY
    CASE source_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
    END;


    -- =====================================================
-- BUSINESS QUESTION 7:
-- Which boroughs generate the highest trip demand?
-- =====================================================

SELECT
    z.borough,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_recorded_charges,
    ROUND(AVG(t.total_amount)::numeric, 2) AS avg_charge_per_trip
FROM yellow_taxi_trips t
INNER JOIN taxi_zone_lookup z
    ON t.pulocationid = z.location_id
GROUP BY z.borough
ORDER BY total_trips DESC;

-- =====================================================
-- BUSINESS QUESTION 8:
-- How do average trip distance and duration vary by pickup hour?
-- =====================================================



SELECT
    pickup_hour,
    COUNT(*) AS total_trips,
    ROUND(AVG(trip_distance)::numeric, 2) AS avg_trip_distance_miles,
    ROUND(AVG(trip_duration_min)::numeric, 2) AS avg_trip_duration_min
FROM yellow_taxi_trips
WHERE
    trip_distance > 0
    AND trip_distance <= 100
    AND trip_duration_min > 0
    AND trip_duration_min <= 180
GROUP BY pickup_hour
ORDER BY pickup_hour;


-- =====================================================
-- BUSINESS QUESTION 9:
-- Which payment methods generate the highest average tips?
-- =====================================================
SELECT
    CASE payment_type
        WHEN 0 THEN 'Flex Fare'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Cash'
        WHEN 3 THEN 'No Charge'
        WHEN 4 THEN 'Dispute'
        ELSE 'Unknown'
    END AS payment_method,
    COUNT(*) AS total_trips,
    ROUND(SUM(tip_amount)::numeric, 2) AS total_tips,
    ROUND(AVG(tip_amount)::numeric, 2) AS avg_tip_per_trip
FROM yellow_taxi_trips
GROUP BY payment_type
ORDER BY avg_tip_per_trip DESC;


-- =====================================================
-- BUSINESS QUESTION 10:
-- What are the busiest pickup and drop-off location pairs?
-- =====================================================


SELECT
    pz.borough AS pickup_borough,
    pz.zone AS pickup_location,
    dz.borough AS dropoff_borough,
    dz.zone AS dropoff_location,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_recorded_charges,
    ROUND(AVG(t.total_amount)::numeric, 2) AS avg_charge_per_trip
FROM yellow_taxi_trips t
INNER JOIN taxi_zone_lookup pz
    ON t.pulocationid = pz.location_id
INNER JOIN taxi_zone_lookup dz
    ON t.dolocationid = dz.location_id
GROUP BY
    pz.borough,
    pz.zone,
    dz.borough,
    dz.zone
ORDER BY total_trips DESC
LIMIT 10;