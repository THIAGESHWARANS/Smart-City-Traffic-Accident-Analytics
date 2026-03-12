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

SELECT COUNT(*) FROM TrafficSensorData;
SELECT COUNT(*) FROM AccidentData;
SELECT TOP 5 * FROM TrafficSensorData;
SELECT TOP 5 * FROM AccidentData;