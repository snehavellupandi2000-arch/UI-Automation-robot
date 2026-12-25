*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/footers.resource

*** Test Cases ***
Verify App Development Footer Links
    [Tags]    smoke
    Open Trank Website
    Verify App Development Footer Links
    Close Trank Website