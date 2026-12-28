
use olist;
select * from olist_orders_dataset limit 5;
select * from olist_orders_dataset;

select * from `olist reviews cleaned dataset`;

--- inner join between orders dataset table and reviews dataset table

select o.order_id ,r.review_score from olist_orders_dataset o 
inner join `olist reviews cleaned dataset` r 
on o.order_id=r.order_id limit 10;

-- grouping by values 
select 
case 
WHEN DATEDIFF(o.order_delivered_customer_date,o.order_estimated_delivery_date)<=0 THEN 'on time'
WHEN DATEDIFF(o.order_delivered_customer_date,o.order_estimated_delivery_date)<=3 THEN '1-3 days'
WHEN DATEDIFF(o.order_delivered_customer_date,o.order_estimated_delivery_date)<=7 THEN '4-7 days'
ELSE '8+DAYS'
END AS delay_group,
COUNT(*) AS orders,
ROUND(AVG(r.review_score),2) AS avg_score
FROM olist_orders_dataset o
INNER JOIN `olist reviews cleaned dataset` r 
ON o.order_id=r.order_id
where o.order_status='delivered'AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delay_group;









 
 
