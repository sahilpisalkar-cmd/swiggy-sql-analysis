🍽️ Swiggy SQL Analysis

📌 Project Overview

This project analyzes Swiggy restaurant data using MySQL. The dataset contains restaurant details such as city, rating, cost, cuisine, and rating counts.

📊 Dataset Information

Total Records: 148,541

Columns:

id

name

city

rating

rating_count

cost

cuisine

lic_no

link

address

menu

🛠️ Tools Used

MySQL Workbench

SQL

GitHub

📈 Analysis Performed

Data Cleaning

Handling NULL Values

Converting Text to Numeric Values

Average Cost Analysis

Top Rated Restaurants

City-wise Restaurant Analysis

🔍 Sample SQL Query

SELECT city,
       ROUND(
           AVG(
               CAST(TRIM(REPLACE(cost,'₹','')) AS SIGNED)
           ),0
       ) AS avg_cost
FROM swiggy_restaurants
GROUP BY city
ORDER BY avg_cost DESC
LIMIT 10;


📋 Key Findings

Restaurant costs required cleaning before analysis.

Ratings contained non-numeric values such as '--'.
Some cities had significantly higher average restaurant costs.
Data transformation was required for meaningful insights.

🚀 Author
Sahil Pisalkar

