*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${ABOUT_LINK}       xpath=(//a[@href="https://www.tranktechnologies.com/about"])[1]

# Social Media Links
${FACEBOOK}         xpath=//a[@href="https://www.facebook.com/TrankTechnologies"]
${LINKEDIN}         xpath=//a[@href="https://in.linkedin.com/company/trank-technologies-official"]
${INSTAGRAM}        xpath=//a[@href="https://www.instagram.com/tranktechnologies/"]
${PINTEREST}        xpath=//a[@href="https://in.pinterest.com/tranktechnologies12/"]
${TWITTER}          xpath=//a[@href="https://twitter.com/tranktechno"]
${YOUTUBE}          xpath=//a[@href="https://www.youtube.com/channel/UCWu1Y-tfrXf-Utpaft830Cg"]
${QUORA}            xpath=//a[@href="https://www.quora.com/profile/Trank-Technologies-1"]

@{SOCIAL_MEDIA_LINKS}
...    ${FACEBOOK}
...    ${LINKEDIN}
...    ${INSTAGRAM}
...    ${PINTEREST}
...    ${TWITTER}
...    ${YOUTUBE}
...    ${QUORA}

*** Keywords ***
Open About Page
    Wait Until Element Is Visible    ${ABOUT_LINK}
    Click Element    ${ABOUT_LINK}
    Wait Until Location Contains    /about

Verify Social Media Links Open In New Tabs
    FOR    ${social_link}    IN    @{SOCIAL_MEDIA_LINKS}
        Wait Until Element Is Visible    ${social_link}
        Number Of Windows Should Be    1
        Click Element    ${social_link}
        Wait Until Keyword Succeeds    15s    1s    Number Of Windows Should Be    2
        Switch Window    NEW
        Wait Until Page Contains Element    xpath=//body
        Close Window
        Switch Window    MAIN
        Number Of Windows Should Be    1
    END