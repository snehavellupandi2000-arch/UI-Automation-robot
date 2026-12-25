*** Settings ***
Documentation    Blog topbar menu automation testing

Resource    ../resources/common.resource
Resource    ../resources/pages/blog.resource

Test Setup       Open Trank Website
Test Teardown    Close Trank Website

*** Test Cases ***

Verify Blog Topbar Options
    [Tags]    smoke
    [Documentation]    Verify all seven blog menu options.
    Verify Blog Menu Options