*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/footers.resource

*** Test Cases ***
Verify Graphic Design Footer Links
    [Tags]    smoke
    Open Trank Website
    Verify Graphic Design Footer Links
    Close Trank Website