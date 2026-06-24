import os
from pathlib import Path

import yaml
from robot.api.deco import keyword


class ConfigLoader:
    def __init__(self, root=None):
        self.root = Path(root or Path(__file__).resolve().parents[1])

    def _load_yaml(self, relative_path):
        path = self.root / relative_path
        if not path.exists():
            return {}
        with path.open("r", encoding="utf-8") as f:
            return yaml.safe_load(f) or {}

    @keyword('Get Execution Config')
    def get_execution_config(self):
        return self._load_yaml("config/execution.yaml")

    @keyword('Get Environments')
    def get_environments(self):
        return self._load_yaml("config/environments.yaml")

    @keyword('Get Local Secrets')
    def get_local_secrets(self):
        return self._load_yaml("config/secrets.local.yaml")

    @keyword('Get Application Url')
    def get_application_url(self, app, environment=None):
        data = self.get_environments()
        env = environment or data.get("default_environment")
        return data.get("applications", {}).get(app, {}).get(env)

    @keyword('Get Execution Value')
    def get_execution_value(self, key, default=None):
        return self.get_execution_config().get(key, default)

    @keyword('Get Secret')
    def get_secret(self, env_name, default=""):
        return os.getenv(env_name, default)


config_loader = ConfigLoader
