*** Settings ***
Library    SeleniumLibrary

*** Variables ***

# Web Development
${WEB_DEVELOPMENT}       xpath=//a[text()="Web Development"]
${CMS}                   xpath=//a[@href="https://www.tranktechnologies.com/custom-web-portal-development-company"]
${ECOMMERCE}             xpath=//a[@href="https://www.tranktechnologies.com/cms-website-development-company"]
${CUSTOM_WEB}            xpath=//a[@href="https://www.tranktechnologies.com/custom-web-portal-development-company"]

@{WEB_OPTIONS}
...    ${WEB_DEVELOPMENT}
...    ${CMS}
...    ${ECOMMERCE}
...    ${CUSTOM_WEB}

# UI/UX Design
${MOBILE_APP_DESIGN}       xpath=//a[@href="https://www.tranktechnologies.com/mobile-app-design-company"]
${RESPONSIVE_WEB_DESIGN}   xpath=//a[@href="https://www.tranktechnologies.com/responsive-web-design-company"]
${BRAND_IDENTITY_DESIGN}   xpath=//a[@href="https://www.tranktechnologies.com/brand-identity-design-services-company"]

@{UI_UX_OPTIONS}
...    ${MOBILE_APP_DESIGN}
...    ${RESPONSIVE_WEB_DESIGN}
...    ${BRAND_IDENTITY_DESIGN}

# App Development
${APP_DEVELOPMENT}          xpath=(//a[@href="https://www.tranktechnologies.com/app-development-company"])[1]
${IOS_APP_DEVELOPMENT}      xpath=//a[@href="https://www.tranktechnologies.com/ios-mobile-app-development-company"]
${ANDROID_APP_DEVELOPMENT}  xpath=//a[@href="https://www.tranktechnologies.com/android-mobile-app-development-company"]
${PROGRESSIVE_WEB_APP}      xpath=//a[@href="https://www.tranktechnologies.com/progressive-web-app-development-company"]
${HYBRID_MOBILE_APP}        xpath=//a[@href="https://www.tranktechnologies.com/hybrid-mobile-app-development-company"]

@{APP_OPTIONS}
...    ${APP_DEVELOPMENT}
...    ${IOS_APP_DEVELOPMENT}
...    ${ANDROID_APP_DEVELOPMENT}
...    ${PROGRESSIVE_WEB_APP}
...    ${HYBRID_MOBILE_APP}

# Graphic Design
${GRAPHIC_DESIGN}       xpath=//a[@href="https://www.tranktechnologies.com/graphic-design-company"]
${LOGO_DESIGN}          xpath=//a[@href="https://www.tranktechnologies.com/logo-design-company"]
${BANNER_DESIGN}        xpath=//a[@href="https://www.tranktechnologies.com/banner-design-company"]
${PACKAGING_DESIGN}     xpath=//a[@href="https://www.tranktechnologies.com/packaging-design-company"]
${BUSINESS_CARDS}       xpath=//a[@href="https://www.tranktechnologies.com/business-cards-design-company"]

@{GRAPHIC_DESIGN_OPTIONS}
...    ${GRAPHIC_DESIGN}
...    ${LOGO_DESIGN}
...    ${BANNER_DESIGN}
...    ${PACKAGING_DESIGN}
...    ${BUSINESS_CARDS}

*** Keywords ***

Verify Footer Links
    [Arguments]    ${locator_list}

    FOR    ${locator}    IN    @{locator_list}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Wait Until Element Is Visible    xpath=//body
        Go Back
        Wait Until Element Is Visible    ${locator}
    END

Verify Web Development Footer Links
    Verify Footer Links    ${WEB_OPTIONS}

Verify UI UX Footer Links
    Verify Footer Links    ${UI_UX_OPTIONS}

Verify App Development Footer Links
    Verify Footer Links    ${APP_OPTIONS}

Verify Graphic Design Footer Links
    Verify Footer Links    ${GRAPHIC_DESIGN_OPTIONS}