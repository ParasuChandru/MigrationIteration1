from pathlib import Path

import yaml
from robot.api.deco import keyword


class data_loader:
    def __init__(self, root=None):
        self.root = Path(root or Path(__file__).resolve().parents[1])

    def _load_yaml(self, relative_path):
        path = self.root / relative_path
        with path.open("r", encoding="utf-8") as f:
            return yaml.safe_load(f) or {}

    @keyword('Load YAML')
    def load_yaml_keyword(self, relative_path):
        return self.load_yaml(relative_path)

    @keyword('Get Motor Smoke Data')
    def get_motor_smoke_data(self):
        return self._load_yaml("data/yaml/motor_smoke.yaml")
