*** Settings ***
Documentation    Common resources and keywords for Demo Blaze automation
Library          SeleniumLibrary
Library          Collections
Variables        locators.py
Variables        testData.py

*** Variables ***
${BROWSER}       chrome
${IMPLICIT_WAIT}  10

*** Keywords ***
Open Demo Blaze Website
    [Documentation]    Opens the Demo Blaze website in browser
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}
    Wait Until Page Contains    PRODUCT STORE

Close All Browsers
    [Documentation]    Closes all browser instances
    Close Browser

Wait For Element And Click
    [Documentation]    Waits for element to be visible and clicks it
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=10
    Click Element    ${locator}

Wait For Element And Input Text
    [Documentation]    Waits for element to be visible and inputs text
    [Arguments]    ${locator}    ${text}
    Wait Until Element Is Visible    ${locator}    timeout=10
    Input Text    ${locator}    ${text}

Wait For Element And Get Text
    [Documentation]    Waits for element to be visible and gets its text
    [Arguments]    ${locator}
    Wait Until Element Is Visible    ${locator}    timeout=10
    ${text}    Get Text    ${locator}
    [Return]    ${text}

Click Sign Up Link
    [Documentation]    Clicks the Sign Up link
    Wait For Element And Click    ${SIGN_UP_LINK}

Click Login Link
    [Documentation]    Clicks the Login link
    Wait For Element And Click    ${LOGIN_LINK}

Click Logout Link
    [Documentation]    Clicks the Logout link
    Wait For Element And Click    ${LOGOUT_LINK}

Fill Sign Up Form
    [Documentation]    Fills the sign up form with provided credentials
    [Arguments]    ${username}    ${password}
    Wait For Element And Input Text    ${SIGNUP_USERNAME_INPUT}    ${username}
    Wait For Element And Input Text    ${SIGNUP_PASSWORD_INPUT}    ${password}

Submit Sign Up Form
    [Documentation]    Submits the sign up form
    Wait For Element And Click    ${SIGNUP_BUTTON}

Fill Login Form
    [Documentation]    Fills the login form with provided credentials
    [Arguments]    ${username}    ${password}
    Wait For Element And Input Text    ${LOGIN_USERNAME_INPUT}    ${username}
    Wait For Element And Input Text    ${LOGIN_PASSWORD_INPUT}    ${password}

Submit Login Form
    [Documentation]    Submits the login form
    Wait For Element And Click    ${LOGIN_BUTTON}

Verify User Is Logged In
    [Documentation]    Verifies that user is successfully logged in
    Wait Until Page Contains    Welcome    timeout=10

Verify User Is Logged Out
    [Documentation]    Verifies that user is successfully logged out
    Wait Until Page Contains    PRODUCT STORE    timeout=10
    Element Should Not Be Visible    ${WELCOME_USER}

Select Product
    [Documentation]    Selects a product by name
    [Arguments]    ${product_name}
    ${product_locator}    Set Variable    xpath://a[contains(text(), '${product_name}')]
    Wait For Element And Click    ${product_locator}

Add Product To Cart
    [Documentation]    Adds the current product to cart
    Wait For Element And Click    ${ADD_TO_CART_BUTTON}

Go To Cart
    [Documentation]    Navigates to the cart page
    Wait For Element And Click    ${CART_LINK}

Fill Order Form
    [Documentation]    Fills the place order form
    [Arguments]    ${name}    ${country}    ${city}    ${card}    ${month}    ${year}
    Wait For Element And Input Text    ${ORDER_NAME_INPUT}    ${name}
    Wait For Element And Input Text    ${ORDER_COUNTRY_INPUT}    ${country}
    Wait For Element And Input Text    ${ORDER_CITY_INPUT}    ${city}
    Wait For Element And Input Text    ${ORDER_CREDIT_CARD_INPUT}    ${card}
    Wait For Element And Input Text    ${ORDER_MONTH_INPUT}    ${month}
    Wait For Element And Input Text    ${ORDER_YEAR_INPUT}    ${year}

Submit Order
    [Documentation]    Submits the order
    Wait For Element And Click    ${PURCHASE_BUTTON}

Verify Order Success
    [Documentation]    Verifies that order was placed successfully
    Wait Until Page Contains    ${ORDER_SUCCESS_MESSAGE}    timeout=10

Accept Alert
    [Documentation]    Accepts browser alert
    Sleep    2
    Handle Alert