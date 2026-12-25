*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/footers.resource

*** Test Cases ***
Verify UI UX Footer Links
    [Tags]    smoke
    Open Trank Website
    Verify UI UX Footer Links
    Close Trank Website