*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${CONTACT_LINK}       xpath=(//a[@href="https://www.tranktechnologies.com/contact-us"])[1]

# Contact Form Locators
${NAME_FIELD}         xpath=(//input[@placeholder="Your Name"])[2]
${EMAIL_FIELD}        xpath=(//input[@type="email"])[2]
${OTP_FIELD}          xpath=(//input[@type="text"])[6]
${COMPANY_FIELD}      xpath=(//input[@name="company"])[2]
${SERVICE_DROPDOWN}   xpath=(//select[@name="service"])[2]
${PHONE_FIELD}        xpath=(//input[@placeholder="Your Phone"])[2]
${MESSAGE_FIELD}      xpath=(//textarea[@placeholder="Message"])[2]

# Test Data
${CONTACT_NAME}       Sneha
${CONTACT_EMAIL}      sneha@gmail.com
${CONTACT_OTP}        1234
${CONTACT_COMPANY}    ABC
${CONTACT_SERVICE}    App Development
${CONTACT_PHONE}      9890896342
${CONTACT_MESSAGE}    Automation Testing Practice

*** Keywords ***
Open Contact Page
    Click Element    ${CONTACT_LINK}
    Wait Until Element Is Visible    ${NAME_FIELD}

Fill Contact Form
    Input Text    ${NAME_FIELD}    ${CONTACT_NAME}
    Input Text    ${EMAIL_FIELD}    ${CONTACT_EMAIL}
    Input Text    ${OTP_FIELD}    ${CONTACT_OTP}
    Input Text    ${COMPANY_FIELD}    ${CONTACT_COMPANY}
    Select From List By Label    ${SERVICE_DROPDOWN}    ${CONTACT_SERVICE}
    Input Text    ${PHONE_FIELD}    ${CONTACT_PHONE}
    Input Text    ${MESSAGE_FIELD}    ${CONTACT_MESSAGE}

Verify Contact Form Fields
    Element Should Be Visible    ${NAME_FIELD}
    Element Should Be Visible    ${EMAIL_FIELD}
    Element Should Be Visible    ${OTP_FIELD}
    Element Should Be Visible    ${COMPANY_FIELD}
    Element Should Be Visible    ${SERVICE_DROPDOWN}
    Element Should Be Visible    ${PHONE_FIELD}
    Element Should Be Visible    ${MESSAGE_FIELD}

Verify Contact Form Values
    Textfield Value Should Be    ${NAME_FIELD}    ${CONTACT_NAME}
    Textfield Value Should Be    ${EMAIL_FIELD}    ${CONTACT_EMAIL}
    Textfield Value Should Be    ${OTP_FIELD}    ${CONTACT_OTP}
    Textfield Value Should Be    ${COMPANY_FIELD}    ${CONTACT_COMPANY}
    Textfield Value Should Be    ${PHONE_FIELD}    ${CONTACT_PHONE}
    Textarea Value Should Be    ${MESSAGE_FIELD}    ${CONTACT_MESSAGE}