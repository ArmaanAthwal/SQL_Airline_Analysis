---------- Delays of departures and arrivals based on airlines and specific airport ----------
SELECT
    airline_name,
    'ORD' as airport,
    
    -- Flights departing
    COUNT(CASE WHEN origin = 'ORD' THEN 1 END) AS total_flights_departing,
    COUNT(CASE WHEN origin = 'ORD' AND dep_delay > 0 THEN 1 END) AS late_departures,

    -- Flights arriving
    COUNT(CASE WHEN dest = 'ORD' THEN 1 END) AS total_flights_arriving,
    COUNT(CASE WHEN dest = 'ORD' AND arr_delay > 0 THEN 1 END) AS late_arrivals

FROM airline_dim ad
         JOIN carrier_lookup al
              ON ad.op_unique_carrier = al.op_unique_carrier

WHERE origin = 'ORD'
   OR dest = 'ORD'

GROUP BY airline_name
ORDER BY total_flights_departing DESC;


---------- Airline delays of top 10 airports based on total traffic ----------
WITH top_airports AS (
    SELECT
        airport,
        SUM(total_departing + total_arriving) AS total_traffic
    FROM (
             SELECT
                 origin AS airport,
                 COUNT(*) AS total_departing,
                 0 AS total_arriving
             FROM airline_dim
             WHERE cancelled = 0
             GROUP BY origin

             UNION ALL

             SELECT
                 dest AS airport,
                 0 AS total_departing,
                 COUNT(*) AS total_arriving
             FROM airline_dim
             WHERE cancelled = 0
             GROUP BY dest
         ) AS airport_traffic
    GROUP BY airport
    ORDER BY total_traffic DESC
    LIMIT 10
),

     airport_stats AS (
         -- Departures
         SELECT
             ad.origin AS airport,
             cl.airline_name,
             COUNT(*) AS total_departing,
             COUNT(*) FILTER (WHERE ad.dep_delay > 0) AS late_departures,
             0 AS total_arriving,
             0 AS late_arrivals
         FROM airline_dim ad
                  JOIN carrier_lookup cl
                       ON ad.op_unique_carrier = cl.op_unique_carrier
         WHERE ad.cancelled = 0
         GROUP BY ad.origin, cl.airline_name

         UNION ALL

         -- Arrivals
         SELECT
             ad.dest AS airport,
             cl.airline_name,
             0 AS total_departing,
             0 AS late_departures,
             COUNT(*) AS total_arriving,
             COUNT(*) FILTER (WHERE ad.arr_delay > 0) AS late_arrivals
         FROM airline_dim ad
                  JOIN carrier_lookup cl
                       ON ad.op_unique_carrier = cl.op_unique_carrier
         WHERE ad.cancelled = 0
         GROUP BY ad.dest, cl.airline_name
     )

SELECT
    ast.airport,
    ast.airline_name,
    SUM(ast.total_departing) AS total_departing,
    SUM(ast.late_departures) AS late_departures,
    SUM(ast.total_arriving) AS total_arriving,
    SUM(ast.late_arrivals) AS late_arrivals,
    SUM(ast.total_departing + ast.total_arriving) AS total_traffic

FROM airport_stats ast
         JOIN top_airports ta
              ON ast.airport = ta.airport

GROUP BY
    ast.airport,
    ast.airline_name,
    ta.total_traffic

ORDER BY
    ta.total_traffic DESC,
    total_traffic DESC;