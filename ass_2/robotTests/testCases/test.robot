*** Settings ***
Documentation    Automated test cases for Demo Blaze website
Library          SeleniumLibrary
Resource         ../resources/resources.robot
Variables        ../resources/testData.py

*** Test Cases ***
Test Case 1: User Registration
    [Documentation]    Test user registration functionality
    [Tags]    registration    smoke
    Open Demo Blaze Website
    Click Sign Up Link
    Fill Sign Up Form    ${NEW_USERNAME}    ${NEW_PASSWORD}
    Submit Sign Up Form
    Accept Alert
    Close All Browsers

Test Case 2: User Login
    [Documentation]    Test user login functionality
    [Tags]    login    smoke
    Open Demo Blaze Website
    Click Login Link
    Fill Login Form    ${NEW_USERNAME}    ${NEW_PASSWORD}
    Submit Login Form
    Verify User Is Logged In
    Close All Browsers

Test Case 3: User Logout
    [Documentation]    Test user logout functionality
    [Tags]    logout    smoke
    Open Demo Blaze Website
    Click Login Link
    Fill Login Form    ${NEW_USERNAME}    ${NEW_PASSWORD}
    Submit Login Form
    Verify User Is Logged In
    Click Logout Link
    Verify User Is Logged Out
    Close All Browsers

Test Case 4: Purchase Product
    [Documentation]    Test complete product purchase flow
    [Tags]    purchase    e2e
    Open Demo Blaze Website
    Click Login Link
    Fill Login Form    ${NEW_USERNAME}    ${NEW_PASSWORD}
    Submit Login Form
    Verify User Is Logged In
    Select Product    ${PRODUCT_NAME}
    Add Product To Cart
    Accept Alert
    Go To Cart
    Wait For Element And Click    ${PLACE_ORDER_BUTTON}
    Fill Order Form    ${ORDER_NAME}    ${ORDER_COUNTRY}    ${ORDER_CITY}    ${ORDER_CREDIT_CARD}    ${ORDER_MONTH}    ${ORDER_YEAR}
    Submit Order
    Verify Order Success
    Close All Browsers

Test Case 5: Search and Filter Products
    [Documentation]    Test product search and filtering functionality
    [Tags]    search    functional
    Open Demo Blaze Website
    Click Login Link
    Fill Login Form    ${NEW_USERNAME}    ${NEW_PASSWORD}
    Submit Login Form
    Verify User Is Logged In
    # Navigate to Phones category
    Wait For Element And Click    xpath://a[contains(text(), 'Phones')]
    # Verify we're on phones page
    Wait Until Page Contains    Phones    timeout=10
    # Select a phone product
    Wait For Element And Click    xpath://a[contains(text(), 'Samsung galaxy s6')]
    # Verify product details are displayed
    Wait Until Page Contains    Samsung galaxy s6    timeout=10
    Wait Until Page Contains    $360    timeout=10
    Close All Browsers
