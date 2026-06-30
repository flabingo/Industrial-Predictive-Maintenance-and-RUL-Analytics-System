# Industrial Predictive Maintenance & Remaining Useful Life (RUL) Analytics System

## Project Overview

This repository is being built as a production-style industrial analytics solution for aerospace turbofan engine fleet monitoring. The system uses the NASA C-MAPSS Turbofan Engine Degradation Dataset as the core data source to support engine health monitoring, Remaining Useful Life (RUL) estimation, abnormal behavior detection, and maintenance prioritization.

The project is intentionally structured like an internal manufacturing analytics product rather than a tutorial notebook. Code, configuration, SQL, documentation, test assets, reports, and dashboard design artifacts are separated so each layer can be extended independently.

## Business Problem

An aerospace engine manufacturer receives time-series telemetry from engines operating under different flight and operating regimes. Maintenance engineers need a repeatable analytics pipeline that can:

- Monitor fleet-level and engine-level health.
- Detect degradation patterns before functional failure.
- Estimate RUL in cycles for each engine.
- Classify near-failure risk windows.
- Prioritize maintenance work based on operational risk.
- Explain sensor drivers behind degradation.

## Dataset Explanation

The NASA C-MAPSS dataset contains simulated run-to-failure turbofan engine trajectories. Each row represents one engine at one operating cycle and contains:

- `unit_number`: engine identifier.
- `time_in_cycles`: operating cycle number for that engine.
- `operational_setting_1` to `operational_setting_3`: operating condition descriptors.
- `sensor_1` to `sensor_21`: engine sensor measurements.

### File Families

| File | Role | Engineering Meaning |
| --- | --- | --- |
| `train_FD001.txt` | Training run-to-failure trajectories | One fault mode, one operating condition. Each engine is observed until failure. |
| `train_FD002.txt` | Training run-to-failure trajectories | One fault mode, six operating conditions. Useful for condition-normalized modeling. |
| `train_FD003.txt` | Training run-to-failure trajectories | Two fault modes, one operating condition. Useful for multi-mechanism degradation analysis. |
| `train_FD004.txt` | Training run-to-failure trajectories | Two fault modes, six operating conditions. Most operationally complex subset. |
| `test_FD001.txt` | Truncated test trajectories | Same regime as FD001, but sequences stop before failure. |
| `test_FD002.txt` | Truncated test trajectories | Same regime as FD002, but sequences stop before failure. |
| `test_FD003.txt` | Truncated test trajectories | Same regime as FD003, but sequences stop before failure. |
| `test_FD004.txt` | Truncated test trajectories | Same regime as FD004, but sequences stop before failure. |
| `RUL_FD001.txt` | Test labels | True remaining cycles after each FD001 test engine's final observed cycle. |
| `RUL_FD002.txt` | Test labels | True remaining cycles after each FD002 test engine's final observed cycle. |
| `RUL_FD003.txt` | Test labels | True remaining cycles after each FD003 test engine's final observed cycle. |
| `RUL_FD004.txt` | Test labels | True remaining cycles after each FD004 test engine's final observed cycle. |

### Operating Conditions

The three operational settings describe the environment or command regime under which the engine is running. In FD001 and FD003, engines operate under a single operating condition, so degradation patterns are easier to compare directly. In FD002 and FD004, engines operate under six operating conditions, so sensor values must be interpreted relative to the operating regime. This is important because a temperature or pressure reading can shift because of normal operating condition changes rather than mechanical degradation.

### Sensor Channels

The 21 sensor channels represent thermodynamic, mechanical, pressure, temperature, speed, flow, and control measurements from the simulated turbofan system. In production analytics, these channels are treated as multivariate condition-monitoring signals. Some sensors are expected to be highly informative degradation indicators, while others may be constant or low variance and should be removed during preprocessing because they do not provide predictive signal.

### Remaining Useful Life Calculation

For training files, every engine is observed until failure. RUL for each row is calculated as:

```text
RUL = max_cycle_for_engine - current_cycle
```

A capped RUL target is commonly used for modeling because early-life engines are usually healthy and have weak degradation signatures. For example, if the cap is 125 cycles:

```text
capped_RUL = min(RUL, 125)
```

For test files, the test sequence is truncated before failure. The corresponding `RUL_FDxxx.txt` file gives the true remaining cycles after the final observed test cycle for each engine. Row-level test RUL can therefore be reconstructed by adding the provided final RUL to the difference between the engine's last observed cycle and each row's current cycle.

## Architecture

```text
data/raw              NASA source files, not committed
data/interim          validated intermediate datasets
data/processed        modeling-ready feature tables
database/sql          DDL, indexes, and warehouse setup scripts
database/views        engineer-facing SQL views
notebooks             analysis notebooks for EDA and modeling narratives
src/industrial_pm     production Python package
reports               generated figures and analytical reports
dashboard             Power BI design notes and assets
config                YAML configuration
models                trained model artifacts, not committed
logs                  pipeline logs, not committed
tests                 unit and integration tests
docs                  dataset and engineering documentation
```

## Tech Stack

Python, Pandas, NumPy, SciPy, Matplotlib, Plotly, PostgreSQL, SQLAlchemy, scikit-learn, Power BI, Jupyter Notebook, and Git.

## Initial Workflow

1. Place NASA C-MAPSS text files in `data/raw`.
2. Validate file presence and schema.
3. Generate training and test RUL labels.
4. Clean and normalize sensor data.
5. Engineer degradation and signal-processing features.
6. Store curated data in PostgreSQL.
7. Train regression and classification models.
8. Publish maintenance-priority outputs for the Power BI dashboard.

## Future Work

- Add full PostgreSQL DDL, views, and ingestion automation.
- Implement preprocessing and RUL labeling modules.
- Add industrial EDA notebooks and report exports.
- Add SciPy-based signal processing feature pipelines.
- Train and compare RUL regression and failure classification models.
- Build Power BI data model and dashboard specification.

## Resume Bullet Points

- Built an aerospace predictive maintenance analytics system using NASA C-MAPSS turbofan degradation data to estimate engine RUL and prioritize maintenance risk.
- Designed a modular Python and PostgreSQL pipeline for time-series sensor preprocessing, degradation feature engineering, and model-ready fleet health tables.
- Developed an industrial dashboard specification for fleet overview, engine health, RUL, failure probability, and maintenance priority monitoring.

## Interview Discussion Prompts

- Why should RUL often be capped during training?
- How do operating conditions affect sensor normalization and model bias?
- Which sensor channels show monotonic degradation behavior and why does that matter?
- How would you explain a false negative in predictive maintenance to a maintenance manager?
- How would you deploy the scoring pipeline for daily fleet monitoring?
