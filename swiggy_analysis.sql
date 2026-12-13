-- check total record
select count(*)
from swiggy_restaurants;

-- check null in column


ALTER TABLE swiggy_restaurants
RENAME column name TO restaurant_name;

select 
sum(case when restaurant_name is null then 1 else 0 END) as null_name,
sum(case when rating is null then 1 else 0 END) as null_rating,
sum(case when city is null then 1 else 0 END) as null_city
from swiggy_restaurants;

-- DELETE null value in city or rating 
DELETE FROM swiggy_restaurants
where city is null;

set SQL_SAFE_UPDATES = 0;
-- remove rows where rating is 'NEW' or'--'
DELETE from swiggy_restaurants 
WHERE rating = 'NEW' or rating = '--';

-- standardize rating to numeric 
UPDATE swiggy_restaurants
SET rating = CAST(rating AS DECIMAL(2,1))
WHERE rating NOT IN ('NEW', '--');

-- ANALYSIS 

-- Q1: How many restaurants are listed per city?

SELECT city, COUNT(*) AS total_restaurants
FROM swiggy_restaurants
GROUP BY city
ORDER BY total_restaurants DESC
LIMIT 10;

-- Q2: What are the most popular cuisines across India?
SELECT cuisine , count(*) as count 
from swiggy_restaurants
group by cuisine 
order by count DESC
limit 10;

-- Q3: Which restaurant chains have the most branches?
select restaurant_name, count(*) as branches
from swiggy_restaurants
group by restaurant_name
order by branches DESC
limit 10;

-- Q4: Top 5 cities with highest average restaurant rating?
SELECT city,
       ROUND(AVG(CAST(rating AS FLOAT)), 2) AS avg_rating,
       COUNT(*) AS total_restaurants
FROM swiggy_restaurants
WHERE rating NOT IN ('NEW', '--')
GROUP BY city
HAVING COUNT(*) > 50
ORDER BY avg_rating DESC
LIMIT 5;

-- Q5: What is the average cost for two across cities?

SELECT city,
       ROUND(
           AVG(
               CAST(
                   TRIM(REPLACE(cost,'₹',''))
                   AS SIGNED
               )
           ), 0
       ) AS avg_cost
FROM swiggy_restaurants
WHERE cost IS NOT NULL
GROUP BY city
ORDER BY avg_cost DESC
LIMIT 10;

-- Q6: Which cuisines have the highest average rating?

SELECT cuisine,
       ROUND(AVG(CAST(rating AS FLOAT)), 2) AS avg_rating,
       COUNT(*) AS restaurant_count
FROM swiggy_restaurants
WHERE rating NOT IN ('NEW', '--')
GROUP BY cuisine
HAVING COUNT(*) > 100
ORDER BY avg_rating DESC
LIMIT 10;

-- Q7: Restaurants with rating above 4.5 and more than 1000 ratings
SELECT restaurant_name,
       city,
       rating,
       rating_count,
       cost
FROM swiggy_restaurants
WHERE rating >= 4.5
  AND CAST(
        TRIM(
            REPLACE(
                REPLACE(rating_count,'+ ratings',''),
                '+ rating',''
            )
        ) AS SIGNED
      ) >= 100
ORDER BY rating DESC
LIMIT 20;

-- Q8: Business insight — which city has best value for money?
-- (high rating, low cost)
SELECT city,
       ROUND(AVG(CAST(rating AS FLOAT)), 2) AS avg_rating,
       ROUND(
           AVG(
               CAST(
                   TRIM(REPLACE(cost,'₹',''))
                   AS SIGNED
               )
           ), 0
       ) AS avg_cost
FROM swiggy_restaurants
WHERE rating NOT IN ('NEW', '--')
GROUP BY city
HAVING COUNT(*) > 30
ORDER BY avg_rating DESC, avg_cost ASC
LIMIT 10;


