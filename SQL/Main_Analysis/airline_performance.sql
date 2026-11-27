---------- Flight records by airline ----------
SELECT
    airline_name,
    COUNT(*) AS total_flight_records
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY total_flight_records DESC;

---------- Average delays by airline ----------
SELECT
    airline_name,
    ROUND(AVG(dep_delay), 2) AS avg_departure_delay,
    ROUND(AVG(arr_delay), 2) AS avg_arrival_delay,
    count(*) AS total_flights
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY total_flights desc;


---------- Cancellation rate by airline ----------
SELECT
    airline_name,
    COUNT(*) AS record_count,
    SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
             AS cancelled_records,
    ROUND(
            100.0 * SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS cancellation_rate
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY cancellation_rate DESC;

    
---------- Delayed record rate by airline ----------
SELECT
    airline_name,
    COUNT(*) AS record_count,
    SUM(CASE WHEN arr_delay > 0 THEN 1 ELSE 0 END)
             AS delayed_records,
    ROUND(
            100.0 * SUM(CASE WHEN arr_delay > 0 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS delayed_rate
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
WHERE arr_delay IS NOT NULL
GROUP BY airline_name
ORDER BY delayed_rate DESC;
---------- Overall airline comparison ----------
SELECT
    airline_name,
    COUNT(*) AS record_count,
    ROUND(AVG(dep_delay), 2) AS avg_departure_delay,
    ROUND(AVG(arr_delay), 2) AS avg_arrival_delay,
    ROUND(
            100.0 * SUM(CASE WHEN arr_delay > 0 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS delayed_rate,
    ROUND(
            100.0 * SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS cancellation_rate
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY record_count DESC;