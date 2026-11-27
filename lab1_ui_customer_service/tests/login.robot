*** Settings ***
Documentation     Feature « Login » du cahier « Customer Service Test Cases ».
Resource          ../resources/keywords/common.resource
Resource          ../resources/pages/home_page.resource
Resource          ../resources/pages/login_page.resource
Resource          ../resources/pages/customers_page.resource
Test Setup        Open Customer Service Home
Test Teardown     Close Customer Service
Test Tags         feature:login


*** Test Cases ***
TC1002 Login Should Succeed With Valid Credentials
    [Documentation]    Cahier 1002 | Smoke | niveau acceptation | priorité haute.
    [Tags]    TC1002    smoke    acceptance    priority:high
    Click Login Link
    Login Page Should Be Displayed
    Type Valid Credentials
    Submit Login Form
    Customers Page Should Be Displayed

TC1003 Login Should Fail With Missing Credentials
    [Documentation]    Cahier 1003 (1re occurrence) | Functional | niveau système | priorité moyenne.
    [Tags]    TC1003    functional    system    priority:medium
    Click Login Link
    Login Page Should Be Displayed
    Leave Credentials Empty
    Submit Login Form
    Login Page Should Be Displayed
    Page Should Not Contain    ${CUSTOMERS_HEADING}

TC1003-B Remember Me Checkbox Should Persist Email Address
    [Documentation]    Cahier 1003 (2e occurrence, ID dupliqué dans le cahier) | Functional |
    ...                niveau acceptation | priorité basse.
    [Tags]    TC1003-B    functional    acceptance    priority:low
    Click Login Link
    Login Page Should Be Displayed
    Type Valid Credentials
    Check Remember Me
    Submit Login Form
    Customers Page Should Be Displayed
    Click Logout Link
    Click Login Link
    Login Page Should Prefill Email    ${VALID_EMAIL}

TC1004 Should Be Able To Log Out
    [Documentation]    Cahier 1004 | Functional | niveau acceptation | priorité moyenne.
    [Tags]    TC1004    functional    acceptance    priority:medium
    Click Login Link
    Login Page Should Be Displayed
    Type Valid Credentials
    Submit Login Form
    Customers Page Should Be Displayed
    Click Logout Link
    Wait Until Element Is Visible    ${HOME_LOGIN_LINK}
    Page Should Not Contain    ${CUSTOMERS_HEADING}
