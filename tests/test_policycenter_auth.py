import os
from MigrationIteration1.libraries.policycenter_auth import PolicyCenterAuth


def test_resolve_credential_prefers_explicit_value():
    auth = PolicyCenterAuth()
    value = auth.resolve_credential('explicit_user', 'PC_USERNAME', 'credentials.PC.username')
    assert value == 'explicit_user'


def test_run_windows_authentication_helper_if_present_false_when_unset():
    auth = PolicyCenterAuth()
    os.environ.pop('GW_WINDOWS_AUTH_HELPER', None)
    assert auth.run_windows_authentication_helper_if_present() is False
