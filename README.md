# 📦 E-Commerce Shipping Data Analysis

## 🔍 Project Overview
This project analyzes e-commerce shipping data to understand delivery performance, customer behavior, and factors contributing to delayed deliveries.  

The analysis was performed using **MySQL** for data querying and **Power BI** for building interactive dashboards.

---

## 🌐 Dataset Source

The dataset used in this project is sourced from Kaggle:

🔗 https://www.kaggle.com/datasets/prachi13/customer-analytics

An international e-commerce company aims to discover key insights from its customer database. The goal is to analyze customer behavior and delivery performance using data-driven techniques.The dataset includes information related to shipment, customer behavior, product details, and delivery status, which is used to analyze delays and performance patterns.

### 📊 Dataset Details
- Total Records: 10,999  
- Total Features: 12 variables  
- Domain: E-commerce (Electronics products)


## 🛠 Tools Used
- **MySQL** – Data cleaning and analysis  
- **Power BI** – Dashboard creation and visualization  
- **Excel/CSV** – Dataset source  

---

## 📂 Dataset Description

The dataset contains shipment and customer-related information:

- **ID**: Unique ID for each customer/order  
- **Warehouse_block**: Warehouse divided into blocks (A, B, C, D, E)  
- **Mode_of_Shipment**: Shipment mode used (Ship, Flight, Road)  
- **Customer_care_calls**: Number of customer support calls regarding shipments  
- **Customer_rating**: Rating given by customers (1 = Worst, 5 = Best)  
- **Cost_of_the_Product**: Cost of the product in USD  
- **Prior_purchases**: Number of previous purchases made by the customer  
- **Product_importance**: Priority level (Low, Medium, High)  
- **Gender**: Male / Female  
- **Discount_offered**: Discount given on the product  
- **Weight_in_gms**: Product weight in grams  
- **Reached_on_Time**: Delivery status  
  - `1` → Product was **delayed**  
  - `0` → Product was **delivered on time**

---

## 📊 SQL Analysis Performed

The SQL analysis included:

- Data exploration and validation  
- Shipment mode distribution analysis  
- Warehouse performance analysis  
- Late delivery percentage calculation  
- Discount impact on delivery delays  
- Customer behavior and purchase analysis  
- Product importance analysis  

### 🔹 Advanced SQL Concepts Used
- **CASE WHEN**
- **GROUP BY**
- **Window Functions** (`RANK()`, `ROW_NUMBER()`)
- **CTE (Common Table Expressions)**
- **Views**
- **Subqueries**

📁 Full SQL queries are available in `sql_queries.sql`

---

## 📈 Power BI Dashboard

The dashboard is divided into **three pages**:

### 1️⃣ Delivery Performance Dashboard
- Total Orders, Late Orders, On-Time Orders, Late Delivery Percentage  
- Shipment Mode vs Delay  
- Warehouse Performance  
- discount category vs delay

### 2️⃣ Customer Insights Dashboard
- Total Customers, Average Purchase, Average Rating
- Customer Type Distribution 
- Gender vs Purchase
- Customer Care Calls Analysis  
- Rating Category Distribution

### 3️⃣ Product & Discount Dashboard
- Total Orders, Average Cost, Average Discount
- Discount Impact on Delay  
- Product Importance Distribution
- Cost Category vs Delay
- Product Importances vs Delay 
- Late Percentage by Weight Category 

---

## 🔑 Key Insights

- Nearly 60% of orders are delayed, highlighting a clear gap in delivery efficiency.
- Ship mode consistently shows higher delays, making it the least reliable shipping option.
- Warehouse F stands out with the most delays, pointing to possible operational issues at that location.
- Orders with higher discounts tend to be delayed more, suggesting an impact of pricing strategy on delivery performance.
- High-priority products are also getting delayed, which indicates that prioritization is not effectively implemented.
- Medium-weight products show more delays, possibly due to handling or transportation challenges.
- Customer-related factors like gender and ratings don’t significantly affect delays, indicating that the problem is mainly operational.

---

## 📁 Project Files

- `dataset.csv` → Source dataset  
- `sql_queries.sql` → SQL analysis queries  
- `shipping data.pbix` → Power BI dashboard  
- `README.md` → Project documentation  

👉 Delivery delays are primarily caused by logistics inefficiencies (shipment mode, warehouse issues, and product handling), while customer-related factors have minimal impact.

---

## 🚀 Learning Outcomes

- Applied SQL for real-world data analysis  
- Used advanced SQL techniques for insights generation  
- Built interactive dashboards in Power BI  
- Transformed raw data into meaningful business insights  
- Improved data storytelling and reporting skills  

---

## 📌 Conclusion

This project demonstrates how **SQL and Power BI** can be combined to analyze e-commerce operations, identify inefficiencies, and support data-driven decision-making.

---

## 👤 Author

**Aiswarya Aish**  
Aspiring Data Analyst | SQL | Power BI | Excel