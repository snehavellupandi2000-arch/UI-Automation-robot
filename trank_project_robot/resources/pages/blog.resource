*** Settings ***
Library    SeleniumLibrary

*** Variables ***
# Blog main menu
${BLOG_LINK}    xpath=(//a[@href="https://www.tranktechnologies.com/blog/"])[1]

# Blog menu options
${APP_DEV}       xpath=//a[@href="/blog/category/app-development/"]
${WEB_DEV}       xpath=//a[@href="/blog/category/web-development/"]
${SOFTWARE}      xpath=//a[@href="/blog/category/software-development/"]
${DIGITAL}       xpath=//a[@href="/blog/category/digital-marketing/"]
${EMAIL}         xpath=//a[@href="/blog/category/email-marketing/"]
${AI}            xpath=//a[@href="/blog/category/artificial-intelligence/"]
${UI}             xpath=//a[@href="/blog/category/ui-ux-design/"]

@{BLOG_MENU_CATEGORY_LINKS}
...    ${APP_DEV}
...    ${WEB_DEV}
...    ${SOFTWARE}
...    ${DIGITAL}
...    ${EMAIL}
...    ${AI}
...    ${UI}

# Blog category page links
${APP_DEV_CATEGORY}       xpath=(//a[@href="https://www.tranktechnologies.com/blog/category/app-development/"])[2]
${CRM_DEV}                xpath=//a[@href="https://www.tranktechnologies.com/blog/category/crm-development/"]
${ECOM_DEV}               xpath=(//a[@href="https://www.tranktechnologies.com/blog/category/ecommerce-development/"])[5]
${DIGITAL_MARKETING}      xpath=//a[@href="https://www.tranktechnologies.com/blog/category/digital-marketing/"]
${EMAIL_MARKETING}        xpath=//a[@href="https://www.tranktechnologies.com/blog/category/email-marketing/"]
${ARTIFICIAL_INTELLIGENCE}    xpath=//a[@href="https://www.tranktechnologies.com/blog/category/artificial-intelligence/"]
${CONTENT_MARKETING}      xpath=//a[@href="https://www.tranktechnologies.com/blog/category/content-marketing/"]
${GRAPHIC_DESIGN}         xpath=(//a[@href="https://www.tranktechnologies.com/blog/category/graphic-design/"])[3]
${IT}                     xpath=//a[@href="https://www.tranktechnologies.com/blog/category/software-it-company/"]
${SOFTWARE_DEV}           xpath=//a[@href="https://www.tranktechnologies.com/blog/category/software-development/"]
${UI_UX}                  xpath=(//a[@href="https://www.tranktechnologies.com/blog/category/ui-ux-design/"])[5]
${WEB_DEV_CATEGORY}       xpath=(//a[@href="https://www.tranktechnologies.com/blog/category/web-development/"])[5]

@{BLOG_CATEGORY_LINKS}
...    ${APP_DEV_CATEGORY}
...    ${ARTIFICIAL_INTELLIGENCE}
...    ${CONTENT_MARKETING}
...    ${CRM_DEV}
...    ${DIGITAL_MARKETING}
...    ${ECOM_DEV}
...    ${EMAIL_MARKETING}
...    ${GRAPHIC_DESIGN}
...    ${IT}
...    ${SOFTWARE_DEV}
...    ${UI_UX}
...    ${WEB_DEV_CATEGORY}

*** Keywords ***

Open Blog Page
    Wait Until Element Is Visible    ${BLOG_LINK}
    Click Element    ${BLOG_LINK}
    Wait Until Location Contains    /blog/

Verify Blog Menu Options
    [Documentation]    Iterates through all seven blog menu options.
    FOR    ${locator}    IN    @{BLOG_MENU_CATEGORY_LINKS}
        Open Blog Page
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Wait Until Location Contains    /blog/category/
        Go Back
        Wait Until Element Is Visible    ${BLOG_LINK}
        Go Back
        Wait Until Element Is Visible    ${BLOG_LINK}
    END

Verify All Blog Categories
    [Documentation]    Iterates through all twelve blog categories.
    FOR    ${locator}    IN    @{BLOG_CATEGORY_LINKS}
        Open Blog Page
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Wait Until Location Contains    /blog/category/
        Go Back
        Wait Until Element Is Visible    ${BLOG_LINK}
        Go Back
        Wait Until Element Is Visible    ${BLOG_LINK}
    END