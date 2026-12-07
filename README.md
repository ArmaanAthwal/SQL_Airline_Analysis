# ✈️Introduction
Aviation has always been an area of interest of mine, so I wanted to dive deeper by looking at the data behind the airlines. Flight delays and cancellations are common challenges in the airline industry, but how often do they actually occur? What are the biggest factors contributing to these disruptions, and how do airlines compare in terms of reliability?

To explore these questions, I analyzed over 5 million U.S. flight records from the Bureau of Transportation Statistics across 13 airlines, covering the first three quarters of 2026. Using PostgreSQL and Power BI, I built an end-to-end analysis to evaluate airline performance and examine how operations vary across airlines, airports, and months.

Questions I Wanted to Answer:
1. **Overall Performance:** What does overall airline performance look like when examining key KPIs, on-time performance, delays, and cancellations?
2. **Airline Performance:** How do airlines compare in terms of flight volume, average delays, cancellation rates, and delayed records?
3. **Cancellation Analysis:** What are the primary reasons for flight cancellations, and how do cancellation patterns vary across airlines?
4. **Delay Analysis:** What are the main causes of flight delays, how much does each contribute to total delay time, and how do patterns vary across airlines?
5. **Airport Analysis:** Which airports experience the greatest operational disruptions, and how do delays vary among airlines operating at the busiest airports?
6. **Monthly Trends:** How do flight volume, delays, cancellations, and delay causes change throughout the first three quarters of 2026?

Check out the queries: [SQL folder](/SQL/Main_Analysis/)

# The Analysis 

### 1. Overall Performance
Across **5.3 million flight records**, approximately **62% of arrivals were on time or early**, while **38% experienced delays**. The average departure delay was **15.27 minutes**, compared to an average arrival delay of **9.22 minutes**, suggesting that flights recovered some time during their journeys.

Although most flights arrived on time or early, the **median arrival delay of -6 minutes** compared to the positive average of 9.22 minutes points to a **skewed distribution**, where a smaller number of significant delays may have a considerable impact on overall performance. Additionally, approximately **2.05% of records were cancelled**.

An important consideration during this period was **Spirit Airlines' shutdown on May 2, 2026**. Since the dataset covers January through September, Spirit's results represent only the portion of the year when the airline was operating. This is important when interpreting airline-level comparisons, particularly **flight volume and overall performance**.

### 2. Airline Performance
- **Flight Volume:** Southwest Airlines led in flight volume with **over 1 million flight records**, accounting for approximately **19.6% of the dataset**. The five largest operating carriers collectively accounted for approximately **72.6% of recorded operations**.
- **Operational Reliability:** Delta and Alaska demonstrated strong operational performance, maintaining **average arrival delays below five minutes**. Southwest maintained a **cancellation rate of just 0.96%** despite having the highest flight volume and second-highest delayed rate.
- **Delay and Cancellation Patterns:** Spirit Airlines recorded the **highest cancellation rate (7.47%), delayed rate (49.45%), and average arrival delay (19.46 minutes)**. The airline **ceased operations on May 2, 2026**, following financial difficulties and unsuccessful restructuring efforts, explaining its significantly lower flight volume.
- **External Disruptions:** **Winter Storm Fern** caused over **11,400 flight cancellations nationwide on January 25, 2026**, significantly affecting major airline hubs. American Airlines reported disruptions across five of its nine hubs, providing additional context for its relatively high average delays and cancellation rate.
- **Regional Airline Performance:** PSA and Republic recorded relatively high **cancellation rates of 5.66% and 5.06%**, respectively. Differences in operating models, route networks, and dependencies on larger airline partners are important considerations when comparing regional and mainline carriers.

### 3. Cancellation Analysis
- **Weather-Related Disruptions:** Weather was the leading cause of flight cancellations, accounting for **71,167 cancellations (65.42%)**. This highlights the airline industry's exposure to external conditions and the importance of operational contingency planning.
- **Impact of Winter Storm Fern:** American Airlines recorded **15,912 weather-related cancellations**, representing approximately **87.4% of its total cancellations**. In January 2026, Winter Storm Fern significantly disrupted five of American's nine hubs, particularly Dallas Fort Worth (DFW) and Charlotte (CLT). The storm also provides relevant context for the high proportion of weather-related cancellations experienced by regional carriers such as PSA and Envoy.
- **Carrier-Controlled Cancellations:** Carrier-related issues accounted for **23,172 cancellations (21.30%)**. Delta Air Lines contributed approximately **31.4% of all carrier-related cancellations**, with internal operational issues exceeding weather as its leading cancellation category. These disruptions represent potential opportunities for improvement through maintenance planning, crew scheduling, and resource management.
- **Airspace and Airport Restrictions:** National Airspace System (NAS) issues accounted for **14,374 cancellations (13.21%)**, with Republic Airways and JetBlue collectively contributing approximately **48.4%** of these cancellations. FAA ground stops, airport congestion, and air traffic restrictions throughout 2026 provide additional context for these disruptions.
- **Security-Related Cancellations:** Security was the least significant reported cause, accounting for only **76 cancellations (0.07%)**, having minimal impact on overall cancellation performance.

### 4. Delay Analysis

- **Primary Causes of Delays:** Across approximately **89.6 million reported delay minutes**, late-arriving aircraft accounted for the largest share at **40.13%**, followed by carrier-related issues at **32.55%**. Together, these categories accounted for **72.68% of total delay minutes**, highlighting the importance of aircraft scheduling, turnaround efficiency, and operational recovery.
- **Cascading Delays:** American and Southwest collectively accounted for approximately **41.9% of all late-aircraft delay minutes**. With aircraft operating multiple flights throughout the day, disruptions from earlier flights can carry over into subsequent departures, creating a ripple effect across airline networks.
- **Carrier-Related Delays:** SkyWest recorded the highest number of carrier-related delay minutes at **5.52 million**, closely followed by American at **5.50 million**. These delays represent potential opportunities for improvement through maintenance planning, crew scheduling, and aircraft servicing.
- **Airspace and Airport Congestion:** National Airspace System (NAS) issues accounted for **20.92% of total delay minutes**, with United recording the highest contribution at approximately **3.5 million minutes**. In April 2026, the FAA announced restrictions at Chicago O'Hare, limiting daily operations to **2,708 flights** to address overscheduling and airport capacity concerns. Air traffic controller shortages and severe weather also disrupted major Northeast airports in July 2026.
- **Operational Recovery:** Southwest recorded the largest reduction between delayed departures and delayed arrivals, decreasing from **56.68% to 44.49%**, a difference of **12.19 percentage points**. This suggests that schedule flexibility and time recovered during flights may play an important role in reducing arrival delays.

### 5. Airport Analysis

- **Airport Traffic and Congestion:** Chicago O'Hare (ORD) recorded the highest flight traffic within the dataset, with **541,150 combined departures and arrivals**, followed by Denver (DEN), Atlanta (ATL), and Dallas Fort Worth (DFW). However, higher traffic volume did not consistently translate into higher delay rates.
- **Chicago O'Hare Capacity Restrictions:** ORD recorded the highest arrival delay rate at **41.33%**, along with approximately **230,000 delayed operations**. In April 2026, the FAA announced scheduling restrictions limiting daily operations to **2,708 flights** due to airport construction, capacity limitations, and competitive expansion between United and American Airlines. These restrictions took effect on June 2, 2026, and were subsequently extended through October 2027.
- **Airport-Specific Airline Performance:** United recorded an arrival delay rate of **44.08% at ORD**, compared to **30.32% at DEN**. Similarly, American recorded an arrival delay rate of **39.63% at ORD**, compared to **29.47% at CLT**. These differences highlight the importance of evaluating airline performance at individual airports rather than relying solely on nationwide averages.
- **Southwest's Departure Delays:** Southwest consistently experienced high departure delay rates across major airports, including **68.80% at DEN, 62.20% at PHX, and 61.58% at LAS**. The consistency of these patterns across multiple airports suggests that network-wide scheduling, aircraft turnaround times, and operational efficiency are areas worth investigating.
- **Atlanta's Operational Performance:** Despite being the third-busiest airport in the dataset, ATL recorded the **lowest arrival delay rate at 30.40%**. Delta accounted for approximately **76.8% of recorded airport traffic** while maintaining an arrival delay rate of just **25.97%**, demonstrating that high operational volume can coexist with relatively strong reliability.
- **Departure vs. Arrival Performance:** Las Vegas (LAS) recorded the highest departure delay rate at **48.63%**, despite ranking eighth in flight traffic. Dallas Fort Worth (DFW) recorded a departure delay rate of **45.81%**, compared to an arrival delay rate of **33.91%**, further highlighting differences between departure and arrival performance across airport networks.

### 6. Monthly Trends

- **Winter Weather Disruptions:** January recorded the highest cancellation rate at **4.71%**, with **25,635 cancellations**, accounting for approximately 23.6% of all cancellations across the nine-month period. Winter Storm Fern caused widespread disruptions in late January, while a Northeast blizzard in February further impacted airline operations.
- **Spring Travel Disruptions:** Between February and March, flight volume increased by **18.8%**, while average arrival delays increased from **4.26 to 10.55 minutes**. The spring break travel period and severe storms on March 15 and 16 provide relevant context for the increase in operational disruptions.
- **Peak Summer Travel:** July recorded the highest flight volume with **631,970 flight records**, along with the highest average departure delay of **21.42 minutes** and average arrival delay of **15.60 minutes**. Increased summer travel demand, Independence Day travel, thunderstorms, and airport congestion are potential contributing factors.
- **Disproportionate Growth in Delays:** Between April and July, flight volume increased by only **5.7%**, while average departure delays increased by **100%**. Late-aircraft delay minutes increased by approximately **79%**, highlighting how relatively small increases in flight volume can coincide with significantly greater operational disruptions.
- **Airspace and Operational Challenges:** Late-aircraft and carrier-related delays peaked in July at **5.75 million and 4.35 million minutes**, respectively. National Airspace System (NAS) delays peaked in August at approximately **2.91 million minutes**, highlighting continued airspace and airport capacity challenges throughout the summer.
- **Post-Summer Recovery:** September recorded the lowest cancellation rate at **0.85%**. Compared to July, average arrival delays decreased by approximately **46.4%**, while total cancellations decreased by **70.6%**, coinciding with the conclusion of the peak summer travel season.
- **Seasonal Operational Planning:** The findings highlight distinct seasonal challenges, with winter months experiencing greater cancellation risks and summer months experiencing more significant delays. These patterns emphasize the importance of seasonal resource allocation, aircraft scheduling, staffing, and operational contingency planning.

# Conclusion
Through the analysis of approximately **5.3 million flight records across 13 airlines**, this project identified key factors influencing airline reliability and operational performance. Delta, Alaska, and United demonstrated strong overall reliability, while Southwest and Allegiant maintained low cancellation rates despite experiencing frequent or lengthy delays.

Late-arriving aircraft and carrier-related issues accounted for **72.68% of reported delay minutes**, while weather accounted for **65.42% of cancellations**. Additionally, higher flight volume did not necessarily translate into poorer performance, with reliability varying considerably across airlines, airports, and months.
