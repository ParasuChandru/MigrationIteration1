*** Settings ***
Library    SeleniumLibrary
Library    ../../libraries/policycenter_runtime.py    WITH NAME    policycenter_runtime
Resource   common_keywords.robot
Resource   ../pages/policycenter_pages.robot

*** Keywords ***
Capture Bound Submission Identifiers
    [Documentation]    Capture policy and account identifiers from the submission bound page.
    ${policy_number}=    Read Text With Retry    ${policy_number_text}
    ${account_number}=    Read Text With Retry    ${account_number_text}
    Text Should Be Non Empty    ${policy_number}    policy_number
    Text Should Be Non Empty    ${account_number}    account_number
    Set Suite Variable    ${BOUND_POLICY_NUMBER}    ${policy_number}
    Set Suite Variable    ${BOUND_ACCOUNT_NUMBER}    ${account_number}

Open Bound Policy Summary
    [Documentation]    Open the bound policy summary from the submission bound page.
    Click Element    ${policy_number_link}

Validate Summary Page Header
    [Documentation]    Validate the summary page header.
    [Arguments]    ${expected_header}=Summary
    Verify Header    ${summary_header}    ${expected_header}

Validate Bound Submission Summary Flow
    [Documentation]    Reusable template to capture identifiers and validate the summary flow.
    [Arguments]    ${expected_header}=Summary
    Capture Bound Submission Identifiers
    Open Bound Policy Summary
    Validate Summary Page Header    ${expected_header}
