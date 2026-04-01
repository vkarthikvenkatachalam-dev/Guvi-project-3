*** Settings ***
Library          SeleniumLibrary
Library          Collections
Resource         ../resources/pages/login_page.robot
Resource         ../resources/pages/products_page.robot
Resource         ../common/Common_keywords.robot.resource

Suite Setup      Setup Login Suite
Suite Teardown   Close Test Browser
Test Setup       Open SauceDemo     ${DATA}[base_url]
Test Teardown    Take Failure Screenshot

*** Variables ***
${YAML_PATH}    test-data/test_data.yaml
${DATA}         &{EMPTY}

*** Keywords ***
Setup Login Suite
    [Documentation]    Load YAML data and open browser once for the suite.
    ${data}=    Load Test Data    ${YAML_PATH}
    Set Suite Variable    ${DATA}    ${data}
    Open Browser To SauceDemo    ${DATA}[base_url]

*** Test Cases ***
TC-01 Login As Standard User
    [Documentation]    Verify standard_user can login and reach the inventory page.
    [Tags]    login    positive    TC-01
    Login As User    ${DATA}[valid_users][standard_user][username]
    ...              ${DATA}[valid_users][standard_user][password]
    Verify Successful Login
    Logout


TC-01 Login As Performance Glitch User
    [Documentation]    Verify performance_glitch_user can login (may be slow).
    [Tags]    login    positive    TC-01
    Login As User    ${DATA}[valid_users][performance_glitch_user][username]
    ...              ${DATA}[valid_users][performance_glitch_user][password]
    Verify Successful Login
    Logout

TC-01 Login As Problem User
    [Documentation]    Verify problem_user can login.
    [Tags]    login    positive    TC-01
    Login As User    ${DATA}[valid_users][problem_user][username]
    ...              ${DATA}[valid_users][problem_user][password]
    Verify Successful Login
    Logout

TC-01 Login As Error User
    [Documentation]    Verify error_user can login successfully.
    [Tags]    login    positive    TC-01
    Login As User    ${DATA}[valid_users][error_user][username]
    ...              ${DATA}[valid_users][error_user][password]
    Verify Successful Login
    Logout

TC-01 Login As Visual User
    [Documentation]    Verify visual_user can login successfully.
    [Tags]    login    positive    TC-01
    Login As User    ${DATA}[valid_users][visual_user][username]
    ...              ${DATA}[valid_users][visual_user][password]
    Verify Successful Login
    Logout

TC-01 Login As Locked Out User
    [Documentation]    Verify locked_out_user gets the correct error message.
    [Tags]    login    negative    TC-01
    Login As User    ${DATA}[locked_out_user][username]
    ...              ${DATA}[locked_out_user][password]
    Verify Login Error Message    ${DATA}[locked_out_user][expected_error]

TC-02 Login With Invalid Username And Password
    [Documentation]    Non-existent credentials should show mismatch error.
    [Tags]    login    negative    TC-02
    Login As User
    ...    ${DATA}[invalid_credentials][0][username]
    ...    ${DATA}[invalid_credentials][0][password]
    Verify Login Error Message    ${DATA}[invalid_credentials][0][expected_error]

TC-02 Login With Empty Username And Password
    [Documentation]    Blank form should show 'Username is required'.
    [Tags]    login    negative    TC-02
    Login As User
    ...    ${DATA}[invalid_credentials][1][username]
    ...    ${DATA}[invalid_credentials][1][password]
    Verify Login Error Message    ${DATA}[invalid_credentials][1][expected_error]

TC-02 Login With Empty Password
    [Documentation]    Valid username but blank password shows 'Password is required'.
    [Tags]    login    negative    TC-02
    Login As User
    ...    ${DATA}[invalid_credentials][2][username]
    ...    ${DATA}[invalid_credentials][2][password]
    Verify Login Error Message    ${DATA}[invalid_credentials][2][expected_error]

TC-03 Verify Logout Redirects To Login Page
    [Documentation]    Logout via hamburger menu must return user to login page.
    [Tags]    logout    positive    TC-03
    Login As User    ${DATA}[valid_users][standard_user][username]
    ...              ${DATA}[valid_users][standard_user][password]
    Verify Successful Login
    Logout
    Wait Until Element Is Visible    id=login-button    timeout=5s
    Location Should Contain    ${DATA}[base_url]


