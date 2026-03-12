CREATE DATABASE SmartCityTraffic;
GO
USE SmartCityTraffic;
GO

-- Step 3.2 — Create the Sensor table
CREATE TABLE TrafficSensorData (
    Sensor_ID VARCHAR(20),
    Location VARCHAR(100),
    Date_Time DATETIME,
    Vehicle_Count INT,
    Average_Speed FLOAT,
    Congestion_Level VARCHAR(20),
    Congestion_Index INT,
    Hour INT,
    Day INT,
    Month INT,
    DayOfWeek VARCHAR(20),
    IsWeekend BIT
);
GO

-- Step 3.3 — Create the Accident table
CREATE TABLE AccidentData (
    Accident_ID VARCHAR(50),
    Date_Time DATETIME,
    Location VARCHAR(100),
    Weather_Condition VARCHAR(50),
    Road_Condition VARCHAR(50),
    Vehicle_Type VARCHAR(50),
    Accident_Severity VARCHAR(20),
    Number_of_Vehicles INT,
    Casualties INT,
    Traffic_Density VARCHAR(20),
    Severity_Score INT,
    Traffic_Density_Score INT,
    Hour INT,
    Day INT,
    Month INT,
    DayOfWeek VARCHAR(20),
    IsWeekend BIT
);
GO

-- PHASE 4 — SQL Traffic Analysis

-- Query 1 — Traffic overview by location
USE SmartCityTraffic;

SELECT 
    Location,
    COUNT(*) AS Total_Readings,
    AVG(Vehicle_Count) AS Avg_Vehicles,
    MAX(Vehicle_Count) AS Peak_Vehicles,
    AVG(Average_Speed) AS Avg_Speed,
    MIN(Average_Speed) AS Min_Speed,
    AVG(CAST(Congestion_Index AS FLOAT)) AS Avg_Congestion
FROM TrafficSensorData
GROUP BY Location
ORDER BY Avg_Congestion DESC;
GO

-- Query 2 — Peak congestion by hour
SELECT 
    Hour,
    AVG(Vehicle_Count) AS Avg_Vehicles,
    AVG(Average_Speed) AS Avg_Speed,
    AVG(CAST(Congestion_Index AS FLOAT)) AS Avg_Congestion,
    COUNT(*) AS Readings
FROM TrafficSensorData
GROUP BY Hour
ORDER BY Hour;
GO

-- Query 3 — Weekday vs Weekend traffic
SELECT 
    CASE WHEN IsWeekend = 1 THEN 'Weekend' ELSE 'Weekday' END AS Day_Type,
    AVG(Vehicle_Count) AS Avg_Vehicles,
    AVG(Average_Speed) AS Avg_Speed,
    AVG(CAST(Congestion_Index AS FLOAT)) AS Avg_Congestion
FROM TrafficSensorData
GROUP BY IsWeekend;
GO

-- Query 4 — Accident hotspots by location
SELECT 
    Location,
    COUNT(*) AS Total_Accidents,
    SUM(Casualties) AS Total_Casualties,
    AVG(CAST(Severity_Score AS FLOAT)) AS Avg_Severity,
    SUM(CASE WHEN Accident_Severity = 'Fatal' THEN 1 ELSE 0 END) AS Fatal_Count,
    SUM(CASE WHEN Accident_Severity = 'Severe' THEN 1 ELSE 0 END) AS Severe_Count
FROM AccidentData
GROUP BY Location
ORDER BY Total_Accidents DESC;
GO

-- Query 5 — Accidents by hour (risk hours)
SELECT 
    Hour,
    COUNT(*) AS Total_Accidents,
    AVG(CAST(Severity_Score AS FLOAT)) AS Avg_Severity,
    SUM(Casualties) AS Total_Casualties
FROM AccidentData
GROUP BY Hour
ORDER BY Hour;
GO

-- Query 6 — Weather & road condition impact
SELECT 
    Weather_Condition,
    Road_Condition,
    COUNT(*) AS Total_Accidents,
    AVG(CAST(Severity_Score AS FLOAT)) AS Avg_Severity,
    SUM(Casualties) AS Total_Casualties
FROM AccidentData
GROUP BY Weather_Condition, Road_Condition
ORDER BY Total_Accidents DESC;
GO

-- Query 7 — Vehicle type risk analysis
SELECT 
    Vehicle_Type,
    COUNT(*) AS Total_Accidents,
    AVG(CAST(Severity_Score AS FLOAT)) AS Avg_Severity,
    SUM(Casualties) AS Total_Casualties,
    AVG(CAST(Number_of_Vehicles AS FLOAT)) AS Avg_Vehicles_Involved
FROM AccidentData
GROUP BY Vehicle_Type
ORDER BY Avg_Severity DESC;
GO

-- Query 8 — Monthly accident trend
SELECT 
    Month,
    COUNT(*) AS Total_Accidents,
    SUM(Casualties) AS Total_Casualties,
    AVG(CAST(Severity_Score AS FLOAT)) AS Avg_Severity
FROM AccidentData
GROUP BY Month
ORDER BY Month;
GO

-- Query 9 — Create a Summary View (for Power BI)
CREATE VIEW vw_LocationRiskSummary AS
SELECT 
    a.Location,
    COUNT(*) AS Total_Accidents,
    SUM(a.Casualties) AS Total_Casualties,
    AVG(CAST(a.Severity_Score AS FLOAT)) AS Avg_Severity,
    AVG(CAST(s.Congestion_Index AS FLOAT)) AS Avg_Congestion,
    AVG(s.Average_Speed) AS Avg_Speed,
    AVG(s.Vehicle_Count) AS Avg_Vehicles
FROM AccidentData a
LEFT JOIN TrafficSensorData s ON a.Location = s.Location
GROUP BY a.Location;
GO

-- Preview the view
SELECT * FROM vw_LocationRiskSummary;