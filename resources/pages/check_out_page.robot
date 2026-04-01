*** Settings ***

Library          SeleniumLibrary
Library          Collections

*** Variables ***
# ── Step 1 – Your Information ────────────────────────────────
${INPUT_FIRST_NAME}         id=first-name
${INPUT_LAST_NAME}          id=last-name
${INPUT_POSTAL_CODE}        id=postal-code
${BTN_CONTINUE}             id=continue
${LBL_OVERVIEW_TITLE}       css=.title
${LIST_OVERVIEW_ITEMS}      css=.cart_item
${LBL_OVERVIEW_ITEM_NAME}   css=.inventory_item_name
${LBL_OVERVIEW_ITEM_PRICE}  css=.inventory_item_price
${LBL_SUBTOTAL}             css=.summary_subtotal_label
${LBL_TAX}                  css=.summary_tax_label
${LBL_TOTAL}                css=.summary_total_label
${BTN_FINISH}               xpath=//button[@name="finish"]
${LBL_COMPLETE_HEADER}      css=.complete-header
${LBL_COMPLETE_TEXT}        css=.complete-text
${IMG_PONY_EXPRESS}         css=.pony_express

*** Keywords ***
Fill Checkout Information
    [Documentation]    Enter first name, last name, and postal code on step-1 form.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Wait Until Element Is Visible    ${INPUT_FIRST_NAME}    timeout=10s
    Input Text    ${INPUT_FIRST_NAME}    ${first_name}
    Input Text    ${INPUT_LAST_NAME}     ${last_name}
    Input Text    ${INPUT_POSTAL_CODE}   ${postal_code}

Click Continue
    [Documentation]    Submit step-1 form and wait for overview page.
    Click Button    ${BTN_CONTINUE}
    Wait Until Element Is Visible    ${LBL_OVERVIEW_TITLE}    timeout=10s
    Location Should Contain    checkout-step-two.html

Get Overview Item Names
    [Documentation]    Return list of product names shown in the order overview.
    ${name_elements}=    Get WebElements    ${LBL_OVERVIEW_ITEM_NAME}
    ${names}=    Create List
    FOR    ${el}    IN    @{name_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${names}    ${text}
    END
    RETURN    ${names}

Get Overview Item Prices
    [Documentation]    Return list of product prices shown in the order overview.
    ${price_elements}=    Get WebElements    ${LBL_OVERVIEW_ITEM_PRICE}
    ${prices}=    Create List
    FOR    ${el}    IN    @{price_elements}
        ${text}=    Get Text    ${el}
        Append To List    ${prices}    ${text}
    END
    RETURN    ${prices}


Get Order Summary Totals
    [Documentation]    Return a dict with subtotal, tax, and total label strings.
    ${subtotal}=    Get Text    ${LBL_SUBTOTAL}
    ${tax}=         Get Text    ${LBL_TAX}
    ${total}=       Get Text    ${LBL_TOTAL}
    &{summary}=    Create Dictionary
    ...    subtotal=${subtotal}
    ...    tax=${tax}
    ...    total=${total}
    RETURN    ${summary}

Capture Order Summary Screenshot
    [Documentation]    Take a PNG screenshot of the order overview page.
    Capture Page Screenshot    ${OUTPUT_DIR}/order_summary.png
    Log    Screenshot saved to order_summary.png

Verify Overview Matches Cart
    [Documentation]    Assert overview contains all products that were added to cart.
    [Arguments]    ${expected_names}
    ${overview_names}=    Get Overview Item Names
    FOR    ${name}    IN    @{expected_names}
        List Should Contain Value    ${overview_names}    ${name}
    END

Click Finish
    [Documentation]    Click the Finish button and wait for confirmation page.
    Click Button    ${BTN_FINISH}
    Wait Until Element Is Visible    ${LBL_COMPLETE_HEADER}    timeout=10s
    Location Should Contain    checkout-complete.html

Verify Order Confirmation
    [Documentation]    Assert the thank-you header matches the expected message.
    [Arguments]    ${expected_message}
    ${header_text}=    Get Text    ${LBL_COMPLETE_HEADER}
    Should Be Equal As Strings    ${header_text}    ${expected_message}
    Log    Order confirmed: ${header_text}

Complete Full Checkout
    [Documentation]    All-in-one: fill info → continue → screenshot → finish → verify.
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    ...            ${expected_names}    ${confirmation_msg}
    Fill Checkout Information    ${first_name}    ${last_name}    ${postal_code}
    Click Continue
    Verify Overview Matches Cart    ${expected_names}
    Capture Order Summary Screenshot
    Click Finish
    Verify Order Confirmation    ${confirmation_msg}

