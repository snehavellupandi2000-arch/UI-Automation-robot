*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/contactus.resource

*** Test Cases ***
Verify Contact Form Fields
    [Tags]    smoke
    Open Trank Website
    Open Contact Page
    Verify Contact Form Fields
    Close Trank Website

Verify Contact Form Filling
    [Tags]    smoke
    Open Trank Website
    Open Contact Page
    Fill Contact Form
    Verify Contact Form Values
    Close Trank Website