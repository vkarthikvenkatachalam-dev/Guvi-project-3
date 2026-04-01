*** Settings ***
Library          SeleniumLibrary
Library          Collections
Library          String
Library          ${CURDIR}/../../common/random_utils.py

*** Variables ***
# ── Locators ─────────────────────────────────────────────────
${BTN_MENU}                 id=react-burger-menu-btn
${BTN_LOGOUT}               id=logout_sidebar_link
${BTN_RESET}                id=reset_sidebar_link
${ICON_CART}                css=.shopping_cart_link
${LBL_CART_BADGE}           css=.shopping_cart_badge
${DDL_SORT}                 css=.product_sort_container
${LIST_PRODUCTS}            css=.inventory_item
${LBL_PRODUCT_NAME}         css=.inventory_item_name
${LBL_PRODUCT_PRICE}        css=.inventory_item_price
${BTN_ADD_TO_CART}          css=.btn_inventory

*** Keywords ***
Verify Cart Icon Is Visible
    [Documentation]    Assert the shopping cart icon is displayed on products page.
    Wait Until Element Is Visible    ${ICON_CART}    timeout=5s
    Element Should Be Visible        ${ICON_CART}

Get All Product Names
    [Documentation]    Return a list of all product name strings on the page.
    Wait Until Element Is Visible    ${LIST_PRODUCTS}    timeout=10s
    ${name_elements}=    Get WebElements    ${LBL_PRODUCT_NAME}
    ${names}=    Create List
    FOR    ${el}    IN    @{name_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${names}    ${text}
    END
    RETURN    ${names}

Get All Product Prices
    [Documentation]    Return a list of all product price strings on the page.
    ${price_elements}=    Get WebElements    ${LBL_PRODUCT_PRICE}
    ${prices}=    Create List
    FOR    ${el}    IN    @{price_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${prices}    ${text}
    END
    RETURN    ${prices}

Select Random Products And Get Data
    [Documentation]    Randomly select ${count} products from the page.
    ...                Returns a dict with keys: indices, names, prices.
    [Arguments]    ${count}=4
    ${all_names}=     Get All Product Names
    ${all_prices}=    Get All Product Prices
    ${total}=         Get Length    ${all_names}
    ${indices}=       Get Random Indices    ${total}    ${count}
    ${selected_names}=     Create List
    ${selected_prices}=    Create List
    FOR    ${idx}    IN    @{indices}
        Append To List    ${selected_names}     ${all_names}[${idx}]
        Append To List    ${selected_prices}    ${all_prices}[${idx}]
    END
    Log    Selected Products: ${selected_names}
    Log    Selected Prices: ${selected_prices}
    &{result}=    Create Dictionary
    ...    indices=${indices}
    ...    names=${selected_names}
    ...    prices=${selected_prices}
    RETURN    ${result}

Add Product To Cart By Index
    [Documentation]    Click "Add to cart" for the product at the given 0-based index.
    [Arguments]    ${index}
    Wait Until Element Is Visible    ${BTN_ADD_TO_CART}    timeout=10s
    ${add_buttons}=    Get WebElements    ${BTN_ADD_TO_CART}
    Click Element    ${add_buttons}[${index}]

Add Selected Products To Cart
    [Documentation]    Reset cart state then add all products by index.
    [Arguments]    ${indices}
    Reset App State Before Adding
    FOR    ${idx}    IN    @{indices}
        Add Product To Cart By Index    ${idx}
    END


Get Cart Badge Count
    [Documentation]    Return the integer count shown on the cart badge.
    Wait Until Element Is Visible    ${LBL_CART_BADGE}    timeout=5s
    ${badge_text}=    Get Text    ${LBL_CART_BADGE}
    ${count}=         Convert To Integer    ${badge_text}
    RETURN    ${count}

Verify Cart Badge Count
    [Documentation]    Assert the cart badge equals the expected number.
    [Arguments]    ${expected_count}
    ${actual}=    Get Cart Badge Count
    Should Be Equal As Integers    ${actual}    ${expected_count}

Select Sort Option
    [Documentation]    Choose a sort option from the dropdown by visible label.
    [Arguments]    ${label}
    Select From List By Label    ${DDL_SORT}    ${label}
    Wait Until Element Is Visible    ${LIST_PRODUCTS}    timeout=10s

Get Product Names In Current Order
    [Documentation]    Return product names as they appear on screen.
    ${names}=    Get All Product Names
    RETURN    ${names}

Verify Sort Order Name A To Z
    [Documentation]    Assert product names are in ascending alphabetical order.
    ${names}=    Get Product Names In Current Order
    ${sorted}=    Copy List    ${names}
    Sort List    ${sorted}
    Lists Should Be Equal    ${names}    ${sorted}

Verify Sort Order Name Z To A
    [Documentation]    Assert product names are in descending alphabetical order.
    ${names}=    Get Product Names In Current Order
    ${reversed}=    Copy List    ${names}
    Sort List    ${reversed}
    Reverse List    ${reversed}
    Lists Should Be Equal    ${names}    ${reversed}

Verify Sort Order Price Low To High
    [Documentation]    Assert product prices are in ascending numeric order.
    ${prices}=    Get All Product Prices
    ${numeric}=    Create List
    FOR    ${p}    IN    @{prices}
        ${val}=    Remove String    ${p}    $
        ${num}=    Convert To Number    ${val}
        Append To List    ${numeric}    ${num}
    END
    ${sorted}=    Copy List    ${numeric}
    Sort List    ${sorted}
    Lists Should Be Equal    ${numeric}    ${sorted}

Verify Sort Order Price High To Low
    [Documentation]    Assert product prices are in descending numeric order.
    ${prices}=    Get All Product Prices
    ${numeric}=    Create List
    FOR    ${p}    IN    @{prices}
        ${val}=    Remove String    ${p}    $
        ${num}=    Convert To Number    ${val}
        Append To List    ${numeric}    ${num}
    END
    ${sorted}=    Copy List    ${numeric}
    Sort List    ${sorted}
    Reverse List    ${sorted}
    Lists Should Be Equal    ${numeric}    ${sorted}

Open Menu
    [Documentation]    Click the hamburger menu button and wait for sidebar.
    Click Element    ${BTN_MENU}
    Wait Until Element Is Visible    ${BTN_LOGOUT}    timeout=5s

Logout
    [Documentation]    Open menu and click Logout.
    Open Menu
    Click Element    ${BTN_LOGOUT}
    Wait Until Element Is Visible    id=login-button    timeout=5s

Reset App State
    [Documentation]    Open menu, click Reset App State, then close the menu.
    Open Menu
    Click Element    ${BTN_RESET}
    Wait Until Element Is Visible    css=.bm-cross-button    timeout=5s
    Click Element    css=.bm-cross-button
    Wait Until Element Is Not Visible    css=.bm-menu-wrap[aria-hidden="false"]    timeout=5s

Reset App State Before Adding
    [Documentation]    Reset cart state then add products fresh.
    Reset App State
    Reload Page
    Wait Until Element Is Visible    css=.inventory_list    timeout=10s



