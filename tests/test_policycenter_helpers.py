from MigrationIteration1.libraries.policycenter_helpers import PolicyCenterHelpers


def test_parse_legacy_label_value_block():
    helper = PolicyCenterHelpers()
    text = 'Registration number:-HVG-300\nOwnership Model:-Other'
    parsed = helper.parse_legacy_label_value_block(text)
    assert parsed['Registration number'] == 'HVG-300'
    assert parsed['Ownership Model'] == 'Other'


def test_relative_date_format():
    helper = PolicyCenterHelpers()
    value = helper.relative_date('dd.MM.yyyy', 0)
    assert len(value) == 10
    assert value[2] == '.'
    assert value[5] == '.'
