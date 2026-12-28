# Week 5 - Task 2: Build Star Schema in MySQL

## Objective

Build the Yellow Taxi star schema designed in Task 1 using MySQL and SQL.

## Database

The database created for the project is:

```text
yellow_taxi_dw
```

## Tables

The database contains one fact table and three dimension tables:

- `fact_trips`
- `dim_date`
- `dim_zone`
- `dim_payment`

## Dimension Tables

### dim_date

Stores information about the trip date.

Important columns:

- `date_key`
- `full_date`
- `year`
- `month`
- `day`

### dim_zone

Stores taxi-zone information.

Important columns:

- `zone_key`
- `zone_id`
- `zone_name`
- `borough`
- `effective_date`
- `expiry_date`
- `is_current`

The historical columns will also be used for the SCD Type 2 implementation in Task 3.

### dim_payment

Stores payment information.

Important columns:

- `payment_key`
- `payment_type`
- `payment_description`

## Fact Table

### fact_trips

The fact table stores information about individual taxi trips.

Important columns include:

- `trip_key`
- `date_key`
- `pickup_zone_key`
- `dropoff_zone_key`
- `payment_key`
- `vendor_id`
- `pickup_datetime`
- `dropoff_datetime`
- `passenger_count`
- `trip_distance`
- `fare_amount`
- `extra`
- `mta_tax`
- `tip_amount`
- `tolls_amount`
- `improvement_surcharge`
- `total_amount`

## Foreign-Key Relationships

The `fact_trips` table contains four foreign-key relationships:

```text
fact_trips.date_key
        ↓
dim_date.date_key

fact_trips.pickup_zone_key
        ↓
dim_zone.zone_key

fact_trips.dropoff_zone_key
        ↓
dim_zone.zone_key

fact_trips.payment_key
        ↓
dim_payment.payment_key
```

The zone dimension is used twice because each taxi trip has both a pickup zone and a dropoff zone.

## SQL Implementation

The complete database and table definitions are stored in:

```text
schema.sql
```

The SQL creates the database and all four tables.

The script also uses `DROP TABLE IF EXISTS` so that the schema can be recreated cleanly during development.

## MySQL Verification

The schema was executed in MySQL Workbench.

The tables were verified using:

```sql
USE yellow_taxi_dw;

SHOW TABLES;
```

The expected tables are:

```text
dim_date
dim_payment
dim_zone
fact_trips
```

The structure of the fact table was verified using:

```sql
DESCRIBE fact_trips;
```

The foreign-key relationships were also verified using MySQL's `information_schema.KEY_COLUMN_USAGE`.

The verification confirmed four foreign-key relationships:

1. `date_key` → `dim_date.date_key`
2. `pickup_zone_key` → `dim_zone.zone_key`
3. `dropoff_zone_key` → `dim_zone.zone_key`
4. `payment_key` → `dim_payment.payment_key`

## Dataset Note

The original Yellow Taxi dataset contains pickup and dropoff coordinates rather than taxi zone names and IDs.

Therefore, the `dim_zone` table represents a separate taxi-zone lookup that can be
