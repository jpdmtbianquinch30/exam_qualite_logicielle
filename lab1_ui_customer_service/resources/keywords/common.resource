*** Settings ***
Documentation     Mots-clés transverses : ouverture/fermeture du navigateur (pré/post-conditions
...               communes à tous les cas du cahier de tests).
Library           SeleniumLibrary
Library           OperatingSystem
Variables         ${CURDIR}/../../config/variables.py


*** Keywords ***
Open Customer Service Home
    [Documentation]    PRE-CONDITIONS du cahier : ouvrir le navigateur puis la page d'accueil.
    ${options}=    Build Chrome Options
    IF    "${CHROMEDRIVER_PATH}" != ""
        ${service}=    Evaluate    sys.modules['selenium.webdriver'].ChromeService(executable_path=r"${CHROMEDRIVER_PATH}")    sys, selenium.webdriver
        Open Browser    ${HOME_URL}    ${BROWSER}    options=${options}    service=${service}
    ELSE
        Open Browser    ${HOME_URL}    ${BROWSER}    options=${options}
    END
    Maximize Browser Window
    Set Selenium Timeout    ${SELENIUM_TIMEOUT}
    Set Selenium Speed    ${SELENIUM_SPEED}
    Location Should Contain    index.html

Build Chrome Options
    [Documentation]    Options Chrome (mode headless pour CI / conteneurs).
    ${opts}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    IF    ${HEADLESS}
        Call Method    ${opts}    add_argument    --headless\=new
    END
    Call Method    ${opts}    add_argument    --no-sandbox
    Call Method    ${opts}    add_argument    --window-size\=1280,900
    RETURN    ${opts}

Close Customer Service
    [Documentation]    POST-CONDITIONS du cahier : fermer le navigateur (toujours exécuté).
    Close All Browsers
