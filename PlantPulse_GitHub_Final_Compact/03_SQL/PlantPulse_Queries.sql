-- SQLite 3.35+ with math functions. All data simulated.

-- 01_Machine_Energy
SELECT Machine_ID, ROUND(SUM(Energy_kWh),2) AS Energy_kWh, ROUND(SUM(Energy_Cost_INR),2) AS Energy_Cost_INR FROM Plant_Logs GROUP BY Machine_ID;

-- 02_Power_Factor
SELECT Machine_ID, ROUND(SUM(Active_Power_kW)/NULLIF(SQRT(POWER(SUM(Active_Power_kW),2)+POWER(SUM(Reactive_Power_kVAR),2)),0),4) AS Aggregate_PF FROM Plant_Logs GROUP BY Machine_ID;

-- 03_SEC
SELECT l.Machine_ID,m.Output_Unit,ROUND(SUM(l.Energy_kWh)/NULLIF(SUM(l.Good_Units),0),4) AS kWh_per_good_output FROM Plant_Logs l JOIN Machine_Master m USING(Machine_ID) WHERE m.OEE_Eligible=1 GROUP BY l.Machine_ID,m.Output_Unit;

-- 04_Peak_Demand
WITH hourly AS (SELECT Date,Hour,SUM(Active_Power_kW) AS P,SUM(Reactive_Power_kVAR) AS Q FROM Plant_Logs GROUP BY Date,Hour) SELECT Date,Hour,ROUND(SQRT(P*P+Q*Q),2) AS Coincident_kVA FROM hourly ORDER BY Coincident_kVA DESC LIMIT 10;

-- 05_Shift_OEE
SELECT Shift,SUM(Operating_Mins)*1.0/NULLIF(SUM(Planned_Mins),0) AS Availability, SUM(Ideal_Total_Mins)*1.0/NULLIF(SUM(Operating_Mins),0) AS Performance, SUM(Ideal_Good_Mins)*1.0/NULLIF(SUM(Ideal_Total_Mins),0) AS Quality, SUM(Ideal_Good_Mins)*1.0/NULLIF(SUM(Planned_Mins),0) AS OEE FROM Plant_Logs WHERE Ideal_Total_Mins IS NOT NULL GROUP BY Shift;

-- 06_Machine_OEE
SELECT Machine_ID,SUM(Operating_Mins)*1.0/NULLIF(SUM(Planned_Mins),0) AS Availability, SUM(Ideal_Total_Mins)*1.0/NULLIF(SUM(Operating_Mins),0) AS Performance, SUM(Ideal_Good_Mins)*1.0/NULLIF(SUM(Ideal_Total_Mins),0) AS Quality, SUM(Ideal_Good_Mins)*1.0/NULLIF(SUM(Planned_Mins),0) AS OEE FROM Plant_Logs WHERE Ideal_Total_Mins IS NOT NULL GROUP BY Machine_ID;

-- 07_Pareto
WITH causes AS (SELECT Reason,COUNT(*) AS Events,SUM(Repair_Mins) AS Minutes FROM Failure_Events GROUP BY Reason) SELECT *,SUM(Minutes) OVER(ORDER BY Minutes DESC,Reason ROWS UNBOUNDED PRECEDING)*1.0/SUM(Minutes) OVER() AS Cumulative_Pct FROM causes ORDER BY Minutes DESC,Reason;

-- 08_Quality_Loss
SELECT Machine_ID,SUM(Actual_Units) AS Actual_Units,SUM(Defective_Units) AS Defects,SUM(Defective_Units)*1.0/NULLIF(SUM(Actual_Units),0) AS Defect_Rate, ROUND(SUM(Planned_Mins-Ideal_Good_Mins),2) AS Lost_Ideal_Mins FROM Plant_Logs WHERE Ideal_Total_Mins IS NOT NULL GROUP BY Machine_ID;

-- 09_MTBF
SELECT Machine_ID, SUM(Operating_Mins)/60.0/NULLIF(SUM(Repair_Starts),0) AS MTBF_hours, SUM(Repair_Starts) AS Failures FROM Plant_Logs GROUP BY Machine_ID;

-- 10_MTTR
SELECT Machine_ID, AVG(Repair_Mins) AS MTTR_mins FROM Failure_Events GROUP BY Machine_ID;

-- 11_Condition_Alerts
SELECT Machine_ID,SUM(Temp_Alert) AS Temp_Alerts,SUM(Vibration_Alert) AS Vibration_Alerts FROM Plant_Logs GROUP BY Machine_ID;

-- 12_Daily_Energy
SELECT Date,Shift,ROUND(SUM(Energy_kWh),2) AS Energy_kWh,ROUND(SUM(Active_Power_kW)/NULLIF(SQRT(POWER(SUM(Active_Power_kW),2)+POWER(SUM(Reactive_Power_kVAR),2)),0),4) AS Aggregate_PF,ROUND(SUM(Energy_Cost_INR),2) AS Energy_Cost_INR FROM Plant_Logs GROUP BY Date,Shift ORDER BY Date,Shift;
