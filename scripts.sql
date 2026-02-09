-- Creating external table
CREATE OR REPLACE EXTERNAL TABLE `zoomcamp-bq-homework.nytaxi.external_yellow_tripdata`
OPTIONS (
  format = 'PARQUET',
  uris = ['gs://dezoomcamp-hw3-shlok-2025/rides_dataset/rides/*.parquet']
);

-- Create table
CREATE OR REPLACE TABLE `zoomcamp-bq-homework.nytaxi.yellow_tripdata` AS
SELECT * FROM `zoomcamp-bq-homework.nytaxi.external_yellow_tripdata`;

-- Q1. What is count of records for the 2024 Yellow Taxi Data?
SELECT COUNT(*)
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`;

-- Q2.
-- External table
SELECT COUNT(DISTINCT pu_location_id)
FROM `zoomcamp-bq-homework.nytaxi.external_yellow_tripdata`;
-- Regular table
SELECT COUNT(DISTINCT pu_location_id)
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`;

-- Q3.
SELECT pu_location_id
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`;
SELECT pu_location_id, do_location_id
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`;

-- Q4.
SELECT COUNT(*)
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`
WHERE fare_amount = 0;

-- Q5
CREATE OR REPLACE TABLE `zoomcamp-bq-homework.nytaxi.partitioned_yellow_tripdata`
PARTITION BY DATE(tpep_dropoff_datetime)
CLUSTER BY vendor_id AS
SELECT * FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`

-- Q6
-- Regular table
SELECT COUNT(DISTINCT vendor_id)
FROM `zoomcamp-bq-homework.nytaxi.yellow_tripdata`
WHERE CAST(tpep_dropoff_datetime AS DATE) >= '2024-03-01'
  AND CAST(tpep_dropoff_datetime AS DATE) <= '2024-03-15';
-- Partitioned table
SELECT COUNT(DISTINCT vendor_id)
FROM `zoomcamp-bq-homework.nytaxi.partitioned_yellow_tripdata`
WHERE CAST(tpep_dropoff_datetime AS DATE) >= '2024-03-01'
  AND CAST(tpep_dropoff_datetime AS DATE) <= '2024-03-15';