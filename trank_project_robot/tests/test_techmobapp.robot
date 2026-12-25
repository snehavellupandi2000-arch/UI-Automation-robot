*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/technology.resource

*** Test Cases ***
Verify Mobile App Development Links
    [Tags]    smoke
    Open Trank Website
    Verify Mobile App Technology Options
    Close Trank Website