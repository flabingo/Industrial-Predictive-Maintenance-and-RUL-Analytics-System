"""Schema definitions for NASA C-MAPSS telemetry files."""

from __future__ import annotations

from dataclasses import dataclass

ID_COLUMNS: list[str] = ["unit_number", "time_in_cycles"]
OPERATIONAL_SETTING_COLUMNS: list[str] = [
    "operational_setting_1",
    "operational_setting_2",
    "operational_setting_3",
]
SENSOR_COLUMNS: list[str] = [f"sensor_{idx}" for idx in range(1, 22)]
CMAPSS_COLUMNS: list[str] = ID_COLUMNS + OPERATIONAL_SETTING_COLUMNS + SENSOR_COLUMNS


@dataclass(frozen=True)
class CmapssSubset:
    """Metadata describing a NASA C-MAPSS subset."""

    subset_id: str
    fault_modes: int
    operating_conditions: int
    description: str


CMAPSS_SUBSETS: dict[str, CmapssSubset] = {
    "FD001": CmapssSubset("FD001", 1, 1, "Baseline single-fault, single-condition fleet."),
    "FD002": CmapssSubset("FD002", 1, 6, "Single-fault fleet across six operating conditions."),
    "FD003": CmapssSubset("FD003", 2, 1, "Two-fault fleet under one operating condition."),
    "FD004": CmapssSubset("FD004", 2, 6, "Two-fault fleet across six operating conditions."),
}
