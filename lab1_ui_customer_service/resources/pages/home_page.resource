*** Settings ***
Documentation     Page Object : page d'accueil (index.html).
Library           SeleniumLibrary


*** Variables ***
# Les locators sont centralisés ici : si l'application change, un seul endroit à corriger.
${HOME_TITLE_TEXT}      Customer Service
${HOME_LOGIN_LINK}      xpath=//a[@id='SignIn' or normalize-space(.)='Sign In' or normalize-space(.)='Login']


*** Keywords ***
Home Page Should Be Displayed
    [Documentation]    1001 - les éléments requis de la page d'accueil existent.
    Wait Until Page Contains    ${HOME_TITLE_TEXT}
    Page Should Contain    ${HOME_TITLE_TEXT}
    Page Should Contain Element    ${HOME_LOGIN_LINK}

Click Login Link
    Wait Until Element Is Visible    ${HOME_LOGIN_LINK}
    Click Element    ${HOME_LOGIN_LINK}
