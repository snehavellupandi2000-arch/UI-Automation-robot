*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${TECH_MENU}          xpath=(//li[@class="drop_down"]//a[text()="Technologies"])[1]

# eCommerce Development
${ECOMMERCE_MENU}     xpath=//strong[text()="eCommerce Development"]
${MAGENTO}            xpath=//a[@href="https://www.tranktechnologies.com/magento-development"]
${CODEIGNITER}        xpath=//a[@href="https://www.tranktechnologies.com/codeigniter-development"]
${BIGCOMM}            xpath=//a[@href="https://www.tranktechnologies.com/big-commerce"]
${CSCART}             xpath=//a[@href="https://www.tranktechnologies.com/cs-cart-development"]
${NOP}                xpath=//a[@href="https://www.tranktechnologies.com/nopcommerce-design-and-development-company"]
${LARAVEL}            xpath=//a[@href="https://www.tranktechnologies.com/laravel-development"]
${DRUPAL}             xpath=//a[@href="https://www.tranktechnologies.com/drupal-development"]
${JOOMLA}             xpath=//a[@href="https://www.tranktechnologies.com/joomla-development"]
${EXPRESS}            xpath=//a[@href="https://www.tranktechnologies.com/express-js-development"]
${OPENCART}           xpath=//a[@href="https://www.tranktechnologies.com/opencart-development"]
${WORDPRESS}          xpath=//a[@href="https://www.tranktechnologies.com/wordpress-development"]
${SHOPIFY}            xpath=//a[@href="https://www.tranktechnologies.com/shopify-development"]
${NODEJS}             xpath=//a[@href="https://www.tranktechnologies.com/node-js-development"]
${WOOCOMMERCE}        xpath=//a[@href="https://www.tranktechnologies.com/woocommerce-development"]
${PRESTASHOP}         xpath=//a[@href="https://www.tranktechnologies.com/prestashop-development"]
${WIX}                xpath=//a[@href="https://www.tranktechnologies.com/wix-development"]
${REACTJS}            xpath=//a[@href="https://www.tranktechnologies.com/react-js-development"]

# Mobile App Development
${MOBILE_APP_MENU}    xpath=//strong[text()="Mobile App Development"]
${REACT_NATIVE}       css=a[href="https://www.tranktechnologies.com/react-native-mobile-app-development"]
${XAMARIN}            css=a[href="https://www.tranktechnologies.com/xamarin-mobile-app-development"]
${FLUTTER}            css=a[href="https://www.tranktechnologies.com/flutter-mobile-app-development"]
${SWIFT}              css=a[href="https://www.tranktechnologies.com/swift-mobile-app-development"]
${ENTERPRISE}         css=a[href="https://www.tranktechnologies.com/enterprise-mobile-app-development"]
${KOTLIN}             css=a[href="https://www.tranktechnologies.com/kotlin-mobile-app-development"]
${IONIC}              css=a[href="https://www.tranktechnologies.com/ionic-mobile-app-development"]
${APPOINTMENT}        css=a[href="https://www.tranktechnologies.com/appointment-booking-development"]

# Artificial Intelligence
${AI_MENU}            xpath=//strong[text()="Artificial Intelligence"]

@{ECOMMERCE_OPTIONS}
...    ${MAGENTO}
...    ${CODEIGNITER}
...    ${BIGCOMM}
...    ${CSCART}
...    ${NOP}
...    ${LARAVEL}
...    ${DRUPAL}
...    ${JOOMLA}
...    ${EXPRESS}
...    ${OPENCART}
...    ${WORDPRESS}
...    ${SHOPIFY}
...    ${NODEJS}
...    ${WOOCOMMERCE}
...    ${PRESTASHOP}
...    ${WIX}
...    ${REACTJS}

@{MOBILE_APP_OPTIONS}
...    ${REACT_NATIVE}
...    ${XAMARIN}
...    ${FLUTTER}
...    ${SWIFT}
...    ${ENTERPRISE}
...    ${KOTLIN}
...    ${IONIC}
...    ${APPOINTMENT}

*** Keywords ***
Verify Ecommerce Technology Options
    FOR    ${locator}    IN    @{ECOMMERCE_OPTIONS}
        Mouse Over    ${TECH_MENU}
        Mouse Over    ${ECOMMERCE_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${TECH_MENU}
    END

Verify Mobile App Technology Options
    FOR    ${locator}    IN    @{MOBILE_APP_OPTIONS}
        Mouse Over    ${TECH_MENU}
        Mouse Over    ${MOBILE_APP_MENU}
        Wait Until Element Is Visible    ${locator}
        Click Element    ${locator}
        Go Back
        Wait Until Element Is Visible    ${TECH_MENU}
    END

Verify Artificial Intelligence Option
    Mouse Over    ${TECH_MENU}
    Wait Until Element Is Visible    ${AI_MENU}
    Click Element    ${AI_MENU}
    Wait Until Location Does Not Contain    /technologies/
    Go Back
    Wait Until Element Is Visible    ${TECH_MENU}