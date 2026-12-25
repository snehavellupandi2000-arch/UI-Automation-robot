*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${PORTFOLIO_LINK}    xpath=//a[@href="https://www.tranktechnologies.com/portfolio"]

# Portfolio Websites
${ICS_HOMEWORK}      xpath=//a[@href="https://www.icshomework.in/"]
${WINGS_HOME}        xpath=//a[@href="https://www.wingspharma.com/"]
${ARENA}             xpath=//a[@href="https://arenasonipat.com/"]
${HOME360}           xpath=//a[@href="https://home360stores.com/"]
${CORDS_CABLE}       xpath=//a[@href="https://cordscable.tranktechnologies.com/"]

${CLUB_MEETINGS}     xpath=(//a[text()="View More"])[5]

@{PORTFOLIO_LINKS}
...    ${ICS_HOMEWORK}
...    ${WINGS_HOME}
...    ${ARENA}
...    ${HOME360}
...    ${CORDS_CABLE}

*** Keywords ***
Verify Portfolio View More
    Click Element    ${PORTFOLIO_LINK}
    Wait Until Element Is Visible    ${CLUB_MEETINGS}

    Click Element    ${CLUB_MEETINGS}
    Sleep    5s

    Wait Until Element Is Visible    ${CLUB_MEETINGS}
    Click Element    ${CLUB_MEETINGS}

Verify Portfolio External Links
    ${main_window}=    Get Window Handle

    FOR    ${portfolio_link}    IN    @{PORTFOLIO_LINKS}
        Wait Until Element Is Visible    ${portfolio_link}
        Click Element    ${portfolio_link}

        Wait Until Number Of Windows Is    2
        Switch Window    NEW
        Wait Until Page Contains Element    xpath=//body
        Close Window

        Switch Window    ${main_window}
    END

Verify Portfolio
    Verify Portfolio View More
    Verify Portfolio External Links