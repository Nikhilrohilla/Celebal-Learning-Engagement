# Week 6 – Databricks Platform Learning

## Overview

Week 6 focuses on using the Databricks platform for data storage, file access, SQL analysis, and GitHub integration.

This week continues the Yellow Taxi project developed in previous weeks. The Yellow Taxi dataset was previously used for data ingestion, validation, transformation, and dimensional modelling. In Week 6, the same dataset is used with Databricks Unity Catalog and the SQL Editor.

---

# Task 1 – Unity Catalog

## Objective

Create and explore a Unity Catalog structure for the Yellow Taxi project.

## Unity Catalog Structure

The following structure was created:

```text
workspace
└── week6
    └── taxi_files
```

Where:

- **Catalog:** `workspace`
- **Schema:** `week6`
- **Volume:** `taxi_files`

## SQL Used

### Create Schema

```sql
CREATE SCHEMA IF NOT EXISTS workspace.week6
COMMENT 'Week 6 Yellow Taxi project schema';
```

### Create Volume

```sql
CREATE VOLUME IF NOT EXISTS workspace.week6.taxi_files
COMMENT 'Volume for Week 6 Yellow Taxi files';
```

### Verify Volume

```sql
SHOW VOLUMES IN workspace.week6;
```

The volume was successfully created and verified in Databricks Catalog Explorer.

## Volume Path

```text
/Volumes/workspace/week6/taxi_files/
```

---

# Task 2 – Upload and Query Files

## Objective

Upload the Yellow Taxi CSV file to the Unity Catalog volume and query the file using the Databricks SQL Editor.

## File Uploaded

```text
yellow_tripdata_2016-01.csv
```

The file was uploaded to:

```text
/Volumes/workspace/week6/taxi_files/
```

## Read Yellow Taxi Data

The uploaded CSV was queried directly using `read_files()`:

```sql
SELECT *
FROM read_files(
    '/Volumes/workspace/week6/taxi_files/yellow_tripdata_2016-01.csv',
    format => 'csv',
    header => true,
    inferSchema => true
)
LIMIT 10;
```

The query successfully returned Yellow Taxi records.

## Total Number of Trips

The total number of records was calculated using:

```sql
SELECT COUNT(*) AS total_trips
FROM read_files(
    '/Volumes/workspace/week6/taxi_files/yellow_tripdata_2016-01.csv',
    format => 'csv',
    header => true,
    inferSchema => true
);
```

### Result

```text
10,906,858
```

total Yellow Taxi records were found.

## Payment Type Analysis

A simple analytical query was also performed:

```sql
SELECT
    payment_type,
    COUNT(*) AS trip_count
FROM read_files(
    '/Volumes/workspace/week6/taxi_files/yellow_tripdata_2016-01.csv',
    format => 'csv',
    header => true,
    inferSchema => true
)
GROUP BY payment_type
ORDER BY trip_count DESC;
```

### Results

| Payment Type | Trip Count |
|---:|---:|
| 1 | 7,181,476 |
| 2 | 3,673,651 |
| 3 | 38,319 |
| 4 | 13,411 |
| 5 | 1 |

This demonstrates that the Yellow Taxi data can be accessed directly from a Unity Catalog Volume and analyzed using Databricks SQL.

---

# Task 3 – GitHub Integration

## Objective

Link the GitHub repository to Databricks using a Git folder.

## Repository

The GitHub repository connected to Databricks is:

```text
Celebal-Learning-Engagement
```

The Git provider used was:

```text
GitHub
```

The repository was connected using a Databricks Git folder on the `main` branch.

## Repository Structure

After connecting the repository, Databricks displayed the existing project structure:

```text
Celebal-Learning-Engagement/
│
├── WEEK_1/
├── WEEK_2/
├── WEEK_4/
├── WEEK_5/
├── README.md
└── .git/
```

This confirms that the GitHub repository was successfully linked to the Databricks workspace.

---

# Week 6 Workflow

The overall Week 6 workflow is:

```text
Yellow Taxi CSV
       |
       v
Unity Catalog Volume
       |
       v
Databricks SQL Editor
       |
       v
Data Queries and Analysis
       |
       v
GitHub Repository
       |
       v
Databricks Git Folder
```

---

# Skills Demonstrated

During Week 6, the following Databricks concepts were practiced:

- Unity Catalog
- Catalogs and schemas
- Managed volumes
- Databricks Volume paths
- File upload to Unity Catalog Volumes
- `read_files()` for querying files
- Databricks SQL Editor
- SQL aggregation and analysis
- GitHub integration
- Databricks Git folders
- Git repository and branch management

---

# Completion Status

| Task | Description | Status |
|---|---|---|
| Task 1 | Create catalog, schema and volume | ✅ Completed |
| Task 2 | Upload and query Yellow Taxi files | ✅ Completed |
| Task 3 | Link GitHub using Git folders | ✅ Completed |

---

# Conclusion

Week 6 extended the Yellow Taxi project into the Databricks platform.

Unity Catalog was used to create an organized storage structure, the Yellow Taxi CSV was uploaded to a managed volume and queried using Databricks SQL, and the GitHub project repository was successfully connected through a Databricks Git folder.

This provides a practical workflow for managing, accessing, analyzing, and version-controlling data engineering work in Databricks.
