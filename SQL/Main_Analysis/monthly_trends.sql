---------- Flight records by month ----------
SELECT
    month,
    COUNT(*) AS record_count
FROM airline_dim
GROUP BY month
ORDER BY month;

    
---------- Monthly delay performance (minutes) ----------
SELECT
    month,
    ROUND(AVG(dep_delay), 2) AS avg_departure_delay,
    ROUND(AVG(arr_delay), 2) AS avg_arrival_delay
FROM airline_dim
GROUP BY month
ORDER BY month;


---------- Monthly cancellation rate ----------
SELECT
    month,
    COUNT(*) AS total_records,
    SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
             AS cancelled_records,
    ROUND(
            100.0 * SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS cancellation_rate
FROM airline_dim
GROUP BY month
ORDER BY month;    


---------- Monthly delay causes (minutes) ----------
SELECT
    month,
    SUM(carrier_delay) AS carrier_delay,
    SUM(weather_delay) AS weather_delay,
    SUM(nas_delay) AS nas_delay,
    SUM(security_delay) AS security_delay,
    SUM(late_aircraft_delay) AS late_aircraft_delay
FROM airline_dim
GROUP BY month
ORDER BY month;