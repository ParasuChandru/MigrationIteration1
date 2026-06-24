*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/keywords/common_keywords.robot
Resource   ../resources/keywords/policycenter_keywords.robot
Variables  ../data/yaml/motor_smoke.yaml
Suite Setup       Live Smoke Suite Setup
Test Setup        Live Smoke Test Setup
Test Teardown     Live Smoke Test Teardown

*** Keywords ***
Live Smoke Suite Setup
    [Documentation]    Load configuration and validate prerequisites for live execution.
    Load Environment Configuration
    Run Preflight Validation

Live Smoke Test Setup
    [Documentation]    Launch browser, open AUT, and authenticate before each live smoke test.
    Open Browser For Application    ${application.code}    ${application.environment}
    Authenticate To PolicyCenter    ${credentials.username}    ${credentials.password}
    Verify My Activities Page

Live Smoke Test Teardown
    [Documentation]    Capture artifacts and close the browser after each live smoke test.
    Run Keyword If Test Failed    Capture Failure Artifacts
    Run Keyword And Ignore Error    Logout From PolicyCenter
    Close Test Browser

*** Test Cases ***
PC Motor Smoke Test Motor Create Policy Using Annual Billing Type
    [Documentation]    Migrated PolicyCenter motor smoke flow using currently available reusable keywords and locators.
    [Tags]    smoke    regression    policycenter    motor
    Open Top Menu Option
    Select New Account Menu
    Verify Enter Account Information Page
    Search Account Holder    ${account.first_name}    ${account.last_name}
    Create New Account Of Type    ${metadata.account_type}
    Search Address Book By EID    ${account.search_type}    ${account.eid}
    Verify Create Account Page
    Update Created Account
    Verify Account File Summary Page
    Open New Submission Action
    Verify New Submissions Page
    Select Insurance Product    ${metadata.insurance_type}
    Verify Policy Info Page
    Complete Policy Info And Continue    ${policy.salesperson_id}
    Verify Motor Coverables Page
    Open Motor Add Vehicle Dialog
    Run Trafi Vehicle Search
    Fill Vehicle Details From Rule Data    1    ${vehicle.details_block}
    Fill Vehicle Details From Rule Data    2    ${vehicle.secondary_details_block}
    Open Vehicle Roles Tab
    Add Existing Policy Holder As Owner
    Fill Vehicle Roles Details    1    ${vehicle_roles.details_block}
    Open Coverages Tab
    Select Coverage Proposal    ${vehicle.coverage_proposal}
    Open Bonus Tab
    Select Bonus Dropdown Option    ${bonus.permission_to_use_vvh}
    Confirm Vehicle Details
    Verify Motor Coverables Page
    Proceed To Risk Analysis
    Verify Risk Analysis Page
    Continue From Risk Analysis
    Verify Policy Review Page
    Rate Policy
    Verify Quote Page
    Finish Quote
    Verify Payments Page
    Select Payment Plan    ${metadata.installment_plan}
    Return To Quote Screen
    Verify Quote Page
    Bind And Issue Policy    2
    Verify Submission Bound Page
    Open Issued Policy Summary
    Verify Summary Page
