from industrial_pm.data.schema import CMAPSS_COLUMNS, CMAPSS_SUBSETS, SENSOR_COLUMNS


def test_cmapss_column_count() -> None:
    assert len(CMAPSS_COLUMNS) == 26


def test_sensor_column_names_are_complete() -> None:
    assert SENSOR_COLUMNS[0] == "sensor_1"
    assert SENSOR_COLUMNS[-1] == "sensor_21"
    assert len(SENSOR_COLUMNS) == 21


def test_subset_metadata_covers_all_files() -> None:
    assert set(CMAPSS_SUBSETS) == {"FD001", "FD002", "FD003", "FD004"}
    assert CMAPSS_SUBSETS["FD004"].fault_modes == 2
    assert CMAPSS_SUBSETS["FD004"].operating_conditions == 6
