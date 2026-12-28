# Normalized vs Dimensional Model

## Normalized Model

1. A normalized model stores data in multiple related tables to reduce duplication.
2. It keeps data consistent by storing each piece of information in one place.
3. It is commonly used for transactional systems such as OLTP.
4. Updates and inserts are efficient because data is not unnecessarily repeated.
5. Queries may require more joins because information is spread across multiple tables.

## Dimensional Model

1. A dimensional model organizes data into fact tables and dimension tables.
2. It is commonly used for data warehouses, reporting, and analytics.
3. Fact tables store measurable business events such as taxi trips and fares.
4. Dimension tables store descriptive information such as dates, zones, and payment types.
5. It makes analytical queries and aggregations easier and faster.
