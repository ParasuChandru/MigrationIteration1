import os
from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
from pathlib import Path
import yaml


class PolicyCenterAuth:
    def __init__(self):
        self.sl = None
        self.root = Path(__file__).resolve().parents[1]

    def _selenium(self):
        if self.sl is None:
            self.sl = BuiltIn().get_library_instance('SeleniumLibrary')
        return self.sl

    def _local_secrets(self):
        path = self.root / 'config' / 'secrets.local.yaml'
        if not path.exists():
            return {}
        with path.open('r', encoding='utf-8') as f:
            return yaml.safe_load(f) or {}

    @keyword('Resolve Credential')
    def resolve_credential(self, explicit_value=None, env_name=None, local_path=None):
        if explicit_value and '${' not in str(explicit_value) and str(explicit_value).strip() != '':
            return explicit_value
        if env_name:
            env_val = os.getenv(env_name, '')
            if env_val:
                return env_val
        if local_path:
            data = self._local_secrets()
            current = data
            for part in local_path.split('.'):
                if isinstance(current, dict):
                    current = current.get(part)
                else:
                    current = None
                    break
            if current:
                return current
        return ''

    @keyword('Login To PolicyCenter')
    def login_to_policycenter(self, username, password):
        sl = self._selenium()
        user_locator = "//input[@name='Login-LoginScreen-LoginDV-username']"
        pass_locator = "//input[@name='Login-LoginScreen-LoginDV-password']"
        login_locator = "//div[text()='Log In']"
        sl.wait_until_page_contains_element(user_locator, timeout='20s')
        sl.input_text(user_locator, username)
        sl.input_text(pass_locator, password)
        sl.click_element(login_locator)

    @keyword('Run Windows Authentication Helper If Present')
    def run_windows_authentication_helper_if_present(self):
        helper = os.getenv('GW_WINDOWS_AUTH_HELPER', '')
        return bool(helper)


policycenter_auth = PolicyCenterAuth
