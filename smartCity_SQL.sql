create database Finalexam;
use Finalexam;

CREATE TABLE SmartCityEnergy (
    MeterID INT,
    Zone VARCHAR(50),
    ConsumerType VARCHAR(50),
    Date DATE,
    EnergyConsumed_kWh FLOAT,
    PeakUsage_kWh FLOAT,
    OutageMinutes INT,
    MeterStatus VARCHAR(20),
    TariffRate FLOAT
);


INSERT INTO SmartCityEnergy 
(MeterID, Zone, ConsumerType, Date, EnergyConsumed_kWh, PeakUsage_kWh, OutageMinutes, MeterStatus, TariffRate)
VALUES
(1001, 'North', 'Residential', '2025-01-01', 120.5, 15.2, 10, 'Active', 5.5),
(1002, 'South', 'Commercial', '2025-01-01', 450.8, 50.3, 5, 'Active', 7.2),
(1003, 'East', 'Industrial', '2025-01-01', 980.4, 120.5, 20, 'Faulty', 6.8),
(1004, 'West', 'Residential', '2025-01-02', 110.2, 14.1, 0, 'Active', 5.4),
(1005, 'Central', 'Commercial', '2025-01-02', 510.9, 60.7, 15, 'Faulty', 7.5),
(1006, 'North', 'Industrial', '2025-01-03', 1200.3, 150.6, 25, 'Active', 6.9),
(1007, 'South', 'Residential', '2025-01-03', 95.7, 12.4, 8, 'Active', 5.2),
(1008, 'East', 'Commercial', '2025-01-03', 620.1, 70.8, 12, 'Faulty', 7.1),
(1009, 'West', 'Industrial', '2025-01-04', 1400.5, 180.9, 35, 'Faulty', 6.7),
(1010, 'Central', 'Residential', '2025-01-04', 130.8, 16.3, 0, 'Active', 5.6),

(1011, 'North', 'Commercial', '2025-01-05', 540.2, 64.1, 6, 'Active', 7.3),
(1012, 'South', 'Industrial', '2025-01-05', 1350.7, 170.2, 40, 'Faulty', 6.5),
(1013, 'East', 'Residential', '2025-01-06', 102.4, 13.8, 4, 'Active', 5.3),
(1014, 'West', 'Commercial', '2025-01-06', 700.9, 82.5, 10, 'Active', 7.0),
(1015, 'Central', 'Industrial', '2025-01-06', 1600.2, 200.4, 45, 'Faulty', 6.9),

(1016, 'North', 'Residential', '2025-01-07', 125.9, 15.9, 3, 'Active', 5.4),
(1017, 'South', 'Commercial', '2025-01-07', 480.6, 58.7, 7, 'Active', 7.1),
(1018, 'East', 'Industrial', '2025-01-08', 1450.8, 185.3, 50, 'Faulty', 6.6),
(1019, 'West', 'Residential', '2025-01-08', 118.7, 14.9, 2, 'Active', 5.5),
(1020, 'Central', 'Commercial', '2025-01-08', 590.3, 72.6, 11, 'Active', 7.4),

(1021, 'North', 'Industrial', '2025-01-09', 1550.5, 195.7, 38, 'Faulty', 6.8),
(1022, 'South', 'Residential', '2025-01-09', 98.2, 11.5, 1, 'Active', 5.1),
(1023, 'East', 'Commercial', '2025-01-10', 650.4, 79.3, 9, 'Active', 7.2),
(1024, 'West', 'Industrial', '2025-01-10', 1700.6, 220.5, 55, 'Faulty', 6.7),
(1025, 'Central', 'Residential', '2025-01-10', 135.1, 17.4, 0, 'Active', 5.6),

(1026, 'North', 'Commercial', '2025-01-11', 560.8, 66.9, 5, 'Active', 7.3),
(1027, 'South', 'Industrial', '2025-01-11', 1480.9, 188.6, 42, 'Faulty', 6.6),
(1028, 'East', 'Residential', '2025-01-12', 108.5, 13.2, 3, 'Active', 5.2),
(1029, 'West', 'Commercial', '2025-01-12', 720.4, 88.7, 12, 'Active', 7.0),
(1030, 'Central', 'Industrial', '2025-01-12', 1800.1, 230.4, 60, 'Faulty', 6.9);

select * from SmartCityEnergy;


-- 1. Total and Average Daily Energy Consumption by Zone --

SELECT 
    Zone,
    SUM(EnergyConsumed_kWh) AS TotalEnergy,
    AVG(EnergyConsumed_kWh) AS AvgDailyEnergy
FROM SmartCityEnergy
GROUP BY Zone;

-- 2. Top 5 Highest Energy-Consuming Consumers --

SELECT 
    MeterID,
    ConsumerType,
    SUM(EnergyConsumed_kWh) AS TotalConsumption
FROM SmartCityEnergy
GROUP BY MeterID, ConsumerType
ORDER BY TotalConsumption DESC
LIMIT 5;

-- 3. Monthly Trend of Consumption Across Zones --

SELECT 
    Zone,
    MONTH(Date) AS MonthNo,
    SUM(EnergyConsumed_kWh) AS MonthlyConsumption
FROM SmartCityEnergy
GROUP BY Zone, MONTH(Date)
ORDER BY MonthNo;

-- 4. Average Cost Per Zone --

SELECT 
    Zone,
    AVG(EnergyConsumed_kWh * TariffRate) AS AvgCost
FROM SmartCityEnergy
GROUP BY Zone;

-- 5. Meters with Highest Faults or Outages -- 

SELECT 
    MeterID,
    SUM(OutageMinutes) AS TotalOutage
FROM SmartCityEnergy
GROUP BY MeterID
ORDER BY TotalOutage DESC
LIMIT 10;


-- 6. Lowest Energy Efficiency Zones --

SELECT 
    Zone,
    AVG(EnergyConsumed_kWh) AS AvgUsage,
    AVG(OutageMinutes) AS AvgOutage
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY AvgUsage DESC, AvgOutage DESC;

-- 7. Weekday vs Weekend Peak Usage  --

SELECT 
    CASE
        WHEN DAYOFWEEK(Date) IN (1,7)
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS DayType,
    
    AVG(PeakUsage_kWh) AS AvgPeakUsage
FROM SmartCityEnergy
GROUP BY DayType;










