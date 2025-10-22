# Demo Blaze Website Test Automation

This project contains automated test cases for the Demo Blaze e-commerce website using Robot Framework and Selenium.

## Project Structure

```
robotTests/
├── resources/
│   ├── locators.py          # Web element selectors
│   ├── testData.py          # Test data and constants
│   └── resources.robot      # Common keywords and setup
├── testCases/
│   └── test.robot          # Main test cases
├── test_descriptions.txt   # Detailed test case descriptions
├── requirements.txt        # Python dependencies
└── README.md              # This file
```

## Prerequisites

- Python 3.7 or higher
- Chrome browser
- ChromeDriver (automatically managed by webdriver-manager)

## Installation

1. Create a virtual environment:
```bash
python -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

## Running Tests

### Run all tests:
```bash
robot testCases/test.robot
```

### Run specific test:
```bash
robot -t "Test Case 1: User Registration" testCases/test.robot
```

### Run tests with tags:
```bash
robot -i smoke testCases/test.robot
robot -i e2e testCases/test.robot
```

## Test Cases

1. **User Registration** - Tests new user account creation
2. **User Login** - Tests user authentication
3. **User Logout** - Tests user sign out functionality
4. **Purchase Product** - Tests complete e-commerce purchase flow
5. **Search and Filter Products** - Tests product browsing and filtering

## Test Data

Test data is stored in `resources/testData.py` and includes:
- User credentials
- Product information
- Order details
- URLs and wait times

## Locators

Web element selectors are stored in `resources/locators.py` using various locator strategies:
- ID selectors
- XPath expressions
- CSS selectors

## Common Keywords

Reusable keywords are defined in `resources/resources.robot`:
- Browser setup and teardown
- Form filling operations
- Element interaction
- Verification methods

## Reports

After test execution, Robot Framework generates:
- `log.html` - Detailed execution log
- `report.html` - Test execution report
- `output.xml` - Machine-readable results

## Troubleshooting

- Ensure Chrome browser is installed
- Check that ChromeDriver is compatible with your Chrome version
- Verify internet connection for website access
- Check that all dependencies are properly installed

## Notes

- Tests are designed to be independent and can run in any order
- Each test includes proper setup and teardown
- Alert handling is implemented for user interactions
- Wait strategies are used to handle dynamic content loading
