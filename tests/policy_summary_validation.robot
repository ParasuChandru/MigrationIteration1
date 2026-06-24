*** Settings ***
Resource   ../resources/keywords/common_keywords.robot
Resource   ../resources/keywords/policycenter_keywords.robot
Resource   ../resources/keywords/policycenter_submission_template.robot
Variables  ../data/yaml/policy_summary_validation.yaml

*** Test Cases ***
Validate Bound Submission Summary Template
    [Documentation]    Reusable validation template for bound submission summary flow.
    [Tags]    template    summary    policycenter
    Log    This template suite is intended to be called after a submission is bound.
    Log    Expected summary header: ${summary_validation.expected_summary_header}
    Log    Summary validation flow keyword is available but requires a live bound submission context.
