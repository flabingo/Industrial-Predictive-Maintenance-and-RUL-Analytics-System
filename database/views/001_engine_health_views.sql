-- Engineer-facing views for fleet triage and dashboard consumption.

CREATE OR REPLACE VIEW maintenance.v_engine_latest_health AS
SELECT DISTINCT ON (subset_id, source_split, unit_number)
    subset_id,
    source_split,
    unit_number,
    time_in_cycles AS latest_cycle,
    rul_cycles,
    capped_rul_cycles,
    failure_window_label,
    CASE
        WHEN rul_cycles IS NULL THEN 'unknown'
        WHEN rul_cycles <= 15 THEN 'critical'
        WHEN rul_cycles <= 30 THEN 'warning'
        ELSE 'stable'
    END AS maintenance_priority
FROM maintenance.engine_cycle_telemetry
ORDER BY subset_id, source_split, unit_number, time_in_cycles DESC;
