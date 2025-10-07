-- SQl analysis 

-- Which campaigns generated the highest sales? 
Select 
	c.campaign_name,round(sum(sales)) as total_sales
from 
	fact_ad_performance as f
join 
	dim_campaign as c
on 
	f.campaign_name_id = c.campaign_name_id
group by 
	c.campaign_name
Order by 
	total_sales desc ;
    
-- Which keywords drove the most orders and revenue?
Select * from fact_ad_performance;

Select 
	k.keyword,
    sum(f.orders) as total_orders,
    Round(sum(f.sales)) as revenue
from 
	fact_ad_performance as f
join 
	dim_keyword k
on 
	k.keyword_id = f.keyword_id
group by 
	keyword
Order by 
	revenue desc;
    
-- What are the top 10 keywords with the highest CTR but lowest conversion rate?
Select 
	k.keyword,
    sum(f.ctr) as avg_ctr,
    Round(avg(f.conversion_rate)) as avg_conversion_rate
from 
	fact_ad_performance as f
join 
	dim_keyword k
on 
	k.keyword_id = f.keyword_id
group by 
	keyword
ORDER BY avg_ctr DESc;

-- Conversion Performance by Placement Type
SELECT 
    p.placement_type,
    ROUND(AVG(f.conversion_rate), 4) AS avg_conversion_rate,
    ROUND(SUM(f.sales), 2) AS total_sales
FROM fact_ad_performance f
JOIN dim_placement_type p ON f.placement_type_id = p.placement_type_id
GROUP BY p.placement_type
ORDER BY avg_conversion_rate DESC;

-- Regional Performance: Sales vs Ad Spend
SELECT 
    r.region,
    SUM(f.sales) AS total_sales,
    SUM(f.ad_spend) AS total_ad_spend,
    ROUND(SUM(f.sales) / NULLIF(SUM(f.ad_spend), 0), 2) AS roas
FROM fact_ad_performance f
JOIN dim_region r ON f.region_id = r.region_id
GROUP BY r.region
ORDER BY total_sales DESC;

-- New vs Repeat Customers – Conversion & ROI
SELECT 
    c.customer_type,
    ROUND(AVG(f.conversion_rate), 4) AS avg_conversion,
    ROUND(SUM(f.sales) / NULLIF(SUM(f.ad_spend), 0), 2) AS roas
FROM fact_ad_performance f
JOIN dim_customer_type c ON f.customer_type_id = c.customer_type_id
GROUP BY c.customer_type;

-- Best Region + Channel Combo (Lowest ACOS)
SELECT 
    r.region,
    ch.channel,
    ROUND(AVG(f.acos), 3) AS avg_acos
FROM fact_ad_performance f
JOIN dim_region r ON f.region_id = r.region_id
JOIN dim_channel ch ON f.channel_id = ch.channel_id
GROUP BY r.region, ch.channel
ORDER BY avg_acos ASC
LIMIT 10;

-- Hourly CTR & Conversion Trends
SELECT 
    hour_of_day,
    ROUND(AVG(f.ctr), 3) AS avg_ctr,
    ROUND(AVG(f.conversion_rate), 3) AS avg_conversion_rate
FROM fact_ad_performance f
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- Keyword Match Type Performance
SELECT 
    m.match_type,
    ROUND(SUM(f.sales), 2) AS total_sales,
    ROUND(SUM(f.ad_spend), 2) AS total_spend,
    ROUND(SUM(f.sales) / NULLIF(SUM(f.ad_spend), 0), 2) AS roas
FROM fact_ad_performance f
JOIN dim_match_type m ON f.match_type_id = m.match_type_id
GROUP BY m.match_type
ORDER BY roas DESC;


-- Detect Campaign Performance Anomalies (CTR/Sales Drop)
SELECT 
    c.campaign_name,
    d.date,
    Round(SUM(f.sales)) AS daily_sales,
    ROUND(AVG(f.ctr), 4) AS avg_ctr
FROM fact_ad_performance f
JOIN dim_campaign c ON f.campaign_name_id = c.campaign_name_id
JOIN dim_date d ON f.campaign_id = d.campaign_id
GROUP BY c.campaign_name, d.date
HAVING daily_sales < (SELECT AVG(sales) * 0.5 FROM fact_ad_performance)
ORDER BY daily_sales ASC;



	


