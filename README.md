MySQL Pizza Sales Analytics
📊 Project Overview
This repository contains a comprehensive collection of SQL queries and database analysis projects completed as part of my data analytics training. The projects demonstrate proficiency in MySQL through progressively complex analytical challenges using a pizza sales database.
🎯 Skills Demonstrated

Data Retrieval & Filtering: SELECT statements, WHERE clauses, date/time filtering

Aggregation Functions: SUM, COUNT, AVG, MIN, MAX with GROUP BY and HAVING

SQL Joins: INNER JOIN across multiple tables for complex data relationships

Advanced Queries: Subqueries, Common Table Expressions (CTEs), Window Functions

Data Manipulation: ALTER TABLE, UPDATE statements, column modifications

Performance Optimization: Index creation and performance analysis

Database Views: Creating reusable SQL views for key business metrics

String Operations: CONCAT, SUBSTRING, pattern matching with LIKE and RLIKE

Date/Time Functions: MONTHNAME, DAYNAME, HOUR extraction and manipulation

Conditional Logic: CASE statements for data categorization

📁 Repository Structure
├── SQL TDI week 2 script.sql    # Basic queries, filtering, joins, aggregation
├── TDI week 3 script.sql        # Date functions, CTEs, subqueries, CASE statements
├── TDI week 4 script.sql        # Advanced filtering, complex joins, revenue analysis
└── TDI week 5 script.sql        # Window functions, views, performance optimization
🗄️ Database Schema
The project uses a pizza sales database with the following tables:

orders: order_id, date, time, month_name, month_number
order_details: order_details_id, order_id, pizza_id, quantity
pizzas: pizza_id, pizza_type_id, size, price
pizza_types: pizza_type_id, name, category, ingredients

💡 Key Projects & Queries
Week 2: Foundational SQL Skills

Basic data retrieval with sorting and filtering
Aggregation to calculate totals and averages
Multi-table joins for comprehensive data analysis
Revenue calculations by pizza size

Week 3: Intermediate Analysis

Month-over-month order trends analysis
String manipulation and concatenation
Subqueries for comparing against averages
Dynamic categorization using CASE statements
Common Table Expressions (CTEs) for complex calculations

Week 4: Advanced Analytics

Revenue analysis by multiple dimensions (size, category, customer)
Time-based pattern analysis (hourly orders, day-of-week trends)
Advanced filtering with RLIKE for ingredient searching
Finding cheapest products per category using subqueries
Identifying high-value orders and top-performing products

Week 5: Expert-Level Techniques

Month-over-month revenue growth calculations using LAG window function
ROW_NUMBER ranking for quantity growth analysis
Performance optimization through index creation
Recursive CTEs for parsing comma-separated ingredient lists
Database views creation for:

Total revenue tracking
Top-selling pizzas
Average revenue per order
Monthly revenue growth
High-value customer identification



🔍 Sample Insights
Business Questions Answered:

Which day of the week generates the most orders?
What are the peak ordering hours for resource planning?
Which pizza sizes and categories generate the highest revenue?
How does revenue trend month-over-month?
What percentage of orders qualify as "high-value" (>$50)?
Which ingredients are most commonly used across the menu?

🛠️ Technologies Used

MySQL - Relational database management
SQL - Structured Query Language for data manipulation and analysis

📈 Learning Progression
This portfolio demonstrates growth from basic SQL operations to advanced analytical techniques:

Foundations: SELECT, WHERE, ORDER BY, basic joins
Aggregation: GROUP BY, HAVING, aggregate functions
Advanced Querying: Subqueries, CTEs, CASE statements
Analytics: Window functions (LAG, ROW_NUMBER)
Optimization: Indexing and view creation

🚀 How to Use

Clone this repository
Import the pizza sales database into your MySQL environment
Execute the scripts in order (Week 2 → Week 5) or explore specific queries
Modify queries to explore different aspects of the data

📫 Connect With Me
Feel free to explore the code and reach out if you have questions or suggestions!
