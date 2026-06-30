-- Core relational model for NASA C-MAPSS predictive maintenance analytics.

CREATE SCHEMA IF NOT EXISTS maintenance;

CREATE TABLE IF NOT EXISTS maintenance.engine_subset (
    subset_id TEXT PRIMARY KEY,
    fault_modes INTEGER NOT NULL,
    operating_conditions INTEGER NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS maintenance.engine_cycle_telemetry (
    subset_id TEXT NOT NULL REFERENCES maintenance.engine_subset(subset_id),
    unit_number INTEGER NOT NULL,
    time_in_cycles INTEGER NOT NULL,
    operational_setting_1 DOUBLE PRECISION NOT NULL,
    operational_setting_2 DOUBLE PRECISION NOT NULL,
    operational_setting_3 DOUBLE PRECISION NOT NULL,
    sensor_1 DOUBLE PRECISION NOT NULL,
    sensor_2 DOUBLE PRECISION NOT NULL,
    sensor_3 DOUBLE PRECISION NOT NULL,
    sensor_4 DOUBLE PRECISION NOT NULL,
    sensor_5 DOUBLE PRECISION NOT NULL,
    sensor_6 DOUBLE PRECISION NOT NULL,
    sensor_7 DOUBLE PRECISION NOT NULL,
    sensor_8 DOUBLE PRECISION NOT NULL,
    sensor_9 DOUBLE PRECISION NOT NULL,
    sensor_10 DOUBLE PRECISION NOT NULL,
    sensor_11 DOUBLE PRECISION NOT NULL,
    sensor_12 DOUBLE PRECISION NOT NULL,
    sensor_13 DOUBLE PRECISION NOT NULL,
    sensor_14 DOUBLE PRECISION NOT NULL,
    sensor_15 DOUBLE PRECISION NOT NULL,
    sensor_16 DOUBLE PRECISION NOT NULL,
    sensor_17 DOUBLE PRECISION NOT NULL,
    sensor_18 DOUBLE PRECISION NOT NULL,
    sensor_19 DOUBLE PRECISION NOT NULL,
    sensor_20 DOUBLE PRECISION NOT NULL,
    sensor_21 DOUBLE PRECISION NOT NULL,
    rul_cycles INTEGER,
    capped_rul_cycles INTEGER,
    failure_window_label BOOLEAN,
    source_split TEXT NOT NULL CHECK (source_split IN ('train', 'test')),
    PRIMARY KEY (subset_id, source_split, unit_number, time_in_cycles)
);

CREATE INDEX IF NOT EXISTS idx_engine_cycle_subset_unit
    ON maintenance.engine_cycle_telemetry (subset_id, unit_number);

CREATE INDEX IF NOT EXISTS idx_engine_cycle_rul
    ON maintenance.engine_cycle_telemetry (subset_id, source_split, rul_cycles);
