---------- Total delay by cause ----------
SELECT
    SUM(carrier_delay) AS carrier_delay_minutes,
    SUM(weather_delay) AS weather_delay_minutes,
    SUM(nas_delay) AS nas_delay_minutes,
    SUM(security_delay) AS security_delay_minutes,
    SUM(late_aircraft_delay) AS late_aircraft_delay_minutes
FROM airline_dim;

    
---------- Delay causes as percentages ----------
SELECT
    delay_cause,
    total_delay_minutes,
    ROUND(
            100.0 * total_delay_minutes
                / SUM(total_delay_minutes) OVER (),
            2
    ) AS percentage_of_total_delay
FROM (
         SELECT
             'Carrier' AS delay_cause,
             SUM(carrier_delay) AS total_delay_minutes
         FROM airline_dim

         UNION ALL

         SELECT
             'Weather',
             SUM(weather_delay)
         FROM airline_dim

         UNION ALL

         SELECT
             'NAS',
             SUM(nas_delay)
         FROM airline_dim

         UNION ALL

         SELECT
             'Security',
             SUM(security_delay)
         FROM airline_dim

         UNION ALL

         SELECT
             'Late Aircraft',
             SUM(late_aircraft_delay)
         FROM airline_dim
     ) AS delay_summary
ORDER BY total_delay_minutes DESC;

    
---------- Delay causes by airline ----------
SELECT
    airline_name,
    SUM(carrier_delay) AS carrier_delay_minutes,
    SUM(weather_delay) AS weather_delay_minutes,
    SUM(nas_delay) AS nas_delay_minutes,
    SUM(security_delay) AS security_delay_minutes,
    SUM(late_aircraft_delay) AS late_aircraft_delay_minutes
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY
    SUM(
        carrier_delay +
        weather_delay +
        nas_delay +
        security_delay +
        late_aircraft_delay
    ) DESC;

    
---------- Total delay minutes by airline ----------
SELECT
    airline_name,
    SUM(
            COALESCE(carrier_delay, 0) +
            COALESCE(weather_delay, 0) +
            COALESCE(nas_delay, 0) +
            COALESCE(security_delay, 0) +
            COALESCE(late_aircraft_delay, 0)
    ) AS total_delay_minutes
FROM airline_dim a
         JOIN carrier_lookup c
              ON a.op_unique_carrier = c.op_unique_carrier
GROUP BY airline_name
ORDER BY total_delay_minutes DESC;


---------- Early, on-time, and delayed flights by airlines ----------
SELECT
    airline_name,
    COUNT(*) AS total_flights,

    -- Departure counts
    COUNT(*) FILTER (WHERE dep_delay < 0) AS early_departures,
    COUNT(*) FILTER (WHERE dep_delay = 0) AS on_time_departures,
    COUNT(*) FILTER (WHERE dep_delay > 0) AS delayed_departures,

    -- Departure percentages
    ROUND(
            COUNT(*) FILTER (WHERE ad.dep_delay < 0) * 100.0
            / COUNT(*), 2
    ) AS early_departure_pct,
    ROUND(
            COUNT(*) FILTER (WHERE ad.dep_delay = 0) * 100.0
            / COUNT(*), 2
    ) AS on_time_departure_pct,
    ROUND(
            COUNT(*) FILTER (WHERE ad.dep_delay > 0) * 100.0
            / COUNT(*), 2
    ) AS delayed_departure_pct,

    -- Arrival counts
    COUNT(*) FILTER (WHERE arr_delay < 0) AS early_arrivals,
    COUNT(*) FILTER (WHERE arr_delay = 0) AS on_time_arrivals,
    COUNT(*) FILTER (WHERE arr_delay > 0) AS delayed_arrivals,

    -- Arrival percentages
    ROUND(
            COUNT(*) FILTER (WHERE arr_delay < 0) * 100.0
            / COUNT(*), 2
    ) AS early_arrival_pct,
    ROUND(
            COUNT(*) FILTER (WHERE arr_delay = 0) * 100.0
            / COUNT(*), 2
    ) AS on_time_arrival_pct,
    ROUND(
            COUNT(*) FILTER (WHERE arr_delay > 0) * 100.0
            / COUNT(*), 2
    ) AS delayed_arrival_pct

FROM airline_dim ad
         JOIN carrier_lookup cl
              ON ad.op_unique_carrier = cl.op_unique_carrier

WHERE cancelled = 0
GROUP BY airline_name
ORDER BY total_flights DESC;