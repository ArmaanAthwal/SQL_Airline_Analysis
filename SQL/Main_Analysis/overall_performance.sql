        ---------- Overall KPIs ----------
SELECT
    COUNT(*) AS total_records,
    ROUND(AVG(dep_delay), 2) AS avg_departure_delay,
    ROUND(AVG(arr_delay), 2) AS avg_arrival_delay,
    SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END) AS cancelled_records,
    ROUND(
            100.0 * SUM(CASE WHEN cancelled = 1 THEN 1 ELSE 0 END)
                / COUNT(*),
            2
    ) AS cancellation_rate
FROM airline_dim;


        ---------- On-time vs delayed ----------
SELECT
    CASE
        WHEN arr_delay > 0 THEN 'Delayed'
        ELSE 'On Time / Early'
        END AS arrival_status,
    COUNT(*) AS record_count,
    ROUND(
            100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
            2
    ) AS percentage
FROM airline_dim
WHERE arr_delay IS NOT NULL
GROUP BY arrival_status
ORDER BY record_count DESC;

        ---------- Total delay minutes ----------
SELECT
    SUM(CASE WHEN dep_delay > 0 THEN dep_delay ELSE 0 END)
        AS total_departure_delay_minutes,
    SUM(CASE WHEN arr_delay > 0 THEN arr_delay ELSE 0 END)
        AS total_arrival_delay_minutes
FROM airline_dim;

        ---------- Overall delay distribution ----------
SELECT
    MIN(arr_delay) AS min_arrival_delay,
    ROUND(AVG(arr_delay), 2) AS avg_arrival_delay,
    PERCENTILE_CONT(0.50)
    WITHIN GROUP (ORDER BY arr_delay) AS median_arrival_delay,
    MAX(arr_delay) AS max_arrival_delay
FROM airline_dim
WHERE arr_delay IS NOT NULL;