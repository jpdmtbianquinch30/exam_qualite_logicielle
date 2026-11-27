*** Settings ***
Library    SeleniumLibrary


*** Keywords ***
Click Element Safely
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}
    Scroll Element Into View         ${locator}
    ${ok}=    Run Keyword And Return Status    Click Element    ${locator}
    IF    not ${ok}
        ${el}=    Get WebElement    ${locator}
        Execute Javascript    arguments[0].click();    ARGUMENTS    ${el}
    END

Select Checkbox Safely
    [Arguments]    ${locator}
    Scroll Element Into View    ${locator}
    ${ok}=    Run Keyword And Return Status    Select Checkbox    ${locator}
    IF    not ${ok}
        ${el}=    Get WebElement    ${locator}
        Execute Javascript    arguments[0].click();    ARGUMENTS    ${el}
    END
    Checkbox Should Be Selected    ${locator}