*** Settings ***
Library    SeleniumLibrary
Library    ../../libraries/browser_manager.py    WITH NAME    browser_manager
Library    ../../libraries/preflight_checks.py    WITH NAME    preflight_checks
Library    ../../libraries/policycenter_runtime.py    WITH NAME    policycenter_runtime
Library    ../../libraries/policycenter_auth.py    WITH NAME    policycenter_auth
Library    ../../libraries/config_loader.py    WITH NAME    config_loader
Library    ../../libraries/data_loader.py    WITH NAME    data_loader
Library    ../../libraries/policycenter_helpers.py    WITH NAME    policycenter_helpers
Variables  ../locators/common.yaml

*** Keywords ***
Load Environment Configuration
    [Documentation]    Load execution and environment configuration.
    ${exec}=    Get Execution Config
    ${envs}=    Get Environments
    Set Suite Variable    ${EXECUTION}    ${exec}
    Set Suite Variable    ${ENVIRONMENTS}    ${envs}

Run Preflight Validation
    [Documentation]    Validate execution config and required smoke test data before test execution.
    Validate Execution Config
    Validate Smoke Test Data

Open Browser For Application
    [Documentation]    Open browser for the requested application using YAML environment configuration.
    [Arguments]    ${app}=PC    ${environment}=${None}
    ${browser}=    Get Execution Value    browser    chrome
    ${headless}=    Get Execution Value    headless    ${False}
    ${url}=    Get Application Url    ${app}    ${environment}
    Should Not Be Empty    ${url}    No application URL configured for ${app} in ${environment}.
    Open Configured Browser    ${url}    ${browser}    ${headless}
    ${maximize}=    Get Execution Value    window_maximize    ${True}
    Run Keyword If    ${maximize}    Maximize Browser Window
    ${implicit_wait}=    Get Execution Value    implicit_wait    5
    Set Selenium Implicit Wait    ${implicit_wait} seconds
    Wait For Overlay To Clear

Authenticate To PolicyCenter
    [Documentation]    Resolve credentials, optionally run Windows auth helper, and log in to PolicyCenter.
    [Arguments]    ${username}=${EMPTY}    ${password}=${EMPTY}
    ${user}=    Resolve Credential    ${username}    PC_USERNAME    credentials.PC.username
    ${pwd}=    Resolve Credential    ${password}    PC_PASSWORD    credentials.PC.password
    Run Windows Authentication Helper If Present
    Login To PolicyCenter    ${user}    ${pwd}

Wait For Overlay To Clear
    [Documentation]    Wait until the blocking overlay is not visible.
    ${status}    ${value}=    Run Keyword And Ignore Error    Wait Until Element Is Not Visible    ${overlay}    10s
    Log    Overlay wait status: ${status}

Verify Header
    [Documentation]    Verify a page header contains the expected text.
    [Arguments]    ${locator}    ${expected}
    Verify Header Text    ${locator}    ${expected}

Open Top Menu Option
    [Documentation]    Click the top Account menu.
    Click Element    ${top_menu_account}

Select New Account Menu
    [Documentation]    Click the new account submenu.
    Click Element    ${new_account_menu}

Click Side Menu Option
    [Documentation]    Click a side menu option by visible label.
    [Arguments]    ${option}
    Wait For Overlay To Clear
    ${primary}=    Catenate    SEPARATOR=    ${side_menu_option_prefix}    ${option}    ']
    ${secondary}=    Catenate    SEPARATOR=    ${submenu_open_option_prefix}    ${option}    ']
    ${status}    ${value}=    Run Keyword And Ignore Error    Click Element    ${primary}
    Run Keyword If    '${status}' == 'FAIL'    Click Element    ${secondary}
    Wait For Overlay To Clear

Open Actions Menu
    [Documentation]    Open the actions menu.
    Click Element    ${actions_menu}

Click Actions Menu Option
    [Documentation]    Click an actions menu option by label.
    [Arguments]    ${option}
    Wait For Overlay To Clear
    Open Actions Menu
    ${locator}=    Catenate    SEPARATOR=    ${actions_menu_common_prefix}    ${option}    ']
    Click Element    ${locator}
    Wait For Overlay To Clear

Logout From PolicyCenter
    [Documentation]    Log out from PolicyCenter.
    ${status}    ${value}=    Run Keyword And Ignore Error    Click Element    ${settings_logo}
    Run Keyword If    '${status}' == 'PASS'    Click Element    ${logout_button}

Capture Failure Artifacts
    [Documentation]    Capture a screenshot on failure.
    ${enabled}=    Get Execution Value    capture_screenshot_on_failure    ${True}
    Run Keyword If    ${enabled}    Capture Page Screenshot

Close Test Browser
    [Documentation]    Close the browser.
    ${should_close}=    Get Execution Value    close_browser_on_teardown    ${True}
    Run Keyword If    ${should_close}    Close Browser
