"""
Locators for Demo Blaze website elements
Contains all web element selectors used in test automation
"""

# Navigation elements
SIGN_UP_LINK = "id:signin2"
LOGIN_LINK = "id:login2"
LOGOUT_LINK = "id:logout2"
CART_LINK = "id:cartur"
HOME_LINK = "xpath://a[contains(text(), 'Home')]"

# Sign Up form elements
SIGNUP_USERNAME_INPUT = "id:sign-username"
SIGNUP_PASSWORD_INPUT = "id:sign-password"
SIGNUP_BUTTON = "xpath://button[contains(text(), 'Sign up')]"
SIGNUP_CLOSE_BUTTON = "xpath://div[@id='signInModal']//button[@class='btn btn-secondary']"

# Login form elements
LOGIN_USERNAME_INPUT = "id:loginusername"
LOGIN_PASSWORD_INPUT = "id:loginpassword"
LOGIN_BUTTON = "xpath://button[contains(text(), 'Log in')]"
LOGIN_CLOSE_BUTTON = "xpath://div[@id='logInModal']//button[@class='btn btn-secondary']"

# Product elements
PRODUCT_CARD = "xpath://div[@class='card h-100']"
PRODUCT_TITLE = "xpath://h4[@class='card-title']"
PRODUCT_PRICE = "xpath://h5"
ADD_TO_CART_BUTTON = "xpath://a[contains(text(), 'Add to cart')]"
PRODUCT_IMAGE = "xpath://img[@class='card-img-top img-fluid']"

# Cart elements
CART_TOTAL = "id:totalp"
PLACE_ORDER_BUTTON = "xpath://button[contains(text(), 'Place Order')]"
DELETE_ITEM_BUTTON = "xpath://a[contains(text(), 'Delete')]"

# Place Order form elements
ORDER_NAME_INPUT = "id:name"
ORDER_COUNTRY_INPUT = "id:country"
ORDER_CITY_INPUT = "id:city"
ORDER_CREDIT_CARD_INPUT = "id:card"
ORDER_MONTH_INPUT = "id:month"
ORDER_YEAR_INPUT = "id:year"
PURCHASE_BUTTON = "xpath://button[contains(text(), 'Purchase')]"
ORDER_CONFIRMATION = "xpath://div[@class='sweet-alert showSweetAlert visible']"

# User info elements
WELCOME_USER = "id:nameofuser"

# Alert elements
ALERT_MESSAGE = "xpath://div[@class='alert alert-success alert-dismissible']"
