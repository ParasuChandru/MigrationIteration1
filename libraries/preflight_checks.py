from robot.api.deco import keyword
from pathlib import Path
import yaml


class PreflightChecks:
    def __init__(self):
        self.root = Path(__file__).resolve().parents[1]

    def _load_yaml(self, rel):
        path = self.root / rel
        with path.open('r', encoding='utf-8') as f:
            return yaml.safe_load(f) or {}

    @keyword('Validate Execution Config')
    def validate_execution_config(self):
        data = self._load_yaml('config/execution.yaml')
        required = ['browser', 'implicit_wait', 'close_browser_on_teardown']
        missing = [k for k in required if k not in data]
        if missing:
            raise AssertionError(f'Missing execution config keys: {missing}')
        return True

    @keyword('Validate Smoke Test Data')
    def validate_smoke_test_data(self):
        data = self._load_yaml('data/yaml/motor_smoke.yaml')
        required_paths = [
            ('application', 'code'),
            ('application', 'environment'),
            ('account', 'first_name'),
            ('account', 'last_name'),
            ('account', 'eid'),
            ('metadata', 'insurance_type'),
            ('policy', 'salesperson_id'),
        ]
        missing = []
        for path in required_paths:
            current = data
            for part in path:
                if isinstance(current, dict) and part in current:
                    current = current[part]
                else:
                    missing.append('.'.join(path))
                    break
        if missing:
            raise AssertionError(f'Missing smoke data keys: {missing}')
        return True


preflight_checks = PreflightChecks
