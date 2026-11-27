*** Settings ***
Documentation     Page Object : liste des clients (customers.html).
Library           SeleniumLibrary
Resource          ${CURDIR}/../keywords/safe_actions.resource


*** Variables ***
${CUSTOMERS_HEADING}          Our Happy Customers
${CUSTOMERS_PAGE_URL_PART}    customers.html
${CUSTOMERS_ROWS}             xpath=//table//tbody//tr[td]
${NEW_CUSTOMER_BUTTON}        id=new-customer
${LOGOUT_LINK}    xpath=//a[contains(normalize-space(.),'Sign Out') or contains(normalize-space(.),'Logout') or contains(normalize-space(.),'Log out') or contains(normalize-space(.),'Log Out')]


*** Keywords ***
Customers Page Should Be Displayed
    Wait Until Location Contains    ${CUSTOMERS_PAGE_URL_PART}
    Wait Until Page Contains        ${CUSTOMERS_HEADING}

Customers Grid Should Have Multiple Rows
    [Documentation]    1005 - « Challenge: how will we test this? » : on compte les lignes de données
    ...                (hors en-tête) avec Get Element Count et on exige > 1.
    Wait Until Element Is Visible    ${CUSTOMERS_ROWS}
    ${count}=    Get Element Count    ${CUSTOMERS_ROWS}
    Should Be True    ${count} > 1    La grille ne contient que ${count} ligne(s) client.

Click New Customer Button
    Wait Until Element Is Visible    ${NEW_CUSTOMER_BUTTON}
    Click Element    ${NEW_CUSTOMER_BUTTON}

Click Logout Link
    Wait Until Element Is Visible    ${LOGOUT_LINK}
    Click Element Safely    ${LOGOUT_LINK}

Customer Should Be Listed
    [Arguments]    ${email}
    Page Should Contain    ${email}
