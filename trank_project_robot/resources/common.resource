*** Settings ***
Library    SeleniumLibrary
Resource   variables.resource

*** Keywords ***
Open Application
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Close Application
    Run Keyword If Test Failed    Capture Page Screenshot
    Close All Browsers