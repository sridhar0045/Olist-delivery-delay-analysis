# Olist-delivery-delay-analysis
excel analysis of how delivery delays affect customer review scores in olist orders
PROBLEM: 
do late deliveries lead to lower customers review scores ?
KEY INSIGHTS:
1.on time orders average a review score of 4.29. scores fall as delays grow : 3.72 for 1 to 3 days late,2.29 for 4 to 7 days late, and 1.72 for 8+days .
2. most customers ordered only once ,so we cannot conclude that late delivery reduced repeat orders .we can conclude that delays lower review scores
3. late orders get lower reviews, so first identify orders likely to be late and prioritize them

SQL VALIDATION
I repeated the analysis in MY SQL using INNER JOIN,CASE and GROUP BY. on-time orders scored 4.29 and 8 plus days scored 1.71,matching excel. small differences in middle groups comes from DATEDIFF ignoring time 
