"""
Test data for Demo Blaze website automation
Contains all test data used across different test scenarios
"""

# User credentials for testing
VALID_USERNAME = "testuser123"
VALID_PASSWORD = "testpass123"
INVALID_USERNAME = "invaliduser"
INVALID_PASSWORD = "wrongpass"

# New user registration data (using timestamp to make it unique)
import time
timestamp = str(int(time.time()))
NEW_USERNAME = f"newuser{timestamp}"
NEW_PASSWORD = "newpass456"

# Demo Blaze test credentials (these work on the actual site)
DEMO_USERNAME = "testuser123"
DEMO_PASSWORD = "testpass123"

# Product test data
PRODUCT_NAME = "Samsung galaxy s6"
PRODUCT_CATEGORY = "Phones"

# Order information
ORDER_NAME = "John Doe"
ORDER_COUNTRY = "Kazakhstan"
ORDER_CITY = "Almaty"
ORDER_CREDIT_CARD = "1234567890123456"
ORDER_MONTH = "12"
ORDER_YEAR = "2025"

# Test URLs
BASE_URL = "https://www.demoblaze.com"
CART_URL = "https://www.demoblaze.com/cart.html"

# Wait times (in seconds)
SHORT_WAIT = 2
MEDIUM_WAIT = 5
LONG_WAIT = 10

# Expected messages
SIGNUP_SUCCESS_MESSAGE = "Sign up successful."
LOGIN_SUCCESS_MESSAGE = "Welcome"
ORDER_SUCCESS_MESSAGE = "Thank you for your purchase!"
