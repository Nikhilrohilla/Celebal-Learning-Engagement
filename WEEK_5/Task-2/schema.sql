CREATE DATABASE IF NOT EXISTS yellow_taxi_dw;

USE yellow_taxi_dw;


-- 1. DATE DIMENSION

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL,
    day INT NOT NULL
);


-- 2. ZONE DIMENSION

CREATE TABLE dim_zone (
    zone_key INT PRIMARY KEY AUTO_INCREMENT,
    zone_id INT NOT NULL,
    zone_name VARCHAR(100) NOT NULL,
    borough VARCHAR(100),
    effective_date DATE NOT NULL,
    expiry_date DATE,
    is_current BOOLEAN NOT NULL DEFAULT TRUE
);


-- 3. PAYMENT DIMENSION

CREATE TABLE dim_payment (
    payment_key INT PRIMARY KEY AUTO_INCREMENT,
    payment_type INT NOT NULL,
    payment_description VARCHAR(100) NOT NULL
);


-- 4. TRIPS FACT TABLE

CREATE TABLE fact_trips (
    trip_key BIGINT PRIMARY KEY AUTO_INCREMENT,

    date_key INT NOT NULL,
    pickup_zone_key INT,
    dropoff_zone_key INT,
    payment_key INT,

    vendor_id INT,
    pickup_datetime DATETIME,
    dropoff_datetime DATETIME,

    passenger_count INT,
    trip_distance DECIMAL(10, 2),

    fare_amount DECIMAL(10, 2),
    extra DECIMAL(10, 2),
    mta_tax DECIMAL(10, 2),
    tip_amount DECIMAL(10, 2),
    tolls_amount DECIMAL(10, 2),
    improvement_surcharge DECIMAL(10, 2),
    total_amount DECIMAL(10, 2),

    FOREIGN KEY (date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (pickup_zone_key)
        REFERENCES dim_zone(zone_key),

    FOREIGN KEY (dropoff_zone_key)
        REFERENCES dim_zone(zone_key),

    FOREIGN KEY (payment_key)
        REFERENCES dim_payment(payment_key)
);
