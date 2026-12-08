# Cyclistic Bike-Share Analysis

## Project Overview

This project explores Cyclistic bike-share trip data using SQL and Google BigQuery. The objective is to identify rider behavior patterns and generate insights that can support data-driven business decisions.

## Business Objective

Understand how casual riders and annual members use Cyclistic's bike-share services and identify opportunities to convert casual riders into annual members.

## Tools & Technologies

- SQL
- Google BigQuery

## Dataset Overview

The dataset contains 588,724 bike-share trip records collected during the first quarter of 2025.

| Month | Total Records |
|---|---:|
| January 2025 | 138,689 |
| February 2025 | 151,880 |
| March 2025 | 298,155 |
| **Total** | **588,724** |

## 01. Data Preparation

Three monthly datasets were consolidated using UNION ALL to create a single dataset for analysis. Record counts were used to validate the combined dataset.

## 02. Data Cleaning

The purpose of this stage is to evaluate data quality and ensure the dataset is suitable for analysis.

## 03. Exploratory Data Analysis

The analysis focuses on understanding rider behavior, identifying usage patterns, and exploring differences between casual riders and annual members.

## 04. Business Insights

The analysis aims to provide actionable insights that can support customer engagement, membership growth, and marketing strategies.

## Complete SQL Code

[View the complete SQL analysis]([sql/cyclistic_analysis.sql](https://github.com/ag4rcia/cyclistic-sql-analysis/blob/main/sql/cyclistic_analysis.sql))
