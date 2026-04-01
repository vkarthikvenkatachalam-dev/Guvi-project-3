*** Settings ***
Documentation    Page Object Model for the Login Page of SauceDemo.
...              Encapsulates all locators and keywords for login actions.
Library          SeleniumLibrary


*** Variables ***
${INPUT_USERNAME}       id=user-name
${INPUT_PASSWORD}       id=password
${BTN_LOGIN}            id=login-button
${LBL_ERROR}            css=h3[data-test="error"]
${LNK_ERROR_CLOSE}      css=.error-button

*** Keywords ***
Open SauceDemo
        [Documentation]    Navigate to the SauceDemo login page.
        [Arguments]    ${url}
        Go To    url=${url}
        Wait Until Element Is Visible    ${INPUT_USERNAME}      timeout=10s

Enter Username
    [Documentation]    Clear and type username into the input field.
    [Arguments]    ${username}
    Clear Element Text    ${INPUT_USERNAME}
    Input Text    ${INPUT_USERNAME}    ${username}


Enter Password
    [Documentation]    Clear and type password into the input field.
    [Arguments]    ${password}
    Clear Element Text    ${INPUT_PASSWORD}
    Input Text    ${INPUT_PASSWORD}    ${password}

Click Login Button
    [Documentation]    Click the login submit button.
    Click Button    ${BTN_LOGIN}


Login As User
    [Documentation]    Full login: enter credentials and click submit.
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button


Get Login Error Message
    [Documentation]    Wait for error banner and return its text.
    Wait Until Element Is Visible    ${LBL_ERROR}    timeout=5s
    ${error_text}=    Get Text    ${LBL_ERROR}
    RETURN    ${error_text}

Verify Login Error Message
    [Documentation]    Assert the error banner matches the expected text.
    [Arguments]    ${expected_message}
    ${actual}=    Get Login Error Message
    Should Be Equal As Strings    ${actual}    ${expected_message}

Verify Successful Login
    [Documentation]    Assert the user lands on the inventory page after login.
    Wait Until Element Is Visible    css=.inventory_list    timeout=10s
    Location Should Contain    inventory.html



