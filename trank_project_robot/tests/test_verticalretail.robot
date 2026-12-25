*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/verticals.resource

*** Test Cases ***
Verify Retail And Ecommerce Options
    [Tags]    smoke
    Open Trank Website
    Verify Retail Options
    Close Trank Website