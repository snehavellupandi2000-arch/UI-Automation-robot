*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${HOME_TITLE}    xpath=//title

*** Keywords ***
Verify Homepage Is Loaded
    Wait Until Location Contains    tranktechnologies.com
    Title Should Contain    Trank Technologies

Get Homepage Title
    ${title}=    Get Title
    RETURN    ${title}