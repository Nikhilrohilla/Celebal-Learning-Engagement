# Week 5 - Task 3: SCD Type 2

## Objective

Implement Slowly Changing Dimension Type 2 on the `dim_zone` table.

## SCD Type 2 Approach

SCD Type 2 preserves historical versions of dimension records instead of overwriting the previous record.

The `dim_zone` table uses three fields to maintain history:

- `effective_date`
- `expiry_date`
- `is_current`

## Implementation

When a zone changes:

1. The existing record is closed by setting its `expiry_date`.
2. The existing record is marked as no longer current.
3. A new record is inserted with the updated information.
4. The new record is marked as current.

## Example

The original record was:

```text
zone_id = 100
zone_name = Original Zone
effective_date = 2026-01-01
expiry_date = NULL
is_current = TRUE
```

After the change, the history became:

```text
zone_key | zone_id | zone_name       | effective_date | expiry_date | is_current
---------|---------|-----------------|----------------|-------------|-----------
1        | 100     | Original Zone   | 2026-01-01     | 2026-06-30  | FALSE
2        | 100     | Updated Zone    | 2026-07-01     | NULL        | TRUE
```

The old version remains available for historical analysis while the new version represents the current state.

## Verification

The SCD Type 2 implementation was executed and verified in MySQL Workbench.

The final query returned two versions of zone `100`:

- The historical version with `is_current = FALSE`.
- The current version with `is_current = TRUE`.

## Files

```text
Task-3/
├── README.md
└── scd_type2.sql
```

## Task Status

**Task 3: Completed**
