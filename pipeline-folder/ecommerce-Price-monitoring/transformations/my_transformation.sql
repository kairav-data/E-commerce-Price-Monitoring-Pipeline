

-- Bronze layer: Raw data ingestion
CREATE OR REFRESH STREAMING LIVE TABLE bronze_raw_audit
COMMENT "Raw data ingestion from source files with append timestamp"
AS SELECT 
  *,
  current_timestamp() AS ingestion_time
FROM cloud_files(
  "${source_path}",  -- Path to be configured in pipeline settings
  "csv",            -- Assuming CSV format, adjust if different
  map(
    "header", "true",
    "inferSchema", "true",
    "delimiter", "^"
  )
);