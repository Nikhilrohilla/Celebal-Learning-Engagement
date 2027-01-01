# Week 7 – PySpark DataFrame and Spark Execution Fundamentals

## Objective

The objective of Week 7 was to learn and practice PySpark DataFrame operations using the Yellow Taxi dataset developed in the previous weeks.

The work covered:

- Reading CSV data into a PySpark DataFrame
- Inspecting the DataFrame schema
- Using `select()` and `filter()`
- Performing `groupBy()` and aggregations
- Joining DataFrames
- Using window functions for Top-N analysis
- Understanding Spark physical execution plans
- Identifying shuffle operations using `explain()`

---

## Dataset

The project uses the Yellow Taxi trip dataset:

`yellow_tripdata_2016-01.csv`

The dataset is stored in the Databricks Unity Catalog Volume created during Week 6.

### Data Path

```text
/Volumes/workspace/week6/taxi_files/yellow_tripdata_2016-01.csv
```

The dataset contains:

- **10,906,858 records**
- **19 columns**

---

# Task 1 – Read Taxi Data into a DataFrame

The Yellow Taxi CSV was loaded into a PySpark DataFrame named `taxi_df`.

```python
from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()

taxi_path = "/Volumes/workspace/week6/taxi_files/yellow_tripdata_2016-01.csv"

taxi_df = (
    spark.read
    .option("header", True)
    .option("inferSchema", True)
    .csv(taxi_path)
)
```

The schema was inspected using:

```python
taxi_df.printSchema()
```

Sample records were displayed using:

```python
taxi_df.show(10, truncate=False)
```

The total number of records was checked using:

```python
taxi_df.count()
```

### Result

The DataFrame was successfully created with:

- **10,906,858 records**
- **19 columns**
- Correctly inferred data types
- Sample records successfully displayed

---

# Task 2 – PySpark DataFrame Exercises

Ten practical DataFrame exercises were completed using `taxi_df`.

### Exercises

1. Select specific columns
2. Create a calculated column
3. Filter trips by distance
4. Filter trips by payment type
5. Group trips by payment type
6. Group trips by vendor
7. Calculate average trip distance
8. Calculate total revenue by payment type
9. Create a payment lookup DataFrame
10. Join Yellow Taxi data with the payment lookup

### Main PySpark Operations

```text
select()
filter()
groupBy()
agg()
avg()
sum()
createDataFrame()
join()
```

A payment lookup DataFrame was created to translate payment codes into descriptions:

```python
payment_data = [
    (1, "Credit Card"),
    (2, "Cash"),
    (3, "No Charge"),
    (4, "Dispute"),
    (5, "Unknown")
]

payment_df = spark.createDataFrame(
    payment_data,
    ["payment_type", "payment_description"]
)
```

The Taxi data was then joined with the lookup DataFrame:

```python
taxi_with_payment = taxi_df.join(
    payment_df,
    on="payment_type",
    how="left"
)
```

### Result

All ten exercises were completed successfully.

---

# Task 3 – Top-N per Group Using a Window Function

Task 3 demonstrated how to find the top three trips within each payment type.

A window was created using:

```python
from pyspark.sql.window import Window
from pyspark.sql.functions import col, row_number

payment_window = Window.partitionBy(
    "payment_type"
).orderBy(
    col("total_amount").desc()
)
```

A row number was assigned within each group:

```python
ranked_taxi_df = taxi_df.withColumn(
    "row_number",
    row_number().over(payment_window)
)
```

The Top 3 records were selected:

```python
top3_per_payment = ranked_taxi_df.filter(
    col("row_number") <= 3
)
```

### Result

The Top-N analysis returned:

| Payment Type | Records |
|---|---:|
| 1 | 3 |
| 2 | 3 |
| 3 | 3 |
| 4 | 3 |
| 5 | 1 |

The ranking restarted independently for each `payment_type`.

### Key Learning

Window functions allow individual rows to be ranked within groups while retaining the original row-level information.

---

# Task 4 – Explain Join and Identify Shuffle

The Yellow Taxi data was joined with the payment lookup DataFrame:

```python
taxi_with_payment = taxi_df.join(
    payment_df,
    on="payment_type",
    how="left"
)
```

The physical execution plan was inspected using:

```python
taxi_with_payment.explain()
```

and:

```python
taxi_with_payment.explain("formatted")
```

## Join Strategy

The physical plan selected:

```text
PhotonBroadcastHashJoin LeftOuter
```

Because the payment lookup DataFrame is very small, Databricks was able to use a broadcast-based hash join strategy.

## Shuffle Identification

The execution plan also contained:

```text
PhotonShuffleExchangeSource
PhotonShuffleMapStage
PhotonShuffleExchangeSink
```

These `ShuffleExchange` operators indicate that data was redistributed between Spark partitions during execution.

Therefore, the shuffle was identified through the Photon shuffle/exchange stages in the physical execution plan.

---

# Week 7 Learning Summary

| Task | Topic | Status |
|---|---|---|
| Task 1 | Read CSV into DataFrame and inspect schema | Completed |
| Task 2 | Select, filter, groupBy, aggregation and join | Completed |
| Task 3 | Top-N per group using window functions | Completed |
| Task 4 | Explain join and identify shuffle | Completed |

---

# Key Concepts Learned

### DataFrames

A PySpark DataFrame provides a structured way to process large datasets using distributed Spark processing.

### Select

`select()` is used to choose required columns or create calculated expressions.

### Filter

`filter()` is used to retain rows satisfying a condition.

### GroupBy

`groupBy()` divides records into groups so that aggregations can be performed.

### Aggregation

Functions such as:

```text
sum()
avg()
count()
```

can be used to calculate metrics from grouped data.

### Join

`join()` combines information from multiple DataFrames using a common key.

### Window Function

Window functions allow ranking and calculations within groups without collapsing the individual rows.

### Explain Plan

`explain()` shows how Spark plans and executes a DataFrame operation.

### Shuffle

A shuffle occurs when Spark needs to redistribute data between partitions. In the Task 4 execution plan, this was visible through the Photon shuffle/exchange operators.

---

# Final Result

Week 7 successfully demonstrated the fundamental PySpark DataFrame operations required for practical Spark data processing.

The Yellow Taxi dataset was loaded and analyzed using DataFrame transformations, aggregations, joins, window functions, and execution-plan analysis.

The completed work provides a foundation for more advanced Spark topics such as optimization, partitioning, caching, performance tuning, and distributed data processing.
