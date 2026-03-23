Uncovering Crime Patterns in Los Angeles

An end-to-end data analytics project analyzing crime patterns in Los Angeles using SQL Server and Power BI.
Project Overview
This project involves cleaning, transforming, and visualizing over 1 million crime records from the Los Angeles Police Department (LAPD) dataset. The goal was to uncover patterns in crime trends, victim demographics, time-based patterns, and investigation outcomes.
Tools Used

SQL Server (SSMS) -- data cleaning and feature engineering
Power BI -- interactive dashboard and visualizations

Data Pipeline

Loaded raw crime data into SQL Server
Cleaned and standardized victim demographics
Removed invalid records and null coordinates
Engineered new columns -- Occurred_Date, Year, Month, DayOfWeek, Time_Period, Crime_Category, Age_Group
Built DAX measures for advanced analytics

Dashboard Pages

Home Page -- project title and navigation
Crime Overview -- total crimes, YoY change, trends by year, month, and area
Crime Analysis -- investigation outcomes, crime category breakdown, top locations, weapons used
Time & Location Patterns -- crime frequency by time of day, day of week, and heatmap
Victim Demographics -- breakdown by gender, age group, and ethnic group

Key Findings

79.84% of cases remain under active investigation
Afternoon is the peak period for crime activity
Central and 77th Street are the highest crime areas
Young Adults and Adults are the most frequently targeted age groups
Theft is the most common crime category

Dataset
LAPD Crime Data -- publicly available on the LA City Open Data Portal