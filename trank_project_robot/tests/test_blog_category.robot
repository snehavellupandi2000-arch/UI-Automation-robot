*** Settings ***
Documentation    Blog category navigation automation testing

Resource    ../resources/common.resource
Resource    ../resources/pages/blog.resource

Test Setup       Open Trank Website
Test Teardown    Close Trank Website

*** Test Cases ***

Verify All Blog Categories
    [Tags]    smoke
    [Documentation]    Verify navigation through all twelve blog categories.
    Verify All Blog Categories