*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${VERTICALS_LINK}    xpath=(//a[text()="Verticals"])[1]

# Trading
${TRADING_MENU}       xpath=//strong[text()="Trading"]
${STOCK_TRADE}        xpath=(//a[text()="Stock Trading"])[1]
${PAPER_TRADE}        xpath=(//a[text()="Paper Trading"])[1]
${CFD_TRADE}          xpath=(//a[text()="CFD Trading"])[1]
${TRADE_APP}          xpath=(//a[@href="https://www.tranktechnologies.com/stock-trading-development-in-massachusetts"])[1]
${ALGO_TRADE}         xpath=//a[text()="Algo Trading"]
${CUSTOM_TRADE}       xpath=(//a[@href="https://www.tranktechnologies.com/custom-trading-software-development-company"])[1]
${WEB_TRADE}          xpath=(//a[text()="Web Portal Trading"])[1]

# Retail and Ecommerce
${RETAIL_MENU}        xpath=//strong[text()="Retail and Ecommerce"]
${ECOM_DEV}           xpath=(//a[@href="https://www.tranktechnologies.com/ecommerce-app-development"])[1]

# Healthcare
${HEALTH_MENU}        xpath=//li[@data-id="healthcare"]
${DIET}               xpath=(//a[@href="https://www.tranktechnologies.com/diet-and-nutrition-app-developement"])[1]
${TRACKING}           xpath=(//a[@href="https://www.tranktechnologies.com/health-tracking-app"])[1]

# Fintech
${FINTECH_MENU}       xpath=//li[@data-id="fintech"]
${POS}                xpath=(//a[@href="https://www.tranktechnologies.com/pos-software-development-company"])[1]
${CRYPTO}             xpath=(//a[@href="https://www.tranktechnologies.com/cryptocurrency-mobile-app-development-company"])[1]

# Custom Applications
${CUSTOM_APP_MENU}    xpath=//li[@data-id="customApp"]
${DESKTOP}            xpath=(//a[@href="https://www.tranktechnologies.com/desktop-application-development-company"])[1]
${HRM}                xpath=(//a[@href="https://www.tranktechnologies.com/hrm-application-development-company"])[1]
${TRAVEL}             xpath=(//a[@href="https://www.tranktechnologies.com/travel-mobile-app-development-company"])[1]
${DATING}             xpath=(//a[@href="https://www.tranktechnologies.com/dating-app-development-company"])[1]
${USA_CRM}            xpath=(//a[@href="https://www.tranktechnologies.com/usa/custom-crm-development-company-usa"])[1]
${CRM}                xpath=(//a[@href="https://www.tranktechnologies.com/custom-crm-development-company"])[1]
${ERP}                xpath=(//a[@href="https://www.tranktechnologies.com/erp-app-development-company"])[1]
${ELEARN}             xpath=(//a[@href="https://www.tranktechnologies.com/e-learning-mobile-app-development-company"])[1]
${REALESTATE}         xpath=(//a[@href="https://www.tranktechnologies.com/real-estate-mobile-app-development-company"])[1]

@{TRADING_OPTIONS}
...    ${STOCK_TRADE}
...    ${PAPER_TRADE}
...    ${CFD_TRADE}
...    ${TRADE_APP}
...    ${ALGO_TRADE}
...    ${CUSTOM_TRADE}
...    ${WEB_TRADE}

@{RETAIL_OPTIONS}
...    ${ECOM_DEV}

@{HEALTH_OPTIONS}
...    ${DIET}
...    ${TRACKING}

@{FINTECH_OPTIONS}
...    ${CRYPTO}
...    ${POS}

@{CUSTOM_APP_OPTIONS}
...    ${DESKTOP}
...    ${HRM}
...    ${TRAVEL}
...    ${DATING}
...    ${USA_CRM}
...    ${CRM}
...    ${ERP}
...    ${ELEARN}
...    ${REALESTATE}

*** Keywords ***
Open Verticals Menu
    Wait Until Element Is Visible    ${VERTICALS_LINK}
    Mouse Over    ${VERTICALS_LINK}

Verify Trading Options
    FOR    ${locator}    IN    @{TRADING_OPTIONS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${TRADING_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${VERTICALS_LINK}
    END

Verify Retail Options
    FOR    ${locator}    IN    @{RETAIL_OPTIONS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${RETAIL_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${VERTICALS_LINK}
    END

Verify Healthcare Options
    FOR    ${locator}    IN    @{HEALTH_OPTIONS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${HEALTH_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${VERTICALS_LINK}
    END

Verify Fintech Options
    FOR    ${locator}    IN    @{FINTECH_OPTIONS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${FINTECH_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${VERTICALS_LINK}
    END

Verify Custom Application Options
    FOR    ${locator}    IN    @{CUSTOM_APP_OPTIONS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${CUSTOM_APP_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${VERTICALS_LINK}
    END