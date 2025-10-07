use ecom_ad_insights;
-- Dimension tables
CREATE TABLE dim_campaign (
    campaign_name_id VARCHAR(10) PRIMARY KEY,
    campaign_name VARCHAR(255)
);

CREATE TABLE dim_ad_type (
    ad_type_id VARCHAR(10) PRIMARY KEY,
    ad_type VARCHAR(50)
);

CREATE TABLE dim_placement_type (
    placement_type_id VARCHAR(10) PRIMARY KEY,
    placement_type VARCHAR(50)
);

CREATE TABLE dim_channel (
    channel_id VARCHAR(10) PRIMARY KEY,
    channel VARCHAR(50)
);

CREATE TABLE dim_match_type (
    match_type_id VARCHAR(10) PRIMARY KEY,
    match_type VARCHAR(50)
);

CREATE TABLE dim_keyword (
    keyword_id VARCHAR(10) PRIMARY KEY,
    keyword VARCHAR(255)
);

CREATE TABLE dim_region (
    region_id VARCHAR(10) PRIMARY KEY,
    region VARCHAR(50)
);

CREATE TABLE dim_customer_type (
    customer_type_id VARCHAR(10) PRIMARY KEY,
    customer_type VARCHAR(50)
);

CREATE TABLE dim_date (
    campaign_id INT PRIMARY KEY ,
    date Datetime
);

-- Fact table
drop table fact_ad_performance;
CREATE TABLE fact_ad_performance (
    campaign_id INT PRIMARY KEY,
    campaign_name_id VARCHAR(10),
    ad_type_id VARCHAR(10),
    placement_type_id VARCHAR(10),
    channel_id VARCHAR(10),
    keyword_id VARCHAR(10),
    match_type_id VARCHAR(10),
    region_id VARCHAR(10),
    customer_type_id VARCHAR(10),
    hour_of_day INT,
    impressions INT,
    clicks INT,
    orders INT,
    units_sold INT,
    ad_spend FLOAT,
    sales FLOAT,
    budget_utilization FLOAT,
    ctr FLOAT,
    conversion_rate FLOAT,
    acos FLOAT,
    roas FLOAT,
    FOREIGN KEY (campaign_name_id) REFERENCES dim_campaign(campaign_name_id),
    FOREIGN KEY (ad_type_id) REFERENCES dim_ad_type(ad_type_id),
    FOREIGN KEY (placement_type_id) REFERENCES dim_placement_type(placement_type_id),
    FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id),
    FOREIGN KEY (match_type_id) REFERENCES dim_match_type(match_type_id),
    FOREIGN KEY (keyword_id) REFERENCES dim_keyword(keyword_id),
    FOREIGN KEY (region_id) REFERENCES dim_region(region_id),
    FOREIGN KEY (customer_type_id) REFERENCES dim_customer_type(customer_type_id),
    FOREIGN KEY (campaign_id) REFERENCES dim_date(campaign_id)
);



