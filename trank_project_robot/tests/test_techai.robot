*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/technology.resource

*** Test Cases ***
Verify Artificial Intelligence Navigation
    [Tags]    smoke
    Open Trank Website
    Verify Artificial Intelligence Option
    Close Trank Website