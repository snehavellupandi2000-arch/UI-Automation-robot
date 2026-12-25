*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/social.resource

*** Test Cases ***
Verify Social Media Links
    [Tags]    smoke
    Open Trank Website
    Open About Page
    Verify Social Media Links Open In New Tabs
    Close Trank Website