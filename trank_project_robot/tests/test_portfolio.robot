*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/portfolio.resource

*** Test Cases ***
Verify Portfolio Websites
    [Tags]    smoke
    Open Trank Website
    Verify Portfolio
    Close Trank Website