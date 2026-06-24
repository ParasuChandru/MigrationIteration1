from MigrationIteration1.libraries.policycenter_runtime import PolicyCenterRuntime


def test_build_exact_text_locator():
    runtime = PolicyCenterRuntime()
    locator = runtime.build_exact_text_locator("//div[text()='", "Issue Policy")
    assert locator == "//div[text()='Issue Policy']"


def test_build_indexed_locator():
    runtime = PolicyCenterRuntime()
    locator = runtime.build_indexed_locator("//tr[", 3, "]/td[1]")
    assert locator == "//tr[3]/td[1]"


def test_text_should_be_non_empty_pass():
    runtime = PolicyCenterRuntime()
    assert runtime.text_should_be_non_empty("ABC123", "policy_number") is True
