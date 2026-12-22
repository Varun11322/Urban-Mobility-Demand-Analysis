# Urban Mobility & Transportation Demand Intelligence
# Complete Interview Preparation Guide

## 1. PROJECT OVERVIEW

### What is this project?

Urban Mobility & Transportation Demand Intelligence is a data analytics project based on NYC Yellow Taxi trip records from January to March 2025.

The purpose of this project is to understand transportation demand, analyse trip patterns, identify high-demand locations, examine payment behaviour and discover opportunities to improve taxi operations.

I used Python for data preparation and exploratory data analysis, PostgreSQL for database management, SQL for data quality checks and business analysis, and Power BI for interactive dashboard development.

### Project Details

| Particular | Details |
|---|---|
| Project Name | Urban Mobility & Transportation Demand Intelligence |
| Domain | Transportation / Mobility Analytics |
| Dataset | NYC Yellow Taxi Trip Records |
| Period | January–March 2025 |
| Records Analysed | 60,000 |
| Database | PostgreSQL |
| Programming | Python |
| Libraries | Pandas, NumPy |
| Visualisation | Power BI |
| Query Language | SQL |

### 30-Second Project Explanation

"My project is an Urban Mobility and Transportation Demand Intelligence analysis. I worked with 60,000 NYC Yellow Taxi trip records covering January to March 2025. I used Python for data preparation, PostgreSQL for storing the data, SQL for data quality checks and business analysis, and Power BI for dashboard development. The objective was to identify transportation demand patterns, high-activity locations, payment behaviour and potential operational improvements."

### 2-Minute Project Explanation

"The project focuses on understanding how taxi demand varies across different hours, days and locations.

I started by loading the monthly Yellow Taxi Parquet files into Python. I prepared a balanced sample of 20,000 records per month, giving me 60,000 records in total.

I performed exploratory data analysis using Pandas and NumPy, checked missing values and unusual records, and created additional columns such as trip duration, pickup hour, pickup day and day type.

After preparation, I imported the data into PostgreSQL. I also created a taxi zone lookup table to translate location IDs into meaningful zone names and boroughs.

I then performed SQL data quality checks and investigated 10 business questions using aggregations and joins.

Finally, I connected PostgreSQL to Power BI and created an interactive dashboard with four KPI cards, four charts and four slicers.

The analysis highlighted Manhattan's high concentration of sampled trips, evening demand peaks, payment method differences and opportunities for better driver allocation and operational monitoring."

---

## 2. BUSINESS PROBLEM

A transportation company handles thousands of trips across different locations and time periods. Without proper analysis, it may struggle to understand:

1. Where taxi demand is highest.
2. When additional drivers are required.
3. Which pickup and drop-off locations receive the most trips.
4. How trip charges vary by time and location.
5. Whether unusual records are affecting business reports.
6. How to allocate vehicles efficiently.

### Business Objective

Use historical taxi trip data to identify demand patterns, investigate potential operational inefficiencies and provide data-driven recommendations for better driver allocation, scheduling and service planning.

---

## 3. DATASET UNDERSTANDING

### Data Source

NYC Taxi & Limousine Commission (TLC) Yellow Taxi Trip Records.

### Analysis Period

January 2025 to March 2025.

### Dataset Size

- January: 20,000 records.
- February: 20,000 records.
- March: 20,000 records.
- Total: 60,000 records.

A balanced sample of 20,000 records per month was selected for manageable analysis and monthly comparisons.

### Important Columns

| Column | Meaning |
|---|---|
| trip_id | Unique trip record identifier |
| trip_distance | Distance travelled in miles |
| fare_amount | Base trip fare |
| total_amount | Total recorded trip charges |
| tpep_pickup_datetime | Pickup timestamp |
| tpep_dropoff_datetime | Drop-off timestamp |
| passenger_count | Number of passengers |
| payment_type | Payment method code |
| pulocationid | Pickup location ID |
| dolocationid | Drop-off location ID |
| trip_duration_min | Calculated trip duration |
| pickup_hour | Hour of pickup |
| pickup_day | Day of pickup |
| day_type | Weekday or Weekend |
| source_month | Source month of the record |

### Supporting Dataset

The Taxi Zone Lookup dataset contains:

- Location ID
- Borough
- Zone
- Service zone

It was joined with the trip data to identify actual pickup and drop-off areas.

### Important Business Definitions

- **Fare Amount:** Base fare charged for the trip.
- **Total Amount:** Total recorded trip charges, including applicable additional charges and tips.
- **Trip Distance:** Distance travelled in miles.
- **Trip Duration:** Difference between pickup and drop-off timestamps.
- **Trip Demand:** Number of trip records.
- **Average Charge:** Average total_amount per trip.

Important: Total recorded charges are not the same as company revenue or profit. Operating expenses, driver payments and other financial information were not available.

---

## 4. TOOLS AND TECHNOLOGIES

| Technology | How I Used It |
|---|---|
| Python | Data preparation and exploratory analysis |
| Pandas | Loading, cleaning, filtering and analysing data |
| NumPy | Numerical operations |
| Jupyter Notebook | Executing and documenting Python analysis |
| PostgreSQL | Storing structured trip data |
| SQL | Data quality checks and business analysis |
| Power BI | Interactive reporting and visualisation |
| DAX | Calculated columns and analytical measures |
| VS Code | Development environment |

### Project Workflow

Raw Parquet Files  
↓  
Python Data Preparation and EDA  
↓  
Processed CSV Dataset  
↓  
PostgreSQL Database  
↓  
SQL Data Quality Checks  
↓  
SQL Business Analysis  
↓  
Power BI Dashboard

---

## 5. PYTHON DATA PREPARATION AND EDA

### What I Performed

1. Loaded January, February and March Parquet files.
2. Inspected dataset structures and data types.
3. Selected 20,000 records from each month.
4. Combined the monthly samples into one dataset.
5. Checked missing values and duplicate records.
6. Created additional analytical columns.
7. Created data quality flags.
8. Exported the prepared dataset to CSV.

### Derived Columns

**Trip Duration**

Calculated using:

Trip Duration = Drop-off Time − Pickup Time

Converted into minutes.

**Pickup Hour**

Extracted the hour from the pickup timestamp to analyse hourly demand.

**Pickup Day**

Extracted the weekday from the pickup timestamp.

**Day Type**

Classified each trip as Weekday or Weekend.

**Source Month**

Identified whether the trip belonged to January, February or March.

### Important EDA Findings

| Analysis | Finding |
|---|---|
| Peak pickup hour | 6 PM |
| Lowest pickup hour | 5 AM |
| Highest weekend demand day | Saturday |
| Highest weekday demand day | Thursday |
| Average valid trip distance | 3.21 miles |
| Median valid trip distance | 1.77 miles |
| Average filtered trip duration | 15.39 minutes |
| Median filtered trip duration | 12.17 minutes |

### How I Calculated Trip Duration

I subtracted the pickup timestamp from the drop-off timestamp and converted the resulting time difference into minutes.

This helped me understand how long trips generally take and compare duration patterns across different pickup hours.

---

## 6. DATA QUALITY CHECKS

Before performing business analysis, I used SQL to investigate data quality issues.

### Issues Identified

| Issue | Records |
|---|---:|
| Missing values in key checked columns | 0 |
| Duplicate records | 0 |
| Zero-distance trips | 1,553 |
| Negative fare amounts | 2,798 |
| Invalid durations (zero or negative) | 132 |
| Durations above 180 minutes | 16 |
| Distances above 100 miles | 2 |

### How I Handled These Issues

**1. Missing Values**

No missing values were found in the key checked columns.

**2. Duplicate Records**

No duplicate records were identified using the duplicate check performed.

**3. Zero-Distance Trips**

Flagged because they may represent cancelled, incomplete or incorrectly recorded trips.

**4. Negative Fare Amounts**

Flagged for investigation. These could represent refunds, adjustments or unusual transactions.

**5. Invalid Trip Durations**

Excluded from duration-based calculations because zero or negative durations cannot represent normal completed trips.

**6. Long Durations**

Flagged separately to prevent unusually long trips from distorting normal trip-duration analysis.

**7. Extreme Distances**

Excluded from valid-distance calculations when trip distance was greater than 100 miles.

### Important Interview Explanation

"I did not blindly delete unusual records. I identified them using data quality flags and applied appropriate filters depending on the analysis. For example, invalid durations were excluded from duration calculations, while negative fares were investigated separately."

### Why Data Quality Matters

Incorrect or unusual data can distort averages, totals and business reports. Data validation helps ensure that business decisions are based on reliable information.

---

## 7. SQL BUSINESS ANALYSIS: ALL 10 QUESTIONS AND FINDINGS

### Question 1: Which payment methods generate the highest recorded trip charges?

**SQL approach:** GROUP BY payment method, COUNT, SUM and AVG.

| Payment Method | Trips | Recorded Charges |
|---|---:|---:|
| Credit Card | 40,192 | $1,138,931.52 |
| Flex Fare | 11,989 | $254,930.77 |
| Cash | 6,100 | $131,444.93 |
| Dispute | 1,332 | $2,605.47 |
| No Charge | 387 | $2,546.66 |

**Finding:**

Credit Card transactions accounted for approximately 74.42% of recorded trip charges.

Flex Fare contributed approximately 16.66%, while Cash contributed approximately 8.59%.

**Business interpretation:**

Credit Card transactions dominate the sampled payment activity. The company should monitor payment method performance and investigate unusual or disputed transactions.

### Question 2: Which pickup hours generate the highest trip charges?

**SQL approach:** Extract pickup hour, GROUP BY hour, SUM(total_amount), AVG(total_amount) and COUNT.

**Highest total recorded charges:**

| Hour | Total Charges |
|---|---:|
| 6 PM | $113,220.72 |
| 5 PM | $108,090.30 |
| 4 PM | $98,909.20 |
| 7 PM | $97,011.32 |
| 9 PM | $96,091.21 |

**Highest average charge:**

| Hour | Average Charge |
|---|---:|
| 5 AM | $32.72 |
| 4 AM | $29.56 |
| 6 AM | $27.52 |
| 4 PM | $27.50 |
| 2 PM | $27.05 |

**Finding:**

6 PM generated the highest total recorded charges, while 5 AM had the highest average charge per trip.

**Business interpretation:**

Evening hours show high trip activity and total charges. Early morning trips have higher average charges, which may be related to trip distance or trip mix and would require further investigation.

### Question 3: Which days generate the highest trip volume and charges?

| Day | Trips | Total Charges |
|---|---:|---:|
| Monday | 6,830 | $184,755.08 |
| Tuesday | 7,725 | $201,717.86 |
| Wednesday | 8,872 | $228,798.73 |
| Thursday | 9,578 | $247,392.21 |
| Friday | 9,249 | $235,031.99 |
| Saturday | 9,815 | $230,010.89 |
| Sunday | 7,931 | $202,752.59 |

**Finding:**

- Saturday recorded the highest trip volume.
- Thursday recorded the highest total charges.
- Monday had the highest average charge per trip.
- Saturday had the lowest average charge per trip.

**Business interpretation:**

Trip volume and average charges do not necessarily move together. Driver allocation should consider both trip volume and expected trip patterns.

### Question 4: Which pickup locations generate the highest demand?

**SQL approach:** JOIN trip data with taxi_zone_lookup using pulocationid and location_id.

| Pickup Zone | Trips |
|---|---:|
| Midtown Center | 2,773 |
| Upper East Side South | 2,704 |
| Upper East Side North | 2,484 |
| JFK Airport | 2,317 |
| Times Sq/Theatre District | 2,033 |

**Finding:**

Manhattan locations dominate the top pickup zones, while JFK Airport in Queens also shows significant activity.

JFK Airport generated approximately $165,992.44 in recorded charges from 2,317 sampled trips.

**Business interpretation:**

High-demand pickup locations can be considered for better driver positioning and vehicle availability.

### Question 5: Which drop-off locations receive the highest number of trips?

**SQL approach:** JOIN trip data with taxi_zone_lookup using dolocationid and location_id.

| Drop-off Zone | Trips |
|---|---:|
| Upper East Side North | 2,608 |
| Upper East Side South | 2,418 |
| Midtown Center | 2,157 |
| Times Sq/Theatre District | 1,782 |
| Midtown East | 1,627 |

**Finding:**

The top 10 drop-off locations were all in Manhattan.

**Business interpretation:**

These areas may be important destinations for taxi operations. Analysing drop-off patterns can help identify where drivers could find their next potential passengers.

### Question 6: How does demand vary by month?

| Month | Trips | Total Charges | Average Charge |
|---|---:|---:|---:|
| January | 20,000 | $508,499.23 | $25.42 |
| February | 20,000 | $501,102.79 | $25.06 |
| March | 20,000 | $520,857.33 | $26.04 |

**Finding:**

March had the highest recorded charges and average charge, while February had the lowest.

All months contain exactly 20,000 sampled records.

**Business interpretation:**

Average charge patterns can be compared, but trip counts cannot be used to conclude that actual citywide demand increased or decreased between these months because the sample sizes were balanced.

### Question 7: Which borough generates the highest trip demand?

| Borough | Trips | Recorded Charges |
|---|---:|---:|
| Manhattan | 52,695 | $1,159,554.25 |
| Queens | 5,149 | $309,021.12 |
| Brooklyn | 1,619 | $43,521.60 |
| Bronx | 371 | $11,177.75 |
| Unknown | 127 | $3,590.90 |
| N/A | 26 | $2,756.22 |
| EWR | 8 | $591.68 |
| Staten Island | 5 | $245.83 |

**Finding:**

Manhattan accounted for approximately 87.8% of sampled trips.

Queens had 5,149 trips and approximately $309,021 in recorded charges.

**Business interpretation:**

Demand in the sample is heavily concentrated in Manhattan. Queens also has a comparatively high average charge per trip, partly influenced by airport-related trips.

Unknown and N/A location categories should be investigated before making operational decisions.

### Question 8: How do trip distance and duration vary by pickup hour?

**SQL approach:** GROUP BY pickup hour and calculate average trip distance and average trip duration after excluding invalid distances and durations.

**Filters used:**
- trip_distance greater than 0 and less than or equal to 100.
- trip_duration_min greater than 0 and less than or equal to 180.

**Finding:**

- 5 AM had the highest average trip distance: 5.55 miles.
- 8 AM had the highest average duration: approximately 15.99 minutes.
- 6 PM had the highest filtered trip volume: 4,182.
- 6 PM had the shortest average distance: approximately 2.83 miles.
- 3 AM had the shortest average duration: approximately 11.93 minutes.

**Business interpretation:**

Different hours show different trip characteristics. Early morning trips tend to cover longer distances, while evening peak demand includes a high volume of shorter trips.

### Question 9: Which payment methods generate the highest average tips?

| Payment Method | Trips | Total Tips | Average Tip |
|---|---:|---:|---:|
| Credit Card | 40,192 | $165,787.75 | $4.12 |
| Flex Fare | 11,989 | $4,370.02 | $0.36 |
| No Charge | 387 | -$0.90 | Approximately $0.00 |
| Dispute | 1,332 | $2.67 | Approximately $0.00 |
| Cash | 6,100 | $9.51 | Approximately $0.00 |

**Finding:**

Credit Card transactions had the highest average recorded tip of approximately $4.12.

The averages include trips with zero tips.

**Business interpretation:**

Payment method is associated with different recorded tipping patterns. However, the analysis does not establish why customers tip differently.

### Question 10: What are the busiest pickup and drop-off routes?

**SQL approach:** Join the pickup and drop-off zone lookup tables separately, group by pickup and drop-off zone, and count trips.

| Pickup Zone | Drop-off Zone | Trips |
|---|---|---:|
| Upper East Side South | Upper East Side North | 413 |
| Upper East Side North | Upper East Side South | 332 |
| Upper East Side North | Upper East Side North | 278 |
| Upper East Side South | Upper East Side South | 273 |
| Midtown Center | Upper East Side North | 174 |

**Finding:**

The highest-frequency routes are concentrated in Manhattan, particularly around the Upper East Side.

**Business interpretation:**

Frequently travelled routes can help the company understand recurring travel patterns and identify areas where driver positioning may be useful.

---

## 8. BUSINESS PROBLEMS AND RECOMMENDATIONS

Important: The dataset identifies patterns and potential operational risks. It does not directly prove that a real taxi company is experiencing these problems.

### Problem 1: Uneven Driver Distribution

**Evidence:** Approximately 87.8% of sampled trips originated in Manhattan.

**Potential issue:** Driver availability may not match demand across locations.

**Recommendation:**
- Use pickup demand by zone to guide driver positioning.
- Monitor demand in high-activity locations.
- Investigate whether less-active areas are underserved.
- Use real-time demand data before repositioning drivers.

### Problem 2: Peak-Hour Demand Management

**Evidence:** 6 PM generated the highest total recorded charges, and evening hours showed high trip volume.

**Potential issue:** Insufficient vehicle availability during busy periods may lead to longer passenger waiting times.

**Recommendation:**
- Analyse hourly trip demand.
- Plan driver shifts around high-demand periods.
- Monitor waiting time and vehicle availability.
- Compare weekday and weekend demand before scheduling.

### Problem 3: Airport Trip Planning

**Evidence:** JFK Airport had 2,317 sampled pickup trips and approximately $165,992 in recorded charges.

**Potential issue:** Airport-related demand may require dedicated vehicle allocation and queue management.

**Recommendation:**
- Analyse airport demand separately.
- Monitor airport pickup and drop-off patterns.
- Plan vehicle availability according to airport demand.
- Evaluate trip costs and driver utilisation before increasing airport operations.

### Problem 4: Unusual Financial Records

**Evidence:** 2,798 negative fare records and unusual payment-related records were identified.

**Potential issue:** Incorrectly interpreted transactions could distort financial reporting.

**Recommendation:**
- Investigate negative fare transactions.
- Separate refunds and adjustments from normal completed trips.
- Monitor disputed transactions.
- Create regular financial data validation reports.

### Problem 5: Inaccurate Trip Records

**Evidence:** 1,553 zero-distance trips and 132 invalid-duration records.

**Potential issue:** Poor-quality records can affect operational reporting and performance metrics.

**Recommendation:**
- Create automated data quality checks.
- Monitor invalid trip distances and durations.
- Investigate recurring errors by vendor or source.
- Maintain a data quality monitoring dashboard.

### Problem 6: Payment Method Differences

**Evidence:** Credit Card transactions contributed approximately 74.42% of recorded charges and had an average tip of $4.12.

**Potential issue:** Payment methods have different recorded charge and tip patterns.

**Recommendation:**
- Monitor payment method trends.
- Investigate disputes and unusual transactions.
- Analyse customer payment preferences.
- Avoid assuming that payment method alone causes higher tips.

### Business Recommendation Summary

The company could use these findings to improve:

1. Driver allocation.
2. Peak-hour scheduling.
3. Airport operations.
4. Financial monitoring.
5. Data quality management.
6. Payment transaction monitoring.

---

## 9. POWER BI DASHBOARD

### Dashboard Objective

The objective of the dashboard is to present important transportation KPIs and demand patterns in a single interactive report.

### Four KPI Cards

| KPI | Meaning |
|---|---|
| Total Trips | Count of trip records |
| Total Recorded Charges | Sum of total_amount |
| Average Charge | Average total_amount |
| Average Trip Distance | Average valid trip distance |

### Four Visualisations

**1. Hourly Trip Demand**

A column chart showing how trip volume changes across pickup hours.

Business use: Identify busy and less-busy hours for driver scheduling.

**2. Borough-wise Trip Demand**

A horizontal bar chart showing trip volume across boroughs.

Business use: Compare demand distribution geographically.

**3. Monthly Trip Trend**

A line chart comparing sampled trip counts across January, February and March.

Business use: View the monthly sample distribution. Because each month has 20,000 sampled trips, this is not a representation of actual citywide monthly demand.

**4. Payment Method Distribution**

A donut chart showing the distribution of trips across payment methods.

Business use: Understand payment behaviour and transaction mix.

### Four Interactive Slicers

- Month
- Day Type
- Borough
- Payment Method

These filters allow users to explore selected parts of the dataset without creating separate reports.

### Important DAX Calculations

**Payment Method Calculated Column**

```dax
Payment Method =
SWITCH(
    'public yellow_taxi_trips'[payment_type],
    0, "Flex Fare",
    1, "Credit Card",
    2, "Cash",
    3, "No Charge",
    4, "Dispute",
    "Other"
)
```

Purpose: Convert numeric payment codes into readable payment method names.

**Month Number Calculated Column**

```dax
Month Number =
SWITCH(
    'public yellow_taxi_trips'[source_month],
    "January", 1,
    "February", 2,
    "March", 3
)
```

Purpose: Sort month names in calendar order instead of alphabetical order.

**Average Valid Distance Measure**

```dax
Average Valid Distance =
AVERAGEX(
    FILTER(
        'public yellow_taxi_trips',
        'public yellow_taxi_trips'[trip_distance] > 0 &&
        'public yellow_taxi_trips'[trip_distance] <= 100
    ),
    'public yellow_taxi_trips'[trip_distance]
)
```

Purpose: Calculate average distance after excluding zero and extreme distances.

### Data Model Relationships

Two zone lookup relationships were created:

1. Pickup relationship: taxi_zone_lookup[location_id] to yellow_taxi_trips[pulocationid].
2. Drop-off relationship: Dropoff_Zone[location_id] to yellow_taxi_trips[dolocationid].

The separate Dropoff_Zone table allows pickup and drop-off zones to be analysed independently.

---

## 10. IMPORTANT SQL CONCEPTS USED

### SELECT

Used to retrieve specific columns.

```sql
SELECT trip_distance, fare_amount
FROM yellow_taxi_trips;
```

### WHERE

Used to filter records before aggregation.

```sql
SELECT *
FROM yellow_taxi_trips
WHERE trip_distance > 0;
```

### GROUP BY

Used to group records for summary calculations.

```sql
SELECT payment_type, COUNT(*)
FROM yellow_taxi_trips
GROUP BY payment_type;
```

### ORDER BY

Used to sort query results.

```sql
SELECT pickup_hour, COUNT(*)
FROM yellow_taxi_trips
GROUP BY pickup_hour
ORDER BY COUNT(*) DESC;
```

### COUNT

Counts the number of records.

### SUM

Calculates the total of a numeric column.

### AVG

Calculates the average of a numeric column.

### JOIN

Combines related records from multiple tables.

Example: Joining trip records with the taxi zone lookup table to retrieve borough and zone names.

### CASE WHEN

Used to create conditional classifications.

### HAVING

Filters grouped results after aggregation.

### Common Interview Question: WHERE vs HAVING

- WHERE filters individual rows before grouping.
- HAVING filters grouped results after GROUP BY.

### Common Interview Question: INNER JOIN vs LEFT JOIN

- INNER JOIN returns matching records from both tables.
- LEFT JOIN returns all records from the left table and matching records from the right table.

### Common Interview Question: Why use GROUP BY?

GROUP BY helps summarise data by categories such as payment method, borough, pickup hour and month.

## 10. SQL QUERIES USED IN THE PROJECT

This section contains the 10 SQL business analysis queries performed using PostgreSQL.

### Query 1: Which payment methods generate the highest recorded trip charges?

**SQL Concepts:** CASE WHEN, GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    CASE payment_type
        WHEN 0 THEN 'Flex Fare'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Cash'
        WHEN 3 THEN 'No Charge'
        WHEN 4 THEN 'Dispute'
        ELSE 'Other'
    END AS payment_method,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS average_charge
FROM yellow_taxi_trips
GROUP BY payment_type
ORDER BY total_charges DESC;
```

**Explanation:**
- CASE WHEN converts numeric payment codes into readable names.
- COUNT calculates the number of trips.
- SUM calculates total recorded charges.
- AVG calculates average charge per trip.
- GROUP BY groups trips by payment method.
- ORDER BY ranks methods by total charges.

### Query 2: Which pickup hours generate the highest trip charges?

**SQL Concepts:** EXTRACT, GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    EXTRACT(HOUR FROM tpep_pickup_datetime) AS pickup_hour,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS average_charge
FROM yellow_taxi_trips
GROUP BY EXTRACT(HOUR FROM tpep_pickup_datetime)
ORDER BY total_charges DESC;
```

**Explanation:**
- EXTRACT retrieves the hour from the pickup timestamp.
- GROUP BY groups trips by hour.
- SUM calculates total charges per hour.
- AVG calculates average charge per trip.
- ORDER BY identifies the hours with the highest total charges.

**Important:** Highest total charges and highest average charge are two different measures.

### Query 3: Which days of the week generate the highest trip volume and recorded charges?

**SQL Concepts:** GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    pickup_day,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS average_charge
FROM yellow_taxi_trips
GROUP BY pickup_day
ORDER BY total_trips DESC;
```

**Explanation:**
- Groups trips by weekday.
- Counts trips for each day.
- Calculates total and average recorded charges.
- Sorts days by trip volume.

### Query 4: Which pickup locations generate the highest trip demand?

**SQL Concepts:** INNER JOIN, GROUP BY, COUNT, SUM, ORDER BY, LIMIT.

```sql
SELECT
    z.borough,
    z.zone AS pickup_zone,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_charges
FROM yellow_taxi_trips t
JOIN taxi_zone_lookup z
    ON t.pulocationid = z.location_id
GROUP BY z.borough, z.zone
ORDER BY total_trips DESC
LIMIT 10;
```

**Explanation:**
- JOIN connects trip records with the taxi zone lookup table.
- pulocationid matches location_id.
- This converts pickup location IDs into readable borough and zone names.
- GROUP BY summarises trips by pickup location.
- LIMIT returns the top 10 locations.

### Query 5: Which drop-off locations receive the highest number of trips?

**SQL Concepts:** INNER JOIN, GROUP BY, COUNT, SUM, ORDER BY, LIMIT.

```sql
SELECT
    z.borough,
    z.zone AS dropoff_zone,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_charges
FROM yellow_taxi_trips t
JOIN taxi_zone_lookup z
    ON t.dolocationid = z.location_id
GROUP BY z.borough, z.zone
ORDER BY total_trips DESC
LIMIT 10;
```

**Explanation:**
- JOIN connects drop-off location IDs with the zone lookup table.
- dolocationid matches location_id.
- GROUP BY summarises trips by drop-off zone.
- ORDER BY ranks locations by trip count.
- LIMIT returns the top 10 drop-off locations.

### Query 6: How does trip demand vary by month?

**SQL Concepts:** GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    source_month,
    COUNT(*) AS total_trips,
    ROUND(SUM(total_amount)::numeric, 2) AS total_charges,
    ROUND(AVG(total_amount)::numeric, 2) AS average_charge
FROM yellow_taxi_trips
GROUP BY source_month
ORDER BY
    CASE source_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
    END;
```

**Explanation:**
- Groups trips by source month.
- Calculates trip count, total charges and average charge.
- CASE ensures calendar month order instead of alphabetical order.

**Important:** Each month contains 20,000 sampled records. Therefore, the trip counts cannot be interpreted as actual citywide monthly demand.

### Query 7: Which boroughs generate the highest trip demand?

**SQL Concepts:** INNER JOIN, GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    z.borough,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_charges,
    ROUND(AVG(t.total_amount)::numeric, 2) AS average_charge
FROM yellow_taxi_trips t
JOIN taxi_zone_lookup z
    ON t.pulocationid = z.location_id
GROUP BY z.borough
ORDER BY total_trips DESC;
```

**Explanation:**
- Joins trip data with the pickup zone lookup.
- Groups trips by borough.
- Calculates trip volume, total charges and average charge.
- Helps compare transportation activity across boroughs.

### Query 8: How do average trip distance and duration vary by pickup hour?

**SQL Concepts:** WHERE, GROUP BY, COUNT, AVG, ORDER BY.

```sql
SELECT
    pickup_hour,
    COUNT(*) AS valid_trips,
    ROUND(AVG(trip_distance)::numeric, 2) AS average_distance,
    ROUND(AVG(trip_duration_min)::numeric, 2) AS average_duration
FROM yellow_taxi_trips
WHERE trip_distance > 0
  AND trip_distance <= 100
  AND trip_duration_min > 0
  AND trip_duration_min <= 180
GROUP BY pickup_hour
ORDER BY pickup_hour;
```

**Explanation:**
- WHERE filters out invalid and extreme distance records.
- It also excludes invalid and unusually long durations.
- AVG calculates average distance and duration.
- GROUP BY compares trip characteristics across pickup hours.

### Query 9: Which payment methods generate the highest average tips?

**SQL Concepts:** CASE WHEN, GROUP BY, COUNT, SUM, AVG, ORDER BY.

```sql
SELECT
    CASE payment_type
        WHEN 0 THEN 'Flex Fare'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Cash'
        WHEN 3 THEN 'No Charge'
        WHEN 4 THEN 'Dispute'
        ELSE 'Other'
    END AS payment_method,
    COUNT(*) AS total_trips,
    ROUND(SUM(tip_amount)::numeric, 2) AS total_tips,
    ROUND(AVG(tip_amount)::numeric, 2) AS average_tip
FROM yellow_taxi_trips
GROUP BY payment_type
ORDER BY average_tip DESC;
```

**Explanation:**
- Converts payment codes into readable names.
- Calculates total tips for each payment method.
- AVG calculates average tip across all trips in that payment category, including trips with zero tips.
- ORDER BY ranks payment methods by average tip.

### Query 10: What are the busiest pickup and drop-off location pairs?

**SQL Concepts:** Multiple INNER JOINs, GROUP BY, COUNT, SUM, ORDER BY, LIMIT.

```sql
SELECT
    pz.zone AS pickup_zone,
    dz.zone AS dropoff_zone,
    COUNT(*) AS total_trips,
    ROUND(SUM(t.total_amount)::numeric, 2) AS total_charges
FROM yellow_taxi_trips t
JOIN taxi_zone_lookup pz
    ON t.pulocationid = pz.location_id
JOIN taxi_zone_lookup dz
    ON t.dolocationid = dz.location_id
GROUP BY
    pz.zone,
    dz.zone
ORDER BY total_trips DESC
LIMIT 10;
```

**Explanation:**
- The first JOIN identifies the pickup zone.
- The second JOIN identifies the drop-off zone.
- The same lookup table is used twice with different aliases.
- GROUP BY identifies unique pickup and drop-off combinations.
- COUNT calculates the number of trips for each route.
- LIMIT returns the 10 most frequent routes.

---

### SQL Concepts Revision Table

| SQL Concept | Why I Used It |
|---|---|
| SELECT | Retrieve required columns |
| WHERE | Filter records |
| GROUP BY | Summarise data by categories |
| ORDER BY | Sort query results |
| COUNT | Count trips |
| SUM | Calculate total charges and tips |
| AVG | Calculate average charges, tips, distance and duration |
| CASE WHEN | Convert payment codes into readable categories |
| INNER JOIN | Combine trips with zone lookup data |
| LIMIT | Retrieve top 10 results |
| EXTRACT | Retrieve pickup hour from timestamp |
| ROUND | Format numerical results |
| CAST (::numeric) | Convert values for decimal rounding |

### Important SQL Interview Questions

**1. What is GROUP BY?**

It groups rows with the same values so aggregate functions can calculate summaries for each group.

**2. What is the difference between WHERE and HAVING?**

WHERE filters individual rows before grouping. HAVING filters grouped results after aggregation.

**3. Why did you use JOIN?**

I used JOIN to connect trip location IDs with the taxi zone lookup table and retrieve meaningful zone and borough names.

**4. Why did you use two JOINs in Query 10?**

Because each trip has two different location IDs: pickup and drop-off. I joined the same lookup table twice using different aliases.

**5. What is an aggregate function?**

An aggregate function performs a calculation on multiple rows and returns a summary value. Examples include COUNT, SUM, AVG, MIN and MAX.

**6. Why did you use CASE WHEN?**

To convert numeric payment codes into readable payment method names.

**7. Why did you use LIMIT?**

To return only the top 10 results instead of displaying every location or route.

**8. Why did you use filters in Query 8?**

To exclude invalid and extreme distance or duration records so that average trip characteristics would not be distorted.

---

## 11. COMMON INTERVIEW QUESTIONS AND ANSWERS

### Q1. Why did you choose this project?

I wanted to build a practical analytics project involving real-world transportation data. It allowed me to work on data preparation, SQL analysis, business problem-solving and dashboard development.

### Q2. Why did you use Python?

Python helped me load large Parquet files, inspect data, prepare a balanced sample, create analytical columns and perform exploratory analysis.

### Q3. Why did you use PostgreSQL?

I used PostgreSQL to store structured trip records and perform SQL queries efficiently. It also helped organise the trip data and lookup tables.

### Q4. Why did you use SQL after Python?

Python was used mainly for preparation and exploratory analysis. SQL allowed me to perform structured business analysis using filtering, grouping, aggregation and joins.

### Q5. Why did you create a taxi zone lookup table?

The trip dataset contains location IDs rather than meaningful location names. The lookup table helped map these IDs to zones and boroughs.

### Q6. What was the biggest data quality issue?

Negative fare amounts were one of the major issues, with 2,798 records. I flagged them because they could represent refunds, adjustments or unusual transactions and should not automatically be treated as normal fares.

### Q7. Why did you exclude extreme distances?

Two records had trip distances greater than 100 miles. These could distort average trip distance, so I excluded them from the valid-distance calculation.

### Q8. Why did you use a balanced sample?

I selected 20,000 records per month to keep the dataset manageable and make monthly comparisons consistent. However, this means the monthly trip counts cannot represent actual citywide demand.

### Q9. What was your most important business insight?

Manhattan accounted for approximately 87.8% of sampled trips. This highlighted a strong concentration of pickup demand in Manhattan.

### Q10. Which hour had the highest demand?

6 PM had the highest trip volume in the sample.

### Q11. Which payment method generated the highest recorded charges?

Credit Card transactions generated approximately $1.14 million in recorded charges and contributed around 74.42% of the total.

### Q12. What was the purpose of Power BI?

Power BI helped communicate the findings through KPI cards, charts and interactive slicers.

### Q13. What is the difference between a calculated column and a measure in Power BI?

A calculated column is computed for each row and stored in the data model. A measure is calculated dynamically based on the current filter context.

### Q14. What would you improve if you had more time?

I would analyse a larger dataset, introduce real-time demand data, investigate driver availability and waiting times, and build predictive models for demand forecasting.

### Q15. What did you learn from this project?

I learned how to take raw data through a complete analytics workflow, identify data quality issues, write SQL business queries, interpret results and communicate findings through an interactive dashboard.

---

## 12. PROJECT LIMITATIONS

1. The analysis uses a sample of 60,000 trips rather than the complete NYC dataset.
2. Each month contains exactly 20,000 records, so monthly trip counts cannot measure actual citywide demand changes.
3. Driver availability and passenger waiting-time data were not available.
4. Operating costs and driver payouts were not available, so profitability cannot be calculated.
5. The analysis is descriptive and does not establish causal relationships.
6. Potential operational problems require further validation using company-specific data.

### Future Improvements

- Analyse the complete dataset or a larger representative sample.
- Build hourly and location-based demand forecasting models.
- Incorporate weather and public event information.
- Analyse driver availability and passenger waiting times.
- Compare operating costs and trip charges.
- Develop a predictive model for future taxi demand.

---

## 13. FINAL PROJECT SUMMARY

This project demonstrates an end-to-end data analytics workflow, starting with raw transportation data and ending with business insights and an interactive dashboard.

### Key Takeaways

- Prepared and analysed 60,000 taxi trip records.
- Performed exploratory analysis using Python.
- Stored and analysed structured data using PostgreSQL.
- Identified data quality issues using SQL.
- Answered 10 business questions using SQL analysis.
- Discovered demand concentration across locations and hours.
- Developed an interactive Power BI dashboard.
- Converted analytical findings into potential business recommendations.

### Final Interview Reminder

When explaining this project, always follow this order:

**Business Problem → Dataset → Data Preparation → SQL Analysis → Business Insights → Recommendations → Power BI Dashboard → Limitations**

Do not just explain which tools you used. Explain why you used them, what you discovered and how the findings could help a business make better decisions.