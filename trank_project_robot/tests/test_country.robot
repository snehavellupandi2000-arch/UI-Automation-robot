*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/country.resource

*** Test Cases ***
Verify Country Dropdown Selection
    [Tags]    smoke
    Open Trank Website
    Verify Country Selection
    Close Trank Website