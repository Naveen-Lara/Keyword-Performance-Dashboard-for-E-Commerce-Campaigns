# 📊 Keyword Performance Dashboard for E-Commerce Campaigns

A **data-driven performance dashboard** built to analyze and visualize **e-commerce advertising campaigns**.  
This project integrates **Python (simulation + cleaning)**, **MySQL (data storage & analytics)**, and **Power BI (visual storytelling)** to uncover insights on **keyword efficiency, ROAS, CTR, ACOS, and conversion trends**.

---

## 🚀 Project Overview

Modern e-commerce teams manage hundreds of keyword-based ads across platforms like **Amazon Ads, Google Ads, and Meta**.  
This project helps marketing and data teams identify:

- Which campaigns drive the **highest ROAS and sales**
- Which **keywords** are most effective or inefficient
- How **ad spend** correlates with **sales and conversions**
- Patterns in **CTR**, **ACOS**, and **budget utilization**
- **Regional** and **ad-type** performance breakdowns

---

## 🧠 Key Features

| Category | Description |
|-----------|-------------|
| **Data Simulation (Python)** | Generates realistic ad campaign data including impressions, clicks, spend, and sales. |
| **Data Cleaning & Transformation** | Prepares data using Python & Pandas before pushing to MySQL. |
| **Database Design (MySQL)** | Implements a robust star schema for analytical queries. |
| **SQL Analytics** | Calculates CTR, ROAS, ACOS, and campaign-level performance metrics. |
| **Power BI Visualization** | Interactive dashboards for campaign, keyword, and audience insights. |

---

## 🧩 Tech Stack

| Layer | Tools |
|--------|--------|
| **Data Simulation & Cleaning** | Python (Pandas, NumPy, Faker) |
| **Database** | MySQL |
| **Visualization** | Power BI |
| **ETL & Integration** | Power Query, SQL Queries |
| **Version Control** | Git & GitHub |

---

## 📂 Project Files and Purpose

| File Name | Description |
|------------|-------------|
| 🧮 **Simulation_DA.ipynb** | Simulates raw advertising performance data for campaigns, keywords, and channels. |
| 🧹 **Data Cleaning and Exploration.ipynb** | Cleans, explores, and validates simulated data using Pandas. |
| 🔄 **SQL Data Migration.ipynb** | Loads the cleaned data into MySQL tables. |
| 🗃️ **StarSchema.sql** | Defines the database schema (fact and dimension tables). |
| 📊 **SQLAnalysis.sql** | Contains SQL queries for campaign analytics and KPI calculations. |
| 📈 **Dashboard.pbix** | Power BI dashboard visualizing insights (Executive, Campaign, Keyword, Audience). |

---

## 🗂️ Database Schema

<img width="954" height="737" alt="image" src="https://github.com/user-attachments/assets/d31f471e-df3c-44b5-a53b-bf0f9e06c356" />


---

## 📈 Power BI Dashboard Pages

### **1️⃣ Executive Overview**
- KPIs: **Total Sales, ROAS, Ad Spend, CTR, Conversion Rate**  
- KPI variance indicators to compare with the previous period  
- Trendlines for key performance metrics  
- Channel-wise ROAS visualization for quick comparison  

💡 *Insight:*  
“During Q1 campaigns, total sales peaked during festive periods, with AMS channels driving the highest ROAS.”

<img width="484" height="273" alt="Executive Overview" src="https://github.com/user-attachments/assets/253ca1e7-7a79-4113-aeca-e64ce2d08016" />


### **2️⃣ Campaign Insights**
- Campaign-wise **Sales & ROAS (Bar Chart)**  
- **High Spend vs Low ROAS (Bubble Chart)** to identify inefficient campaigns  
- **Top Performing Campaigns** analysis using filters and ranking visuals  

💡 *Insight:*  
“Festive campaigns delivered strong returns, while certain high-spend campaigns underperformed in ROAS — highlighting reallocation opportunities.”

<img width="383" height="218" alt="Campaign and Keyword insights" src="https://github.com/user-attachments/assets/3e228c36-1ab8-435a-b145-186f3afe3360" />


### **3️⃣ Keyword Insights**
- **Top 10 Keywords by Sales and ROAS**  
- **CTR vs Conversion Rate (Scatter Plot)** to evaluate keyword efficiency  
- **Underperforming Keyword Alerts** with conditional formatting  

💡 *Insight:*  
“Keywords like ‘omega 3’ achieved high CTR but low conversion — indicating a need for better targeting or landing page optimization.”
  
<img width="389" height="221" alt="Audience   Region Insights" src="https://github.com/user-attachments/assets/636a255e-bca1-4a77-a557-a27a1f3bae66" />


---

## ⚙️ Setup Instructions

### **1. Clone the Repository**
```bash
git clone https://github.com/your-username/keyword-performance-dashboard.git
cd keyword-performance-dashboard
