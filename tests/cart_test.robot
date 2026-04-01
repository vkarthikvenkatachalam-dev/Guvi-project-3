*** Settings ***
Library          SeleniumLibrary
Library          Collections
Resource         ../resources/pages/login_page.robot
Resource         ../resources/pages/products_page.robot
Resource         ../resources/pages/cart_page.robot
Resource         ../common/Common_keywords.robot.resource

Suite Setup      Setup Cart Suite
Suite Teardown   Close Test Browser
Test Teardown    Take Failure Screenshot

*** Variables ***
${YAML_PATH}    test-data/test_data.yaml
${DATA}         &{EMPTY}
${SELECTED}     ${EMPTY}

*** Keywords ***
Setup Cart Suite
    [Documentation]    Load YAML, open browser, login as standard_user.
    ${data}=    Load Test Data    ${YAML_PATH}
    Set Suite Variable    ${DATA}    ${data}
    Open Browser To SauceDemo    ${DATA}[base_url]
    Login As User
    ...    ${DATA}[valid_users][standard_user][username]
    ...    ${DATA}[valid_users][standard_user][password]
     ${count}=         Set Variable     ${DATA}[product_selection][products_to_select]
     ${result}=        Select Random Products And Get Data    ${count}
     Set Suite Variable    ${SELECTED}  ${result}
     Add Selected Products To Cart      ${result}[indices]

*** Test Cases ***
TC-06 Add Four Random Products And Verify Badge Count
    [Documentation]    Randomly add 4 products; cart badge must show 4.
    [Tags]    cart    add    TC-06
    ${count}=    Set Variable    ${DATA}[product_selection][products_to_select]
    ${result}=   Select Random Products And Get Data    ${count}
    Set Suite Variable    ${SELECTED}    ${result}
    Add Selected Products To Cart    ${result}[indices]
    Verify Cart Badge Count    ${count}


TC-07 Navigate To Cart And Verify Item Count
    [Documentation]    Cart page must list exactly 4 items.
    [Tags]    cart    validate    TC-07
    Go To Cart
    ${expected}=    Set Variable    ${DATA}[product_selection][products_to_select]
    Verify Cart Item Count    ${expected}
    Verify Cart Contains Products    ${SELECTED}[names]

TC-07 Verify Cart Product Names Match Selected Products
    [Documentation]    Every randomly-selected product name must appear in the cart.
    [Tags]    cart    validate    TC-07
    Verify Cart Contains Products    ${SELECTED}[names]

TC-07 Verify Cart Product Prices Match Selected Products
    [Documentation]    Both names and prices in cart must match what was selected.
    [Tags]    cart    validate    TC-07
    Verify Cart Product Details Match    ${SELECTED}[names]    ${SELECTED}[prices]


