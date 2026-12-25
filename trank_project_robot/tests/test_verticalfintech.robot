*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/verticals.resource

*** Test Cases ***
Verify Fintech Options
    [Tags]    smoke
    Open Trank Website
    Verify Fintech Options
    Close Trank Website