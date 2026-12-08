# Analytical Findings

## 01 — Monthly Ridership

| Month | Total Trips |
|---|---:|
| January | 138,689 |
| February | 151,880 |
| March | 298,155 |

- Ridership increased by 115% from January to March.
- March accounted for 50.6% of quarterly trip volume.

## 02 — Customer Segmentation

Before data cleaning:

| Rider Type | Total Trips | Share |
|---|---:|---:|
| Member | 450,948 | 76.6% |
| Casual | 137,776 | 23.4% |

Annual members accounted for the majority of recorded trips.

## 03 — Data Quality

| Metric | Records |
|---|---:|
| Original Dataset | 588,724 |
| Cleaned Dataset | 417,656 |
| Excluded Records | 171,068 |
| Retention Rate | 70.9% |

Records were excluded based on trip duration and missing station information.

## 04 — Long-Duration Trips

| Rider Type | Trips of 30+ Minutes |
|---|---:|
| Casual | 12,013 |
| Member | 13,217 |

Members recorded more long-duration trips in absolute terms. Relative frequencies require comparison against cleaned membership totals.

## Business Recommendations

- Align bike availability with observed demand.
- Evaluate membership promotions using hourly ridership patterns.
- Prioritize high-traffic stations for targeted marketing.

## Limitations

- Analysis is limited to Q1 2025.
- Excluding incomplete station records may introduce selection bias.
- Trip counts represent rides rather than unique customers.
- Additional data is required to evaluate annual seasonality.

---

[SQL Walkthrough](walkthrough.md) |
[Complete SQL Code](sql/cyclistic_analysis.sql) |
[README](README.md)
