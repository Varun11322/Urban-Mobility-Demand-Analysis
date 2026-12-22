# SQL Data Quality Investigation

## 1. Objective

The objective of this investigation was to validate the data imported into PostgreSQL before starting business analysis.

The investigation focused on identifying missing values, unusual trip distances, negative fares, invalid trip durations, and unusually long trips.

## 2. Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | NYC TLC Yellow Taxi Trip Records |
| Period | January – March 2025 |
| Database | urban_mobility_db |
| Table | yellow_taxi_trips |
| Total records | 60,000 |
| Source | Balanced random sample of 20,000 records per month |

**Note:** This is a balanced random sample, not the complete population. Each month contributes an equal number of records.

## 3. Data Quality Checks Performed

### 3.1 Database Import Validation

**Purpose:** Verify that all sampled records were successfully imported into PostgreSQL.

**SQL operation:** Used `COUNT(*)` to count records in the table.

**Result:** 60,000 records were successfully imported.

### 3.2 Missing Value Validation

**Purpose:** Check whether important fields contain missing values.

Fields checked:
- trip_distance
- fare_amount
- tpep_pickup_datetime
- tpep_dropoff_datetime

**Result:** No missing values were found in these four fields.

**Business implication:** The four important fields required for basic trip and fare analysis are complete in the imported sample.

### 3.3 Extreme Trip Distance Investigation

**Purpose:** Identify unusually high trip distances that could distort distance-based metrics.

**Findings:**
- 2 trips had distances above 100 miles.
- The highest recorded distance was 61,356.1 miles.
- Both records were identified as highly suspicious.

**Business implication:** Extreme distance values can significantly increase average trip distance and affect operational analysis.

### 3.4 Zero-Distance Trip Investigation

**Purpose:** Understand how frequently trips have zero recorded distance and whether these records still contain fare transactions.

**Findings:**
- 1,553 trips had zero recorded distance.
- This represented 2.59% of the sample.

Fare category breakdown:

| Fare Category | Trip Count | Average Total Amount |
|---|---:|---:|
| Positive Fare | 1,303 | $29.57 |
| Negative Fare | 241 | -$2.51 |
| Zero Fare | 9 | $0.61 |

**Business implication:** Zero-distance records do not necessarily mean zero-value transactions. They should be investigated before exclusion.

### 3.5 Negative Fare Investigation

**Purpose:** Identify negative fare transactions and understand their distribution across months.

**Findings:**
- 2,798 trips had negative fares.
- Negative fares appeared in all three months.
- Total negative base fares: -$29,612.54.

Monthly breakdown:

| Month | Negative Fare Trips | Average Negative Fare | Total Negative Fare |
|---|---:|---:|---:|
| January | 808 | -$11.23 | -$9,074.70 |
| February | 1,011 | -$11.26 | -$11,385.97 |
| March | 979 | -$9.35 | -$9,151.87 |

Payment-type observations:
- Flex Fare had the highest number of negative fare records.
- Dispute transactions had the largest negative fare amount.

**Business implication:** Negative fares may represent refunds, adjustments, or disputes. They should be investigated separately rather than automatically treated as normal revenue or financial loss.

### 3.6 Invalid Trip Duration Investigation

**Purpose:** Identify trips with zero or negative recorded durations.

**Findings:**
- 129 trips had zero duration.
- 3 trips had negative duration.
- Total invalid-duration records: 132.

**Business implication:** These records should not be included in normal trip-duration calculations because their recorded durations are invalid.

### 3.7 Unusually Long Trip Duration Investigation

**Purpose:** Identify trips with durations exceeding 180 minutes (3 hours).

**Findings:**
- 16 trips exceeded 180 minutes.
- Maximum recorded duration was 1,439.4 minutes.
- Several records had durations close to 24 hours despite relatively short trip distances.

**Business implication:** These records may indicate timestamp or trip-recording anomalies. They should be investigated separately before being excluded from normal duration analysis.

## 4. Consolidated Data Quality Summary

| Data Quality Check                  | Records Identified |
|---                                  |---:|
| Total records                       | 60,000 |
| Zero-distance trips                 | 1,553 |
| Extreme-distance trips (>100 miles) | 2 |
| Negative fare trips                 | 2,798 |
| Invalid-duration trips (≤0)         | 132 |
| Long-duration trips (>180 minutes)  | 16 |

**Important:** These categories may overlap. Their counts should not be added together to calculate the total number of problematic records.

## 5. Recommended Data Handling

The original imported PostgreSQL table was preserved without deleting records.

For future analysis:

- Exclude extreme-distance records from distance-based averages when appropriate.
- Investigate zero-distance trips before excluding them.
- Analyse negative fares separately from positive fare transactions.
- Exclude invalid durations from trip-duration calculations.
- Exclude or separately investigate trips exceeding 180 minutes in normal duration analysis.

Filters should be selected according to the business question rather than applied blindly to every analysis.

## 6. SQL Concepts Practised

| SQL Concept | Purpose |
|---|---|
| COUNT(*) | Counts all records |
| COUNT(DISTINCT) | Counts unique values |
| COUNT(*) FILTER (WHERE) | Counts records matching a condition |
| GROUP BY | Groups records for comparison |
| ORDER BY | Sorts query results |
| AVG() | Calculates average |
| SUM() | Calculates total |
| MIN() / MAX() | Finds minimum and maximum |
| CASE WHEN | Categorises records based on conditions |
| LIMIT | Restricts the number of returned records |

## 7. Conclusion

The PostgreSQL data quality investigation confirmed that all 60,000 sampled records were successfully imported.

Several unusual values were identified, including zero-distance trips, extreme distances, negative fares, invalid durations, and unusually long trip durations.

These findings provide a foundation for more reliable SQL business analysis.

The original dataset remains preserved, while analysis-specific filtering will be applied wherever necessary.

**Next Phase:** SQL Business Analysis – Revenue Contribution by Payment Type.