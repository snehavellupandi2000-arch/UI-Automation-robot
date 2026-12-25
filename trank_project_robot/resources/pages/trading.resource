*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${VERTICALS_LINK}       xpath=(//a[text()="Verticals"])[1]
${TRADING_MENU}         xpath=//strong[text()="Trading"]
${STOCK_TRADE}          xpath=(//a[text()="Stock Trading"])[1]

# Stock Trading feature cards
${USER_AUTH}            xpath=(//div[@class="cm-content-wrapper"])[1]
${PAGE_ACCESS}          xpath=(//div[@class="cm-content-wrapper"])[2]
${STOCK_MAINTAIN}       xpath=(//div[@class="cm-content-wrapper"])[3]
${MARKET_ANALYSIS}      xpath=(//div[@class="cm-content-wrapper"])[4]
${PUSH_NOTIFICATION}    xpath=(//div[@class="cm-content-wrapper"])[5]
${EOD_CHART}            xpath=(//div[@class="cm-content-wrapper"])[6]

@{TRADING_CARDS}
...    ${USER_AUTH}
...    ${PAGE_ACCESS}
...    ${STOCK_TRADE}
...    ${MARKET_ANALYSIS}
...    ${PUSH_NOTIFICATION}
...    ${EOD_CHART}

*** Keywords ***
Verify Stock Trading Card Hover
    FOR    ${card}    IN    @{TRADING_CARDS}
        Mouse Over    ${VERTICALS_LINK}
        Mouse Over    ${TRADING_MENU}
        Wait Until Element Is Visible    ${card}
        Mouse Over    ${card}
        Sleep    2s
    END