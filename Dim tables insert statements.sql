-- dim capaign table insert statements
TRUNCATE dim_campaign;
Truncate dim_ad_type;
Truncate dim_channel;
Truncate dim_match_type;
Truncate dim_keyword;
TRUNCATE dim_region;
TRUNCATE dim_customer_type;
Truncate dim_placement_type;
INSERT INTO dim_campaign (`campaign_name_id`, `campaign_name`) VALUES ('CID001', 'Winter_Sale');
INSERT INTO dim_campaign (`campaign_name_id`, `campaign_name`) VALUES ('CID002', 'CartRecovery');
INSERT INTO dim_campaign (`campaign_name_id`, `campaign_name`) VALUES ('CID003', 'Summer_Fest');
INSERT INTO dim_campaign (`campaign_name_id`, `campaign_name`) VALUES ('CID004', 'PrimeDay_Deals');
INSERT INTO dim_campaign (`campaign_name_id`, `campaign_name`) VALUES ('CID005', 'Diwali_Blast');
Select * from dim_campaign;

-- dim_ad_type insert statemnts 
INSERT INTO dim_ad_type (`ad_type_id`, `ad_type`) VALUES ('ad01', 'DSP');
INSERT INTO dim_ad_type (`ad_type_id`, `ad_type`) VALUES ('ad02', 'Sponsored Product');
INSERT INTO dim_ad_type (`ad_type_id`, `ad_type`) VALUES ('ad03', 'Sponsored Brand');
Select * from dim_ad_type;

-- dim_placement_type table
INSERT INTO dim_placement_type (`placement_type_id`, `placement_type`) VALUES ('p1', 'Product Page');
INSERT INTO dim_placement_type (`placement_type_id`, `placement_type`) VALUES ('p2', 'Top of Search');
INSERT INTO dim_placement_type (`placement_type_id`, `placement_type`) VALUES ('p3', 'Rest of Search');
Select * from dim_placement_type;

-- dim_channel table 

INSERT INTO dim_channel (`channel_id`, `channel`) VALUES ('c1', 'AMC');
INSERT INTO dim_channel (`channel_id`, `channel`) VALUES ('c2', 'AMS');
INSERT INTO dim_channel (`channel_id`, `channel`) VALUES ('c3', 'DSP');
Select * from dim_channel;
-- dim_match_type
INSERT INTO dim_match_type (`match_type_id`, `match_type`) VALUES (1, 'Broad');
INSERT INTO dim_match_type (`match_type_id`, `match_type`) VALUES (2, 'Exact');
INSERT INTO dim_match_type (`match_type_id`, `match_type`) VALUES (3, 'Phrase');

Select * from dim_match_type;
-- dim_keyword table
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw01', 'face cream');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw02', 'kitchen cleaner');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw03', 'bathroom cleaner');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw04', 'leave-in conditioner');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw05', 'omega 3');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw06', 'curly hair products');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw07', 'curl shampoo');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw08', 'eco friendly cleaner');
INSERT INTO dim_keyword (`keyword_id`, `keyword`) VALUES ('kw09', 'fish oil');

Select * from dim_keyword;
-- dim_region table

INSERT INTO dim_region (`region_id`, `region`) VALUES ('R1', 'South India');
INSERT INTO dim_region (`region_id`, `region`) VALUES ('R2', 'East India');
INSERT INTO dim_region (`region_id`, `region`) VALUES ('R3', 'North India');
INSERT INTO dim_region (`region_id`, `region`) VALUES ('R4', 'West India');
Select * from dim_region;
-- dim_customer_type table

INSERT INTO dim_customer_type (`customer_type_id`, `customer_type`) VALUES ('ct1', 'NTB');
INSERT INTO dim_customer_type (`customer_type_id`, `customer_type`) VALUES ('ct2', 'Repeat');
Select * from dim_customer_type;






