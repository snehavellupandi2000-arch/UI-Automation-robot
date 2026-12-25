*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${COUNTRY_DROPDOWN}    xpath=//select[@id="countrySelector"]

@{COUNTRY_OPTIONS}
...    USA
...    uae
...    India

*** Keywords ***
Verify Country Selection
    Wait Until Element Is Visible    ${COUNTRY_DROPDOWN}

    FOR    ${country}    IN    @{COUNTRY_OPTIONS}
        Select From List By Value    ${COUNTRY_DROPDOWN}    ${country}
        Wait Until Element Is Visible    ${COUNTRY_DROPDOWN}
        ${selected_country}=    Get Selected List Value    ${COUNTRY_DROPDOWN}
        Should Be Equal    ${selected_country}    ${country}
    END