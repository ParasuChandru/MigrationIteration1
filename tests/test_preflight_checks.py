from MigrationIteration1.libraries.preflight_checks import PreflightChecks


def test_validate_execution_config():
    checker = PreflightChecks()
    assert checker.validate_execution_config() is True


def test_validate_smoke_test_data():
    checker = PreflightChecks()
    assert checker.validate_smoke_test_data() is True
