*** Settings ***
Documentation     Feature « Home » du cahier « Customer Service Test Cases ».
Resource          ../resources/keywords/common.resource
Resource          ../resources/pages/home_page.resource
Test Setup        Open Customer Service Home
Test Teardown     Close Customer Service
Test Tags         feature:home


*** Test Cases ***
TC1001 Home Page Should Load
    [Documentation]    Cahier 1001 | Smoke | niveau système | priorité haute.
    [Tags]    TC1001    smoke    system    priority:high
    Home Page Should Be Displayed
