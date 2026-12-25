*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/technology.resource

*** Test Cases ***
Verify Ecommerce Technology Links
    [Tags]    smoke
    Open Trank Website
    Verify Ecommerce Technology Options
    Close Trank Website