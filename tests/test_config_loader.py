from MigrationIteration1.libraries.config_loader import ConfigLoader


def test_get_execution_config_contains_browser():
    loader = ConfigLoader(root='MigrationIteration1')
    data = loader.get_execution_config()
    assert 'browser' in data


def test_get_application_url_for_pc_sit1():
    loader = ConfigLoader(root='MigrationIteration1')
    url = loader.get_application_url('PC', 'SIT1')
    assert url
    assert 'policycenter' in url.lower()
