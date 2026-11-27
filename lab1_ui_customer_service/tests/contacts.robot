*** Settings ***
Documentation     Feature « Contacts » du cahier « Customer Service Test Cases ».
Resource          ../resources/keywords/common.resource
Resource          ../resources/pages/home_page.resource
Resource          ../resources/pages/login_page.resource
Resource          ../resources/pages/customers_page.resource
Resource          ../resources/pages/add_customer_page.resource
Variables         ../data/customers.json
Test Setup        Open Customer Service Home
Test Teardown     Close Customer Service
Test Tags         feature:contacts


*** Test Cases ***
TC1005 Customers Page Should Display Multiple Customers
    [Documentation]    Cahier 1005 | Smoke | niveau système | priorité haute.
    [Tags]    TC1005    smoke    system    priority:high
    Log In As Valid User
    Customers Grid Should Have Multiple Rows

TC1006 Should Be Able To Add New Customer
    [Documentation]    Cahier 1006 | Smoke | niveau acceptation | priorité haute.
    [Tags]    TC1006    smoke    acceptance    priority:high
    Log In As Valid User
    Click New Customer Button
    Add Customer Page Should Be Displayed
    Fill Customer Form    ${new_customer}
    Submit Customer Form
    Customer Success Page Should Be Displayed

TC1007 Should Be Able To Cancel Adding New Customer
    [Documentation]    Cahier 1007 | Functional | niveau système | priorité basse.
    [Tags]    TC1007    functional    system    priority:low
    Log In As Valid User
    Click New Customer Button
    Add Customer Page Should Be Displayed
    Cancel Customer Form
    Customers Page Should Be Displayed


*** Keywords ***
Log In As Valid User
    [Documentation]    Étapes de connexion répétées dans les pré-conditions du cahier.
    Click Login Link
    Login Page Should Be Displayed
    Type Valid Credentials
    Submit Login Form
    Customers Page Should Be Displayed
