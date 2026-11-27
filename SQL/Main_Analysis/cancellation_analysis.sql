---------- Overall cancellation reasons ----------
SELECT
    cancellation_reason,
    COUNT(*) AS cancellation_count
FROM airline_dim a
         JOIN cancellation_reason_lookup cr
              ON a.cancellation_code = cr.cancellation_code
WHERE cancelled = 1
GROUP BY cancellation_reason
ORDER BY cancellation_count DESC;


---------- Percentage of cancellations by reason ----------
SELECT
    cancellation_reason,
    COUNT(*) AS cancellation_count,
    ROUND(
            100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
            2
    ) AS percentage_of_cancellations
FROM airline_dim a
         JOIN cancellation_reason_lookup cr
              ON a.cancellation_code = cr.cancellation_code
WHERE a.cancelled = 1
GROUP BY cancellation_reason
ORDER BY cancellation_count DESC;
    
    
---------- Cancellation rate by airline ----------
SELECT
    airline_name,
    COUNT(*) AS total_records,
    SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
             AS cancellations,
    ROUND(
            100.0 * SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS cancellation_rate
FROM airline_dim a
         JOIN carrier_lookup cr
              ON a.op_unique_carrier = cr.op_unique_carrier
GROUP BY airline_name
ORDER BY cancellation_rate DESC;
    
    
---------- Cancellation reasons by airline ----------
SELECT
    airline_name,
    cancellation_reason,
    COUNT(*) AS cancellation_count
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
         JOIN cancellation_reason_lookup cr
              ON a.cancellation_code = cr.cancellation_code
WHERE a.cancelled = 1
GROUP BY
    airline_name,
    cancellation_reason
ORDER BY
    airline_name,
    cancellation_count DESC;