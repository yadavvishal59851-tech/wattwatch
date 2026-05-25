# Smart City Energy Management System

A SQL-based database and analytics solution for monitoring and analyzing energy consumption in a smart city. Includes sample data and analytical queries for insights on energy usage, outages, costs, and efficiency.

## 📋 Project Overview

This project simulates a **Smart City Energy Monitoring System** that tracks electricity consumption across different zones and consumer types. It helps in identifying consumption patterns, detecting faults, and optimizing energy distribution.

### Key Features
- Energy consumption tracking by zone and consumer type
- Peak usage and outage monitoring
- Tariff-based cost analysis
- Performance and efficiency analytics
- Daily, monthly, and weekday/weekend trend analysis

## 🗄️ Database Schema

### Table: `SmartCityEnergy`

| Column                | Type         | Description                          |
|-----------------------|--------------|--------------------------------------|
| MeterID               | INT          | Unique meter identifier              |
| Zone                  | VARCHAR(50)  | City zone (North, South, etc.)       |
| ConsumerType          | VARCHAR(50)  | Residential, Commercial, Industrial  |
| Date                  | DATE         | Date of record                       |
| EnergyConsumed_kWh    | FLOAT        | Total energy consumed                |
| PeakUsage_kWh         | FLOAT        | Peak energy usage                    |
| OutageMinutes         | INT          | Minutes of power outage              |
| MeterStatus           | VARCHAR(20)  | Active / Faulty                      |
| TariffRate            | FLOAT        | Cost per kWh                         |

## 🚀 How to Use

### 1. Setup Database

```sql
-- Create and use database
CREATE DATABASE Finalexam;
USE Finalexam;

-- Run the full SQL script
SOURCE smartCity_SQL.sql;



# Smart City Energy Management Dashboard

A comprehensive **Smart City Energy Analytics** project that combines a MySQL database with an interactive **Power BI dashboard** for real-time energy monitoring, consumption analysis, and outage insights.

---

## 📋 Project Overview

This project simulates a smart city energy management system. It tracks electricity consumption across different zones and consumer types, identifies inefficiencies, monitors outages, and provides actionable business intelligence through interactive visualizations.

### 🎯 Objectives
- Analyze energy consumption patterns
- Identify high-consumption areas and faulty meters
- Calculate costs and efficiency metrics
- Provide interactive dashboards for decision-making

---

## 🗄️ Database

**File:** `smartCity_SQL.sql`

- **Database Name:** `Finalexam`
- **Table:** `SmartCityEnergy`
- **Records:** 30 sample records (Jan 2025)

### Key Columns
- `MeterID`, `Zone`, `ConsumerType`
- `EnergyConsumed_kWh`, `PeakUsage_kWh`
- `OutageMinutes`, `MeterStatus`, `TariffRate`

---

## 📊 Power BI Dashboard

**File:** `final_pr.pbix`

An interactive dashboard built in **Power BI** to visualize the energy data with professional insights.

### Dashboard Highlights
- **Overview Cards**: Total Energy, Total Cost, Avg Outage, Faulty Meters
- **Zone-wise Consumption** (Bar/Column Charts)
- **Consumer Type Analysis** (Pie/Donut Charts)
- **Trend Analysis** over dates
- **Outage & Fault Analysis**
- **Top Consumers & Peak Usage**
- **Weekday vs Weekend Comparison**

---

## 🚀 How to Use

### 1. Database Setup

```sql
-- Import the SQL file
CREATE DATABASE Finalexam;
USE Finalexam;
SOURCE smartCity_SQL.sql;
