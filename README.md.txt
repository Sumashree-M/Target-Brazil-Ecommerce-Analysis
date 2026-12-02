Analyzing Target's Operations in Brazil (2016–2018)

Project Overview

This project analyzes Brazilian e-commerce order data for the 2016–2018 period as part of an internship case study.
The objective is to explore order trends, customer distribution, economic impact, freight costs, delivery performance, and payment patterns using SQL.

Tools & Technologies
MySQL
MySQL Workbench
Dataset Overview

The case study dataset contains information across these areas:

Customers
Sellers
Orders
Order Items
Products
Payments
Geolocation
Reviews

The database used for this analysis is olist_ecommerce.
Data limitation: The reviews CSV contained 99,224 records, but only 11,366 records were successfully imported into the reviews table. Review-based analysis was therefore not included in the main findings.

Analysis Performed

1. Initial Exploration
Explored database tables and structure.
Examined the customer table.
Identified the order date range.
Counted distinct customer cities and states.

2. In-depth Exploration
Analyzed yearly order trends.
Examined monthly order distribution.
Identified the most common time of day for purchases.

3. Evolution of E-commerce Orders
Analyzed month-on-month orders by state.
Examined customer distribution across states.

4. Impact on Economy
Calculated total product value and freight value.
Compared order costs between January–August 2017 and January–August 2018.
Analyzed total and average product prices and freight values by state.

5. Sales, Freight & Delivery Analysis
Calculated average delivery time.
Compared actual delivery dates with estimated delivery dates.
Identified states with the highest and lowest average freight costs.
Identified states with the highest and lowest average delivery times.
Identified states with early deliveries.

6. Payment Analysis
Analyzed monthly orders by payment type.
Examined the number of orders by payment installments.
Key Findings
Order Trends
Total orders in 2017: 45,101.
Total orders in 2018: 54,011 (data available through October 17, 2018).
Afternoon was the most popular purchase period, with 38,361 orders.
Morning had 22,240 orders, while Dawn had the fewest, with 4,740.

Customer Distribution
Customers who placed orders came from 4,119 distinct cities.
Orders came from 27 states.
SP had the highest number of orders, with 41,746.
SP also had the largest customer distribution, with 40,302 distinct customers.

Economic Impact
Total product value: R$13,591,643.70.
Total freight value: R$2,251,909.54.
Combined product and freight value: R$15,843,553.24.
Average product price per order item: R$120.65.
Average freight per order item: R$19.99.
Order costs increased by approximately 139.42% between January–August 2017 and January–August 2018.

Delivery Performance
Average delivery time: 12.50 days.
Average delivery time before the estimated date: 11.88 days.
RR had the highest average freight value at R$42.98.
SP had the lowest average freight value at R$15.15.
RR had the highest average delivery time at 29.34 days.
SP had the lowest average delivery time at 8.70 days.

Payment Analysis
Credit card was the most frequently used payment type.
The highest number of orders used one installment, with 49,060 orders.
Two-installment payments accounted for 12,389 orders.

Project Structure

Target-Brazil-Ecommerce-Analysis/
│
├── Target_Brazil_Analysis.sql
└── README.md

Conclusion
This project demonstrates the use of SQL for data exploration, aggregation, joins, date-based analysis, and business insight generation. It explores customer behavior, order trends, economic performance, delivery efficiency, and payment patterns in Brazilian e-commerce.