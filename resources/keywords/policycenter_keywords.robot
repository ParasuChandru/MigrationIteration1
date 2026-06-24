*** Settings ***
Library    SeleniumLibrary
Library    ../../libraries/policycenter_helpers.py    WITH NAME    policycenter_helpers
Library    ../../libraries/policycenter_runtime.py    WITH NAME    policycenter_runtime
Resource   common_keywords.robot
Resource   ../pages/policycenter_pages.robot

*** Keywords ***
Verify My Activities Page
    [Documentation]    Verify the My Activities landing page is visible.
    Verify Header    ${my_activities_header}    My Activities

Verify Enter Account Information Page
    [Documentation]    Verify Enter Account Information page.
    Verify Header    ${enter_account_information_header}    New Account

Verify Create Account Page
    [Documentation]    Verify Create Account page.
    Wait Until Page Contains Element    ${create_account_header}
    Wait For Overlay To Clear

Verify Account File Summary Page
    [Documentation]    Verify Account File Summary page.
    Verify Header    ${account_file_summary_header}    Account File Summary

Verify New Submissions Page
    [Documentation]    Verify New Submissions page.
    Verify Header    ${new_submissions_header}    New Submissions

Verify Policy Info Page
    [Documentation]    Verify Policy Info page.
    Verify Header    ${policy_info_header}    Policy Info

Verify Motor Coverables Page
    [Documentation]    Verify Motor Coverables page.
    Verify Header    ${motor_coverables_header}    Coverables of Policy

Verify Risk Analysis Page
    [Documentation]    Verify Risk Analysis page.
    Verify Header    ${risk_analysis_header}    Risk Analysis

Verify Policy Review Page
    [Documentation]    Verify Policy Review page.
    Verify Header    ${policy_review_header}    Policy Review

Verify Quote Page
    [Documentation]    Verify Quote page.
    Verify Header    ${quote_header}    Quote

Verify Payments Page
    [Documentation]    Verify Payments page.
    Verify Header    ${payment_page_header}    Payment

Verify Submission Bound Page
    [Documentation]    Verify Submission Bound page.
    Verify Header    ${submission_bound_header}    Job Complete

Verify Summary Page
    [Documentation]    Verify Summary page.
    Verify Header    ${summary_header}    Summary

Search Account Holder
    [Documentation]    Search the account holder by first and last name.
    [Arguments]    ${first_name}    ${last_name}
    Input Text    ${first_name_textbox}    ${first_name}
    Input Text    ${last_name_textbox}    ${last_name}
    Click Element    ${gw_search_button}
    Wait For Overlay To Clear

Create New Account Of Type
    [Documentation]    Create a new account of the requested type.
    [Arguments]    ${account_type}
    Click Element    ${create_new_account_button}
    ${locator}=    Build Exact Text Locator    ${account_type_menu_prefix}    ${account_type}
    Wait Until Element Is Visible    ${locator}    10s
    Click Element    ${locator}
    Wait For Overlay To Clear

Search Address Book By EID
    [Documentation]    Search address book and select the matching contact by EID.
    [Arguments]    ${type_value}    ${eid}
    Wait Until Element Is Visible    ${type_dropdown}    10s
    Select From List By Label    ${type_dropdown}    ${type_value}
    Wait Until Element Is Visible    ${eid_text_field}    10s
    Input Text    ${eid_text_field}    ${eid}
    Click Element    ${search_addressbook_button}
    Wait Until Page Contains Element    ${contacts_search_rows}    15s
    Wait For Overlay To Clear
    Select Matching Address Book Contact By EID    ${eid}

Select Matching Address Book Contact By EID
    [Documentation]    Select matching address book contact by EID using legacy table logic.
    [Arguments]    ${eid}
    ${matched}=    Set Variable    ${False}
    FOR    ${i}    IN RANGE    2    31
        ${eid_locator}=    Catenate    SEPARATOR=    ${contacts_search_rows}[    ${i}    ${contacts_eid_suffix}
        ${select_locator}=    Catenate    SEPARATOR=    ${contacts_search_rows}[    ${i}    ${select_button_suffix}
        ${status}    ${value}=    Run Keyword And Ignore Error    Get Text    ${eid_locator}
        IF    '${status}' == 'PASS' and '${eid}' in '''${value}'''
            Click Element    ${select_locator}
            ${matched}=    Set Variable    ${True}
            Exit For Loop
        END
    END
    Should Be True    ${matched}    No address book contact matched EID ${eid}.
    Wait For Overlay To Clear

Update Created Account
    [Documentation]    Click update on create account page.
    Click Element    ${update_button}

Open New Submission Action
    [Documentation]    Open the New Submission action.
    Click Actions Menu Option    New Submission

Select Insurance Product
    [Documentation]    Select the requested insurance product.
    [Arguments]    ${insurance_type}
    ${locator}=    Catenate    SEPARATOR=    ${insurance_type_prefix}    ${insurance_type}    ${insurance_type_suffix}
    Click Element    ${locator}

Complete Policy Info And Continue
    [Documentation]    Populate salesperson and continue from policy info.
    [Arguments]    ${salesperson_id}
    Click Element    ${salesperson_search_icon}
    Wait Until Element Is Visible    ${salesperson_id_input}    10s
    Input Text    ${salesperson_id_input}    ${salesperson_id}
    Click Element    ${salesperson_search_button}
    Wait For Overlay To Clear
    Wait Until Element Is Visible    ${salesperson_select_button}    10s
    Click Element    ${salesperson_select_button}
    Wait For Overlay To Clear
    Click Element    ${next_submission_button}
    Wait For Overlay To Clear

Open Motor Add Vehicle Dialog
    [Documentation]    Open add vehicle dialog.
    Click Element    ${add_button}

Run Trafi Vehicle Search
    [Documentation]    Execute Trafi search.
    Click Element    ${trafi_search_link}
    Wait For Overlay To Clear
    Sleep    1s

Open Vehicle Roles Tab
    [Documentation]    Navigate to vehicle roles tab.
    Click Element    ${vehicle_roles_button}

Add Existing Policy Holder As Owner
    [Documentation]    Add existing policy holder as owner.
    Click Element    ${add_owner_dropdown}
    Sleep    2.5s
    Mouse Over    ${existing_vehicle_owner_option}
    Sleep    2.5s
    Click Element    ${existing_policy_holder_option}
    Wait For Overlay To Clear

Open Coverages Tab
    [Documentation]    Navigate to coverages tab.
    Click Element    ${coverages_button}

Select Coverage Proposal
    [Documentation]    Select coverage proposal from dropdown.
    [Arguments]    ${coverage_proposal}
    Wait Until Element Is Visible    ${coverage_proposal_dropdown}    10s
    Select From List By Label    ${coverage_proposal_dropdown}    ${coverage_proposal}
    Sleep    5s

Open Bonus Tab
    [Documentation]    Navigate to bonus tab.
    Click Element    ${bonus_button}

Select Bonus Dropdown Option
    [Documentation]    Select permission to use VVH.
    [Arguments]    ${option}
    Fill Fields From Legacy Block    Permission to use VVH:-${option}

Confirm Vehicle Details
    [Documentation]    Confirm vehicle details dialog.
    Click Element    ${ok_button}
    Wait For Overlay To Clear

Proceed To Risk Analysis
    [Documentation]    Continue from coverables page.
    Click Element    ${next_button}
    Wait For Overlay To Clear

Continue From Risk Analysis
    [Documentation]    Continue from risk analysis page.
    Click Element    ${next_button}
    Wait For Overlay To Clear

Rate Policy
    [Documentation]    Rate policy from policy review page.
    Click Element    ${rate_button}
    Wait For Overlay To Clear

Finish Quote
    [Documentation]    Finish quote on quote page.
    Click Element    ${finish_quote_button}
    Wait For Overlay To Clear

Open Payment Screen
    [Documentation]    Open payment side menu option.
    Click Side Menu Option    Payment

Select Payment Plan
    [Documentation]    Select payment plan using legacy payment row logic.
    [Arguments]    ${payment_plan}
    ${selected}=    Select Payment Plan By Legacy Rule    ${payment_plan}    ${payment_plan_rows_prefix}    ${payment_plan_cell_middle}    ${payment_plan_cell_suffix}
    Should Be True    ${selected}    Payment plan ${payment_plan} could not be selected.
    Wait For Overlay To Clear

Return To Quote Screen
    [Documentation]    Return to quote screen from side menu.
    Click Side Menu Option    Quote
    Wait For Overlay To Clear

Bind And Issue Policy
    [Documentation]    Bind and issue policy.
    [Arguments]    ${attempts}=1
    FOR    ${index}    IN RANGE    ${attempts}
        Click Element    ${bind_options_button}
        Sleep    1.5s
        Click Element    ${issue_policy_option}
        Sleep    2s
        Accept Quote Alert If Present
        ${bound}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${submission_bound_header}    5s
        Exit For Loop If    ${bound}
    END
    Wait For Overlay To Clear

Accept Quote Alert If Present
    [Documentation]    Accept quote alert if present.
    ${status}    ${value}=    Run Keyword And Ignore Error    Handle Alert    ACCEPT
    Log    Alert handling status: ${status}
    Wait For Overlay To Clear

Open Issued Policy Summary
    [Documentation]    Open issued policy summary from bound page.
    Wait Until Element Is Visible    ${policy_number_link}    20s
    Click Element    ${policy_number_link}
    Wait For Overlay To Clear

Fill Vehicle Details From Rule Data
    [Documentation]    Fill vehicle details using legacy label-value field population.
    [Arguments]    ${rule_no}    ${details}
    ${parsed}=    Fill Fields From Legacy Block    ${details}
    Log    Filled vehicle details for rule ${rule_no}: ${parsed}

Fill Vehicle Roles Details
    [Documentation]    Fill vehicle roles using legacy label-value field population.
    [Arguments]    ${rule_no}    ${details}
    ${parsed}=    Fill Fields From Legacy Block    ${details}
    Log    Filled vehicle roles details for rule ${rule_no}: ${parsed}
