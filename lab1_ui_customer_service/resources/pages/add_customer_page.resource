*** Settings ***
Resource          ${CURDIR}/../keywords/safe_actions.resource
Documentation     Page Object : formulaire d'ajout d'un client (add-customer.html).
Library           SeleniumLibrary


*** Variables ***
${ADD_PAGE_URL_PART}       add-customer.html
${ADD_EMAIL_FIELD}         id=EmailAddress
${ADD_FIRST_NAME_FIELD}    id=FirstName
${ADD_LAST_NAME_FIELD}     id=LastName
${ADD_CITY_FIELD}          id=City
${ADD_STATE_LIST}          id=StateOrRegion
${ADD_PROMOTION_CHECKBOX}  css=input[type='checkbox']
${ADD_SUBMIT_BUTTON}       xpath=//button[@type='submit' or normalize-space(.)='Submit']
${ADD_CANCEL_BUTTON}       xpath=//a[normalize-space(.)='Cancel'] | //button[normalize-space(.)='Cancel']
${SUCCESS_TEXT}            Success


*** Keywords ***
Add Customer Page Should Be Displayed
    Wait Until Location Contains    ${ADD_PAGE_URL_PART}
    Wait Until Element Is Visible   ${ADD_EMAIL_FIELD}

Fill Customer Form
    [Arguments]    ${customer}
    Input Text                   ${ADD_EMAIL_FIELD}         ${customer}[email]
    Input Text                   ${ADD_FIRST_NAME_FIELD}    ${customer}[first_name]
    Input Text                   ${ADD_LAST_NAME_FIELD}     ${customer}[last_name]
    Input Text                   ${ADD_CITY_FIELD}          ${customer}[city]
    Select From List By Index    ${ADD_STATE_LIST}          ${customer}[state_index]
    Select Gender                ${customer}[gender]
    IF    ${customer}[promotion]
        Select Checkbox Safely    ${ADD_PROMOTION_CHECKBOX}
    END

Select Gender
    [Arguments]    ${gender}
    Click Element Safely    xpath=//input[@type='radio' and (@value='${gender}' or @id='gender-${gender}')]

Submit Customer Form
    Click Element Safely    ${ADD_SUBMIT_BUTTON}

Customer Success Page Should Be Displayed
    Wait Until Page Contains    ${SUCCESS_TEXT}

Cancel Customer Form
    Click Element Safely    ${ADD_CANCEL_BUTTON}
