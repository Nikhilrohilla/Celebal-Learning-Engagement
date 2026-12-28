USE yellow_taxi_dw;


-- =========================================
-- STEP 1: CREATE AN INITIAL ZONE RECORD
-- =========================================

INSERT INTO dim_zone
(
    zone_id,
    zone_name,
    borough,
    effective_date,
    expiry_date,
    is_current
)
VALUES
(
    100,
    'Original Zone',
    'Manhattan',
    '2026-01-01',
    NULL,
    TRUE
);


-- =========================================
-- STEP 2: CLOSE THE OLD VERSION
-- =========================================

UPDATE dim_zone
SET
    expiry_date = '2026-06-30',
    is_current = FALSE
WHERE
    zone_id = 100
    AND is_current = TRUE;


-- =========================================
-- STEP 3: INSERT THE NEW VERSION
-- =========================================

INSERT INTO dim_zone
(
    zone_id,
    zone_name,
    borough,
    effective_date,
    expiry_date,
    is_current
)
VALUES
(
    100,
    'Updated Zone',
    'Manhattan',
    '2026-07-01',
    NULL,
    TRUE
);


-- =========================================
-- STEP 4: VERIFY THE HISTORY
-- =========================================

SELECT
    zone_key,
    zone_id,
    zone_name,
    borough,
    effective_date,
    expiry_date,
    is_current
FROM dim_zone
WHERE zone_id = 100
ORDER BY effective_date;
