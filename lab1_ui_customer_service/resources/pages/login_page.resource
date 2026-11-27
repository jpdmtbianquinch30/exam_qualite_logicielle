*** Settings ***
Documentation     Page Object : page de connexion (login.html).
Library           SeleniumLibrary
Variables         ${CURDIR}/../../config/variables.py
Resource          ${CURDIR}/../keywords/safe_actions.resource


*** Variables ***
${LOGIN_EMAIL_FIELD}       id=email-id
${LOGIN_PASSWORD_FIELD}    id=password
${LOGIN_REMEMBER_ME}       css=input[type='checkbox']
${LOGIN_SUBMIT_BUTTON}     id=submit-id
${LOGIN_PAGE_URL_PART}     login.html


*** Keywords ***
Login Page Should Be Displayed
    Wait Until Location Contains    ${LOGIN_PAGE_URL_PART}
    Wait Until Element Is Visible    ${LOGIN_EMAIL_FIELD}
    Page Should Contain Element      ${LOGIN_PASSWORD_FIELD}

Type Valid Credentials
    Input Text        ${LOGIN_EMAIL_FIELD}       ${VALID_EMAIL}
    Input Password    ${LOGIN_PASSWORD_FIELD}    ${VALID_PASSWORD}

Leave Credentials Empty
    [Documentation]    Étape du cahier « Log that we are skipping credentials ».
    Log    Les champs e-mail et mot de passe restent volontairement vides.
    Textfield Value Should Be    ${LOGIN_EMAIL_FIELD}       ${EMPTY}
    Textfield Value Should Be    ${LOGIN_PASSWORD_FIELD}    ${EMPTY}

Check Remember Me
    Select Checkbox Safely    ${LOGIN_REMEMBER_ME}
    Checkbox Should Be Selected    ${LOGIN_REMEMBER_ME}

Submit Login Form
    Click Button    ${LOGIN_SUBMIT_BUTTON}

Login Page Should Prefill Email
    [Arguments]    ${expected_email}
    Login Page Should Be Displayed
    Wait Until Keyword Succeeds    10s    500ms
    ...    Textfield Value Should Be    ${LOGIN_EMAIL_FIELD}    ${expected_email}


