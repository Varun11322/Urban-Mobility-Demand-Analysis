# SQL Business Analysis Findings

## Project: Urban Mobility & Transportation Demand Intelligence

**Dataset:** NYC Yellow Taxi Trip Records (January–March 2025)

**Total records analysed:** 60,000

---

## Business Question 1: Which payment methods generate the highest recorded trip charges?

### Objective
Identify which payment methods contribute the most to total recorded trip charges.

### SQL concepts used
- `GROUP BY` – groups trips by payment method.
- `CASE WHEN` – converts payment codes into readable labels.
- `SUM()` – calculates total recorded charges.
- `AVG()` – calculates average charge per trip.
- `CTE (WITH)` – organizes a query into a temporary result.
- Window function `OVER()` – calculates each payment method's contribution to overall charges.

### Results

| Payment Method | Total Trips | Recorded Charges | Contribution |
|---             |---:|---:|---:|
| Credit Card    | 40,192 | 1,138,931.52 | 74.42% |
| Flex Fare      | 11,989 | 254,930.77 | 16.66% |
| Cash           | 6,100 | 131,444.93 | 8.59% |
| Dispute        | 1,332 | 2,605.47 | 0.17% |
| No Charge      | 387 | 2,546.66 | 0.17% |

### Key Findings
1. Credit card payments contribute the highest share of recorded trip charges (74.42%).
2. Flex Fare is the second-largest contributor (16.66%).
3. Cash payments contribute 8.59%.
4. Dispute and No Charge categories contribute very little to total recorded charges.

### Business Interpretation
Credit card payments dominate the recorded trip charges in this dataset. This suggests that digital payments play a major role in the sampled taxi transactions.

### Data Limitation
These results are based on a selected sample of 60,000 trips and should not be treated as total NYC taxi market revenue or profit.



---

## Business Question 2: Which pickup hours generate the highest average trip charges?

### Objective
Analyse trip volume and recorded charges across different pickup hours to identify important operating periods.

### SQL concepts used
- `GROUP BY` – groups trips by pickup hour.
- `COUNT()` – counts trips per hour.
- `SUM()` – calculates total recorded charges per hour.
- `AVG()` – calculates average recorded charges per trip.
- `ORDER BY` – ranks hours based on charges.
- `LIMIT` – returns the top five results.

### Finding 1: Top 5 hours by total recorded charges

| Pickup Hour | Total Trips | Total Charges |
|---|---:|---:|
| 18 (6 PM) | 4,549 | 113,220.72 |
| 17 (5 PM) | 4,183 | 108,090.30 |
| 16 (4 PM) | 3,597 | 98,909.20 |
| 19 (7 PM) | 3,891 | 97,011.32 |
| 21 (9 PM) | 3,755 | 96,091.21 |

### Finding 2: Top 5 hours by average charge per trip

| Pickup Hour | Total Trips | Average Charge |
|---|---:|---:|
| 5 (5 AM) | 390 | 32.72 |
| 4 (4 AM) | 418 | 29.56 |
| 6 (6 AM) | 835 | 27.52 |
| 16 (4 PM) | 3,597 | 27.50 |
| 14 (2 PM) | 3,417 | 27.05 |

### Key Findings
1. 6 PM generates the highest total recorded charges (113,220.72).
2. 5 AM has the highest average recorded charge per trip (32.72).
3. Evening hours have high trip volumes and substantial total recorded charges.
4. The hour with the highest total charges is not necessarily the hour with the highest average charge.

### Business Interpretation
The evening period, especially 4 PM to 7 PM, is an important period for trip activity and recorded charges. Early morning trips show higher average charges despite lower trip volumes.

### Business Recommendation
Taxi operators could consider prioritising vehicle availability during high-volume evening hours while separately evaluating early-morning demand and operating costs.

### Data Limitation
These findings describe the selected 60,000-trip sample. They do not establish driver profitability, waiting times, or actual market-wide demand.


---

## Business Question 3: Which days of the week generate the highest trip volume and recorded charges?

### Objective
Compare taxi trip volume and recorded charges across all seven days of the week.

### SQL concepts used
- `GROUP BY` – groups trips by day and day type.
- `COUNT()` – calculates trip volume.
- `SUM()` – calculates total recorded charges.
- `AVG()` – calculates average charge per trip.
- `CASE WHEN` – sorts weekdays in calendar order.

### Results

| Day | Day Type | Total Trips | Recorded Charges | Average Charge |
|---|---|---:|---:|---:|
| Monday | Weekday | 6,830 | 184,755.08 | 27.05 |
| Tuesday | Weekday | 7,725 | 201,717.86 | 26.11 |
| Wednesday | Weekday | 8,872 | 228,798.73 | 25.79 |
| Thursday | Weekday | 9,578 | 247,392.21 | 25.83 |
| Friday | Weekday | 9,249 | 235,031.99 | 25.41 |
| Saturday | Weekend | 9,815 | 230,010.89 | 23.43 |
| Sunday | Weekend | 7,931 | 202,752.59 | 25.56 |

### Key Findings
1. Saturday records the highest trip volume, with 9,815 trips.
2. Thursday generates the highest total recorded charges, at 247,392.21.
3. Monday has the highest average recorded charge per trip, at 27.05.
4. Saturday has the lowest average recorded charge per trip, at 23.43.

### Business Interpretation
Saturday has the highest trip volume, but Thursday generates more total recorded charges. Monday has fewer trips but a higher average charge per trip. This demonstrates that trip volume and average trip charges are different business indicators.

### Business Recommendation
Taxi operators could plan vehicle availability around higher-volume days such as Saturday and Thursday. They can also investigate why average charges differ across days before making pricing or scheduling decisions.

### Data Limitation
These results represent the selected sample of 60,000 trips. They do not establish driver profitability, actual passenger demand, or the reasons behind differences in trip charges.





---

## Business Question 4: Which pickup locations generate the highest trip demand?

### Objective
Identify the top pickup locations based on trip volume and understand where taxi activity is concentrated.

### SQL concepts used
- `INNER JOIN` – combines taxi trip records with the taxi zone lookup table.
- `ON` – matches pickup location IDs.
- `GROUP BY` – groups trips by borough and zone.
- `COUNT()` – calculates pickup volume.
- `SUM()` – calculates total recorded charges.
- `ORDER BY` and `LIMIT` – identifies the top 10 locations.

### Results

| Rank | Borough | Pickup Location | Total Trips | Recorded Charges |
|---:|---|---|---:|---:|
| 1 | Manhattan | Midtown Center | 2,773 | 64,772.42 |
| 2 | Manhattan | Upper East Side South | 2,704 | 52,287.22 |
| 3 | Manhattan | Upper East Side North | 2,484 | 50,654.71 |
| 4 | Queens | JFK Airport | 2,317 | 165,992.44 |
| 5 | Manhattan | Times Sq/Theatre District | 2,033 | 51,471.67 |
| 6 | Manhattan | Midtown East | 1,898 | 43,943.46 |
| 7 | Manhattan | Penn Station/Madison Sq West | 1,882 | 42,675.13 |
| 8 | Manhattan | Lincoln Square East | 1,764 | 37,046.68 |
| 9 | Manhattan | Murray Hill | 1,669 | 36,986.82 |
| 10 | Manhattan | Union Sq | 1,659 | 34,742.46 |

### Key Findings
1. Manhattan accounts for nine of the top ten pickup locations.
2. Midtown Center has the highest pickup volume, with 2,773 trips.
3. JFK Airport records 2,317 trips and the highest total recorded charges among the top ten locations.
4. JFK Airport has an approximate average recorded charge of 71.65 per trip, compared with 23.35 at Midtown Center.

### Business Interpretation
Pickup activity is concentrated in Manhattan neighbourhoods, particularly Midtown and the Upper East Side. JFK Airport has a much higher average recorded charge per trip than Midtown Center, making it an interesting location for further analysis.

### Business Recommendation
Taxi operators could prioritise vehicle availability around Midtown Center, Upper East Side and major transport hubs. Airport trips should be analysed




## Business Question 5: Which drop-off locations receive the highest number of trips?

**Objective:** Identify the most popular passenger drop-off destinations using trip counts and total recorded charges.

**Key Findings:**
- Upper East Side North ranked first with 2,608 drop-offs.
- Upper East Side South ranked second with 2,418 drop-offs.
- All top 10 drop-off locations were in Manhattan.
- Upper East Side North had the highest total recorded charges among the top 10, at $53,624.02.
- Times Sq/Theatre District ranked fourth by trip volume but generated $48,136.33 in recorded charges, the second-highest total among the top 10.

**Business Interpretation:**

The results indicate that Manhattan has a strong concentration of passenger destinations in this dataset. The Upper East Side neighbourhoods are particularly prominent. These insights can help transportation businesses understand destination demand and explore opportunities for demand forecasting and resource planning.

**SQL Concepts Used:**
- INNER JOIN
- COUNT()
- SUM()
- GROUP BY
- ORDER BY
- LIMIT

## Business Question 6: How does trip demand vary by month?

**Objective:** Compare monthly trip volume and recorded trip charges across January, February, and March 2025.

**Key Findings:**
- Each month contains 20,000 trips in the selected sample.
- March recorded the highest total charges of $520,857.33.
- March had the highest average charge per trip at $26.04.
- February recorded the lowest total charges of $501,102.79.
- February also had the lowest average charge per trip at $25.06.

**Business Interpretation:**

March showed stronger recorded charges per trip compared with January and February. However, because the dataset contains an equal-sized sample of 20,000 trips per month, the trip counts cannot be used to compare actual monthly citywide demand.

**SQL Concepts Used:**
- COUNT()
- SUM()
- AVG()
- GROUP BY
- ORDER BY
- CASE WHEN



## Business Question 7: Which boroughs generate the highest trip demand?

**Objective:** Compare pickup trip volume and recorded charges across boroughs.

**Key Findings:**
- Manhattan recorded the highest pickup volume with 52,695 trips (approximately 87.8% of the sample).
- Queens ranked second with 5,149 trips.
- Manhattan generated the highest total recorded charges of $1,159,554.25.
- Queens had an average recorded charge per trip of $60.02, compared with Manhattan's $22.01.
- N/A had the highest average charge ($106.01), but this was based on only 26 trips.

**Business Interpretation:**

The results indicate that pickup demand in this sample is heavily concentrated in Manhattan. Queens contributes a smaller share of trips but has a considerably higher average recorded charge per trip. This may reflect differences in trip characteristics, such as distance and airport-related journeys.

Unknown and N/A records require further data-quality investigation. EWR represents the airport location rather than a regular borough.

**SQL Concepts Used:**
- INNER JOIN
- COUNT()
- SUM()
- AVG()
- GROUP BY
- ORDER BY



## Business Question 8: How do average trip distance and duration vary by pickup hour?

**Objective:** Analyse hourly trip distance and duration to understand how travel patterns change throughout the day.

**Data Filtering:**
- Excluded zero-distance trips.
- Excluded trips with distances above 100 miles.
- Excluded invalid durations (zero or negative).
- Excluded durations above 180 minutes.

**Key Findings:**
- 5 AM recorded the highest average trip distance at 5.55 miles.
- 8 AM recorded the longest average trip duration at 15.99 minutes.
- 6 PM had the highest filtered trip volume with 4,182 trips.
- 6 PM also recorded the shortest average distance at 2.83 miles.
- 3 AM had the shortest average trip duration at 11.93 minutes.

**Business Interpretation:**

Trip characteristics vary across pickup hours. Early-morning trips, particularly at 5 AM, cover longer average distances. Evening demand peaks at 6 PM, with relatively short average trip distances. These patterns can help transportation businesses understand hourly travel behaviour and plan resources accordingly.

**SQL Concepts Used:**
- WHERE
- COUNT()
- AVG()
- ROUND()
- GROUP BY
- ORDER BY





## Business Question 9: Which payment methods generate the highest average tips?

**Objective:** Compare total and average tips across different payment methods.

**Key Findings:**
- Credit Card generated the highest total tips of $165,787.75.
- Credit Card had the highest average tip per trip at $4.12.
- Flex Fare recorded an average tip of $0.36 per trip.
- Cash trips recorded only $9.51 in total tips.
- No Charge transactions had a slightly negative total tip amount of -$0.90.

**Business Interpretation:**

Credit Card transactions account for the overwhelming majority of recorded tips in this sample. This suggests a strong association between card payments and recorded tipping behaviour in the dataset. The average tip is calculated across all trips, including trips with zero tips.

**SQL Concepts Used:**
- CASE WHEN
- COUNT()
- SUM()
- AVG()
- ROUND()
- GROUP BY
- ORDER BY


## Business Question 10: What are the busiest pickup and drop-off location pairs?

**Objective:** Identify the most frequently travelled pickup-to-drop-off routes and compare their recorded charges.

**Key Findings:**
- The busiest route was Upper East Side South to Upper East Side North, with 413 trips.
- The reverse route ranked second, with 332 trips.
- All top 10 routes were within Manhattan.
- Several popular routes connected neighbouring Manhattan zones.
- The busiest route generated $6,054.30 in total recorded charges.

**Business Interpretation:**

The results indicate strong travel demand between neighbouring Manhattan zones, particularly the Upper East Side. Understanding popular route combinations can help transportation businesses identify demand corridors, improve resource allocation and support route-level demand forecasting.

**SQL Concepts Used:**
- INNER JOIN (twice)
- Table aliases
- COUNT()
- SUM()
- GROUP BY
- ORDER BY
- LIMIT