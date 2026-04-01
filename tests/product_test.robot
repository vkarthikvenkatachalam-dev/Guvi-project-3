*** Settings ***
Library          SeleniumLibrary
Library          Collections
Resource         ../resources/pages/login_page.robot
Resource         ../resources/pages/products_page.robot
Resource         ../common/Common_keywords.robot.resource



Suite Setup      Setup Product Suite
Suite Teardown   Close Test Browser
Test Teardown    Take Failure Screenshot



*** Variables ***
${YAML_PATH}    test-data/test_data.yaml
${DATA}         &{EMPTY}
${SELECTED}     ${EMPTY}

*** Keywords ***
Setup Product Suite
    [Documentation]    Load YAML, open browser, login as standard_user.
    ${data}=    Load Test Data    ${YAML_PATH}
    Set Suite Variable    ${DATA}    ${data}
    Open Browser To SauceDemo    ${DATA}[base_url]
    Login As User
    ...    ${DATA}[valid_users][standard_user][username]
    ...    ${DATA}[valid_users][standard_user][password]
    Verify Successful Login


*** Test Cases ***
TC-04 Verify Cart Icon Is Visible After Login
    [Documentation]    The shopping cart icon must be visible on the products page.
    [Tags]    cart    visibility    TC-04
    Verify Cart Icon Is Visible



TC-05 Randomly Select Products And Log Names And Prices
    [Documentation]    Randomly pick 4 of 6 products; log names and prices.
    [Tags]    products    random    TC-05
    ${count}=    Set Variable    ${DATA}[product_selection][products_to_select]
    ${result}=   Select Random Products And Get Data    ${count}
    Set Suite Variable    ${SELECTED}    ${result}
    Log    Randomly selected names : ${result}[names]
    Log    Randomly selected prices: ${result}[prices]
    Length Should Be    ${result}[names]     ${count}
    Length Should Be    ${result}[prices]    ${count}

TC-09 Sort Products By Name A To Z
    [Documentation]    Select 'Name (A to Z)' and verify ascending order.
    [Tags]    sort    TC-09
    Select Sort Option    Name (A to Z)
    Verify Sort Order Name A To Z


TC-09 Sort Products By Name Z To A
    [Documentation]    Select 'Name (Z to A)' and verify descending order.
    [Tags]    sort    TC-09
    Select Sort Option    Name (Z to A)
    Verify Sort Order Name Z To A

TC-09 Sort Products By Price Low To High
    [Documentation]    Select 'Price (low to high)' and verify ascending price order.
    [Tags]    sort    TC-09
    Select Sort Option    Price (low to high)
    Verify Sort Order Price Low To High

TC-09 Sort Products By Price High To Low
    [Documentation]    Select 'Price (high to low)' and verify descending price order.
    [Tags]    sort    TC-09
    Select Sort Option    Price (high to low)
    Verify Sort Order Price High To Low

TC-10 Reset App State Clears Cart
    [Documentation]    Add items to cart, reset app state, verify cart badge gone.
    [Tags]    reset    TC-10
    ${indices}=    Create List    ${0}    ${1}
    Add Selected Products To Cart    ${indices}
    Verify Cart Badge Count    2
    Reset App State
    Reload Page
    Wait Until Element Is Visible    css=.inventory_list    timeout=10s
    Page Should Not Contain Element    css=.shopping_cart_badge


