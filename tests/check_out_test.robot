*** Settings ***
Library          SeleniumLibrary
Library          Collections
Resource         ../resources/pages/login_page.robot
Resource         ../resources/pages/products_page.robot
Resource         ../resources/pages/cart_page.robot
Resource         ../resources/pages/check_out_page.robot
Resource         ../common/Common_keywords.robot.resource

Suite Setup      Setup Checkout Suite
Suite Teardown   Close Test Browser
Test Teardown    Take Failure Screenshot

*** Variables ***
${YAML_PATH}    test-data/test_data.yaml
${DATA}         &{EMPTY}
${SELECTED}     &{EMPTY}

*** Keywords ***
Setup Checkout Suite
    [Documentation]    Load YAML, open browser, login as standard_user.
    ${data}=    Load Test Data    ${YAML_PATH}
    Set Suite Variable    ${DATA}    ${data}
    Open Browser To SauceDemo    ${DATA}[base_url]
    Login As User
    ...    ${DATA}[valid_users][standard_user][username]
    ...    ${DATA}[valid_users][standard_user][password]
    Verify Successful Login
    ${count}=         Convert To Integer    ${DATA}[product_selection][products_to_select]
    ${result}=        Select Random Products And Get Data    ${count}
    Set Suite Variable    ${SELECTED}    ${result}

*** Test Cases ***
TC-08 Add Products And Proceed To Checkout
    [Documentation]    Randomly select 4 products, add to cart, go to checkout.
    [Tags]    checkout    TC-08
    ${count}=         Convert To Integer    ${DATA}[product_selection][products_to_select]
    ${result}=        Select Random Products And Get Data    ${count}
    Set Suite Variable    ${SELECTED}    ${result}
    Add Selected Products To Cart         ${result}[indices]
    Verify Cart Badge Count               ${count}
    Go To Cart
    Verify Cart Item Count                ${count}
    Proceed To Checkout

TC-08 Fill Checkout Information And Continue
    [Documentation]    Enter user details on step-1 and proceed to overview.
    [Tags]    checkout    TC-08
    Go To    ${DATA}[base_url]/inventory.html
    Add Selected Products To Cart         ${SELECTED}[indices]
    Go To Cart
    Proceed To Checkout
    Fill Checkout Information
    ...    ${DATA}[checkout_info][first_name]
    ...    ${DATA}[checkout_info][last_name]
    ...    ${DATA}[checkout_info][postal_code]
    Click Continue

TC-08 Verify Order Summary Matches Cart
    [Documentation]    All selected products must appear in the order overview.
    [Tags]    checkout    TC-08
    Go To    ${DATA}[base_url]/inventory.html
    Add Selected Products To Cart         ${SELECTED}[indices]
    Go To Cart
    Proceed To Checkout
    Fill Checkout Information
    ...    ${DATA}[checkout_info][first_name]
    ...    ${DATA}[checkout_info][last_name]
    ...    ${DATA}[checkout_info][postal_code]
    Click Continue
    Verify Overview Matches Cart          ${SELECTED}[names]

TC-08 Capture Order Summary Screenshot
    [Documentation]    Screenshot of order overview saved to results folder.
    [Tags]    checkout    TC-08
    Capture Order Summary Screenshot

TC-08 Finish Order And Verify Confirmation
    [Documentation]    Complete the order and assert thank-you message.
    [Tags]    checkout    TC-08
    Go To    ${DATA}[base_url]/inventory.html
    # Navigate through full flow independently
    Add Selected Products To Cart    ${SELECTED}[indices]
    Go To Cart
    Proceed To Checkout
    Fill Checkout Information
    ...    ${DATA}[checkout_info][first_name]
    ...    ${DATA}[checkout_info][last_name]
    ...    ${DATA}[checkout_info][postal_code]
    Click Continue
    Click Finish
    Verify Order Confirmation    ${DATA}[messages][order_confirmation]