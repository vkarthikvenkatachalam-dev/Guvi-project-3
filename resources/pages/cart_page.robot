*** Settings ***
Library          SeleniumLibrary
Library          Collections

*** Variables ***
${ICON_CART}              xpath=//div[@id="shopping_cart_container"]
${LBL_PAGE_TITLE}         css=.title
${LIST_CART_ITEMS}        css=.cart_item
${LBL_CART_ITEM_NAME}     css=.inventory_item_name
${LBL_CART_ITEM_PRICE}    css=.inventory_item_price
${LBL_CART_ITEM_QTY}      css=.cart_quantity
${BTN_CHECKOUT}           id=checkout
${LBL_CART_BADGE}         css=.shopping_cart_badge

*** Keywords ***
Go To Cart
    [Documentation]    Click the cart icon and wait for the cart page to load.
    Click Element                    ${ICON_CART}
    Wait Until Element Is Visible    ${BTN_CHECKOUT}    timeout=10s
    Location Should Contain          cart.html

Get Cart Item Names
    [Documentation]    Return a list of all product names in the cart.
    ${name_elements}=    Get WebElements    ${LBL_CART_ITEM_NAME}
    ${names}=    Create List
    FOR    ${el}    IN    @{name_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${names}    ${text}
    END
    RETURN    ${names}

Get Cart Item Prices
    [Documentation]    Return a list of all product prices in the cart.
    ${price_elements}=    Get WebElements    ${LBL_CART_ITEM_PRICE}
    ${prices}=    Create List
    FOR    ${el}    IN    @{price_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${prices}    ${text}
    END
    RETURN    ${prices}

Get Cart Item Count
    [Documentation]    Return the number of line items visible in the cart.
    ${items}=    Get WebElements    ${LIST_CART_ITEMS}
    ${count}=    Get Length    ${items}
    RETURN    ${count}

Get Cart Badge Count
    [Documentation]    Return the integer count shown on the cart badge.
    Wait Until Element Is Visible    ${LBL_CART_BADGE}    timeout=10s
    ${badge_text}=    Get Text             ${LBL_CART_BADGE}
    ${count}=         Convert To Integer   ${badge_text}
    RETURN    ${count}

Verify Cart Icon Is Visible
    [Documentation]    Assert the shopping cart icon is displayed.
    Wait Until Element Is Visible    ${ICON_CART}    timeout=5s
    Element Should Be Visible        ${ICON_CART}

Verify Cart Item Count
    [Documentation]    Assert total line items in the cart equals expected count.
    [Arguments]    ${expected_count}
    ${actual}=    Get Cart Item Count
    Should Be Equal As Integers    ${actual}    ${expected_count}

Verify Cart Contains Products
    [Documentation]    Assert that every expected product name appears in the cart.
    [Arguments]    ${expected_names}
    ${cart_names}=    Get Cart Item Names
    FOR    ${name}    IN    @{expected_names}
        List Should Contain Value    ${cart_names}    ${name}
    END

Verify Cart Product Details Match
    [Documentation]    Assert cart names AND prices both match the selected data.
    [Arguments]    ${expected_names}    ${expected_prices}
    ${cart_names}=     Get Cart Item Names
    ${cart_prices}=    Get Cart Item Prices
    FOR    ${name}    IN    @{expected_names}
        List Should Contain Value    ${cart_names}    ${name}
    END
    FOR    ${price}    IN    @{expected_prices}
        List Should Contain Value    ${cart_prices}    ${price}
    END

Proceed To Checkout
    [Documentation]    Click Checkout and verify step-1 page loads.
    Click Button                     ${BTN_CHECKOUT}
    Wait Until Element Is Visible    id=first-name    timeout=10s
    Location Should Contain          checkout-step-one.html


