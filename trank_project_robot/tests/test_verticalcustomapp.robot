*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/verticals.resource

*** Test Cases ***
Verify Custom Application Options
    [Tags]    smoke
    Open Trank Website
    Verify Custom Application Options
    Close Trank Website