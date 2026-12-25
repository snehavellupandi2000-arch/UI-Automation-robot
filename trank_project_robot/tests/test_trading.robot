*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/verticals.resource

*** Test Cases ***
Verify Trading Menu Options
    [Tags]    smoke
    Open Trank Website
    Verify Trading Options
    Close Trank Website