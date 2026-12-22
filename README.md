# Urban Mobility & Transportation Demand Intelligence

An end-to-end data analytics project that explores NYC Yellow Taxi trip records to understand travel demand, passenger patterns, trip charges, and high-activity locations.

The project uses Python for data preparation and exploratory analysis, PostgreSQL for data storage and SQL analysis, and Power BI to present insights through an interactive dashboard.

## 1. Project Overview

Urban mobility data can help transportation businesses understand when and where taxi demand is highest, how trip patterns vary, and which locations generate higher trip activity and recorded charges.

This project analyses NYC Yellow Taxi data from January to March 2025 to identify useful patterns and translate raw trip records into business insights.

## 2. Business Objectives

- Identify peak hours and high-demand days.
- Analyse trip activity across pickup and drop-off locations.
- Understand payment method distribution.
- Compare trip charges across hours, days, months, and boroughs.
- Explore trip distance, duration, and tipping patterns.
- Identify frequently travelled pickup-to-drop-off routes.
- Detect data quality issues that could affect analysis.

## 3. Dataset

- **Source:** NYC Taxi & Limousine Commission (TLC) Yellow Taxi Trip Records.
- **Period:** January–March 2025.
- **Records analysed:** 60,000 sampled trips (20,000 per month).
- **Location data:** Taxi zone lookup dataset.

The dataset contains trip timestamps, pickup and drop-off locations, trip distance, fare details, payment type, tips, and other trip attributes.

**Note:** The analysis uses a 60,000-record sample, not the complete NYC taxi dataset.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data preparation and exploratory data analysis |
| Pandas & NumPy | Data cleaning, transformation, and calculations |
| PostgreSQL | Data storage and SQL-based analysis |
| SQL | Business queries, aggregations, and joins |
| Power BI | Interactive dashboard and visual reporting |
| VS Code & Jupyter Notebook | Development and documentation |

## 5. Project Workflow

1. **Data Collection:** Obtained NYC Yellow Taxi trip records for January, February, and March 2025.
2. **Data Preparation:** Used Python and Pandas to inspect, clean, sample, and transform the data.
3. **Feature Engineering:** Created useful fields such as trip duration, pickup hour, pickup day, day type, and data quality flags.
4. **Database Management:** Imported the prepared dataset and taxi zone lookup into PostgreSQL.
5. **SQL Analysis:** Used filtering, joins, grouping, aggregations, and CASE statements to answer business questions.
6. **Visualization:** Connected PostgreSQL to Power BI and developed an interactive dashboard with KPI cards, charts, and slicers.

```mermaid
flowchart TD
    A["NYC TLC Raw Taxi Data"] --> B["Python Data Preparation"]
    B --> C["Data Cleaning and EDA"]
    C --> D["PostgreSQL Database"]
    D --> E["SQL Business Analysis"]
    E --> F["Business Insights"]
    D --> G["Power BI Dashboard"]
    G --> F
```


## 6. Key Business Insights

- **Peak demand:** 6 PM recorded the highest trip volume in the analysed sample, with 4,549 trips.
- **Payment behaviour:** Credit card payments accounted for 40,192 trips, approximately 67% of the sample.
- **Weekly patterns:** Saturday recorded the highest trip volume among the days of the week.
- **Pickup locations:** Midtown Center was the leading pickup zone by trip count, while JFK Airport had substantially higher recorded charges per trip.
- **Borough distribution:** Manhattan accounted for approximately 87.8% of sampled trips.
- **Monthly comparison:** March had the highest average recorded trip charge at approximately $26.04.
- **Popular routes:** The Upper East Side South to Upper East Side North route was the most frequent origin-destination pair in the sample.

These findings describe the analysed sample and should not be interpreted as complete citywide demand estimates.

## 7. Data Quality Checks

The project included checks for missing values, duplicate records, invalid trip durations, zero-distance trips, negative fares, and extreme trip distances.

Key findings:

- 60,000 records analysed.
- No duplicate records found.
- 1,553 zero-distance trips identified.
- 2,798 trips with negative fare amounts identified.
- 132 trips with invalid durations identified.
- 2 extreme-distance records above 100 miles identified.

Potentially unusual records were flagged for investigation rather than automatically removed, since some may represent adjustments, refunds, or recording issues.

## 8. Power BI Dashboard


![Urban Mobility Power BI Dashboard](images/powerbi_dashboard.png)

The interactive dashboard provides an overview of taxi demand and trip patterns through:

- KPI cards for total trips, total recorded charges, average charge, and average valid trip distance.
- Hourly trip demand.
- Borough-wise trip demand.
- Monthly trip comparison.
- Payment method distribution.
- Slicer for month.

## 9. Project Structure

```text
urban-mobility-demand-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   └── urban_mobility_eda.ipynb
│
├── sql/
│   ├── 01_data_quality_checks.sql
│   └── 02_business_analysis.sql
│
├── docs/
│   ├── sql_data_quality_findings.md
│   ├── sql_business_analysis_findings.md
│   └── INTERVIEW_NOTES.md
│
├── Urban_Mobility_Demand_Intelligence.pbix
└── README.md
```

## 10. Limitations & Future Improvements

**Current limitations**
- The analysis is based on a 60,000-trip sample.
- Equal monthly sample sizes limit conclusions about actual month-to-month demand growth.
- Unusual records may require further investigation before drawing conclusions.

**Possible improvements**
- Analyse the complete dataset for more representative demand patterns.
- Add weather, traffic, and event data to study external factors affecting demand.
- Build demand forecasting models.
- Develop deeper location-based and route-level analysis.

## 11. Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw data preparation and quality checks to SQL-based business analysis and interactive Power BI reporting.

It showcases practical skills in Python, Pandas, PostgreSQL, SQL, data cleaning, exploratory data analysis, business insight generation, and data visualization.