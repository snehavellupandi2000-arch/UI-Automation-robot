*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/trading.resource

*** Test Cases ***
Verify Stock Trading Feature Card Hover
    [Tags]    smoke
    Open Trank Website
    Verify Stock Trading Card Hover
    Close Trank Website