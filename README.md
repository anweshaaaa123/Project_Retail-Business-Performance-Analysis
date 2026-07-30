# 📊 Retail Business Performance & Profitability Analysis

An end-to-end **Business Intelligence (BI)** project that analyzes retail sales, profitability, customer behavior, and operational performance using **Python, SQL, and Power BI**. The project demonstrates the complete analytics lifecycle—from raw data preprocessing to interactive dashboard development and business recommendations.

---

## 📖 Project Overview

Retail businesses generate vast amounts of transactional data every day. Converting this data into meaningful insights is essential for improving sales performance, increasing profitability, understanding customer behavior, and making informed business decisions.

This project follows a complete analytics workflow by cleaning and transforming raw retail data, performing exploratory data analysis (EDA), answering business questions through SQL, and developing an interactive Power BI dashboard to visualize key performance indicators (KPIs).

---

## 🎯 Business Problem

The business lacked a centralized reporting solution to monitor sales, profitability, customer segments, regional performance, and operational efficiency. Decision-makers relied on manual reports, making it difficult to identify trends, evaluate business performance, and take timely actions.

---

## 🎯 Project Objectives

- Clean and preprocess raw retail sales data.
- Perform Exploratory Data Analysis (EDA) to identify patterns and trends.
- Answer key business questions using SQL.
- Design an interactive Power BI dashboard for executive reporting.
- Generate actionable insights and business recommendations.

---

## 🛠️ Technology Stack

| Category | Technologies |
|----------|--------------|
| Programming | Python |
| Libraries | Pandas, NumPy, Matplotlib, Seaborn |
| Database | MySQL |
| Query Language | SQL |
| BI Tool | Power BI |
| Data Modeling | Star Schema |
| DAX | KPI Measures & Calculations |

---

## 📂 Dataset Information

**Dataset:** Sample Superstore Dataset

The dataset contains transactional information including:

- Order Details
- Customer Information
- Product Categories
- Sales
- Profit
- Discount
- Quantity
- Shipping Details
- Regional Information

**Dataset Size**

- Records: **9,994**
- Features: **27+**
- Domain: **Retail**

---

## 🔄 Project Workflow

```text
Raw Dataset
      │
      ▼
Data Cleaning & Preprocessing (Python)
      │
      ▼
Exploratory Data Analysis (EDA)
      │
      ▼
SQL Business Analysis
      │
      ▼
Power BI Dashboard Development
      │
      ▼
Business Insights & Recommendations
```

---

# 🧹 Data Cleaning & Preprocessing

The dataset was cleaned and transformed using **Python (Pandas)**.

### Tasks Performed

- Removed duplicate records
- Checked and handled missing values
- Converted date columns
- Renamed columns using standard naming conventions
- Created additional date attributes
- Calculated shipping duration
- Exported cleaned dataset for SQL and Power BI

---

# 📈 Exploratory Data Analysis (EDA)

EDA was performed using Python to understand data distribution and identify business trends.

### Analysis Included

- Sales Distribution
- Profit Distribution
- Sales vs Profit Analysis
- Discount Analysis
- Category Performance
- Regional Performance
- Customer Analysis
- Monthly Sales Trend
- Correlation Analysis

---

# 🗄️ SQL Business Analysis

More than **40 SQL queries** were written to answer important business questions, including:

- Total Sales
- Total Profit
- Top Performing Products
- Top Customers
- Top States
- Regional Sales Analysis
- Category Performance
- Shipping Analysis
- Customer Segmentation
- Profitability Analysis

---

# 📊 Power BI Dashboard

The dashboard consists of **four interactive pages** designed to support executive decision-making.

---

## 📌 Page 1 – Executive Dashboard

**KPIs**

- Total Sales
- Total Profit
- Total Orders
- Total Customers
- Profit Margin
- Total Quantity

**Visuals**

- Sales Trend
- Profit Trend
- Sales by Category
- Profit by Category

---

## 🌍 Page 2 – Regional & Product Analysis

**Visuals**

- Sales by Region
- Profit by Region
- Top 10 States
- Top 10 Products
- Top 10 Loss-Making Products

---

## 👥 Page 3 – Customer & Segment Analysis

**Visuals**

- Sales by Customer Segment
- Sales by Ship Mode
- Top Customers
- Category vs Segment Analysis
- Customer Sales Contribution

---

## 🚚 Page 4 – Operational & Profitability Analysis

**KPIs**

- Average Shipping Days
- Average Discount
- Profit Margin

**Visuals**

- Orders by Ship Mode
- Monthly Sales Trend
- Monthly Profit Trend
- Profit vs Average Discount

---

# 📷 Dashboard Preview

> **Add screenshots of each dashboard page in the folder `Power BI/Dashboard Screenshots` and update the image paths below.**

## Executive Dashboard

![Executive Dashboard](Power%20BI/Dashboard%20Screenshots/Page1_Executive_Dashboard.png)

---

## Regional & Product Analysis

![Regional Dashboard](Power%20BI/Dashboard%20Screenshots/Page2_Regional_Product_Analysis.png)

---

## Customer & Segment Analysis

![Customer Dashboard](Power%20BI/Dashboard%20Screenshots/Page3_Customer_Segment_Analysis.png)

---

## Operational & Profitability Analysis

![Operational Dashboard](Power%20BI/Dashboard%20Screenshots/Page4_Operational_Analysis.png)

---

# 💡 Key Business Insights

- Technology products generated the highest overall profit.
- California contributed the highest sales among all states.
- Standard Class was the most frequently used shipping mode.
- A small group of customers generated a significant share of total revenue.
- Higher discounts were associated with lower profitability for several products.
- Sales performance varied significantly across regions, indicating opportunities for targeted strategies.

---

# 📈 Business Recommendations

- Optimize discount strategies for low-profit products.
- Prioritize inventory for high-performing product categories.
- Improve customer retention initiatives for high-value customers.
- Strengthen sales efforts in underperforming regions.
- Continuously monitor KPIs using interactive dashboards to support data-driven decision-making.

---

# 📁 Repository Structure

```
Retail-Business-Performance-Analysis/
│
├── Dataset/
│   ├── Raw_Dataset.csv
│   └── Cleaned_Dataset.csv
│
├── Python/
│   ├── Data_Cleaning.ipynb
│   ├── Exploratory_Data_Analysis.ipynb
│   └── requirements.txt
│
├── SQL/
│   ├── Database.sql
│   ├── Table_Creation.sql
│   └── SQL_Business_Queries.sql
│
├── Power BI/
│   ├── Retail_Business_Performance.pbix
│   └── Dashboard Screenshots/
│
├── Documentation/
│   └── Executive_Project_Summary.pdf
│
└── README.md
```

---

# 🚀 Future Enhancements

- Automated data refresh
- Predictive sales forecasting
- Customer Lifetime Value (CLV) analysis
- Inventory optimization dashboard
- Real-time dashboard integration

---

# 👩‍💻 Author

**Anwesha Mahapatra**

**Business Analyst | Data Analyst**

### Skills

- Power BI
- SQL
- Python
- Pandas
- Excel
- DAX
- Data Visualization
- Business Intelligence

---

## ⭐ If you found this project useful, consider giving it a star!

Thank you for visiting this repository!
