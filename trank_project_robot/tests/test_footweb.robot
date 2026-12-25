*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/footers.resource

*** Test Cases ***
Verify Web Development Footer Links
    [Tags]    smoke
    Open Trank Website
    Verify Web Development Footer Links
    Close Trank Website