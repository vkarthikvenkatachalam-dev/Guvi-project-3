Automated Testing of SauceDemo E-Commerce Web Application
Automated test suite for https://www.saucedemo.com built with Robot Framework using a Page Object Model (POM) structure and YAML-driven test data.

Project Objective
The objective of this project is to automate the testing of the SauceDemo e-commerce web application, ensuring core functionality like login, product selection, cart operations, and checkout processes work as expected.
The framework simulates real user interactions — logging in with different user roles, navigating the product catalog, adding items to the cart, and completing the full purchase flow. Validation covers web behavior, dynamic UI content, and overall system response through structured test scenarios.

Project Structure
Guvi-project-3/
├── tests/
│   ├── login_test.robot
│   ├── product_test.robot
│   ├── cart_test.robot
│   └── checkout_test.robot
├── resources/
│   ├── pages/
│   │   ├── login_page.robot
│   │   ├── products_page.robot
│   │   ├── cart_page.robot
│   │   └── checkout_page.robot
│   └── common/
│       ├── Common_keywords.robot.resource
│       ├── random_utils.py
│       └── yaml_loader.py
├── test-data/
│   └── test_data.yaml
├── results/
└── README.md

Tech Stack
ToolPurposeRobot FrameworkCore test automation frameworkSeleniumLibraryBrowser interactionPython 3Custom libraries (random_utils.py, yaml_loader.py)YAMLExternal test data managementMicrosoft EdgeTest browserPOM StructurePage Object Model for maintainability

Test Cases
TCScenarioExpected ResultTC-01Login with various predefined usersEach user's access level behaves as expectedTC-02Login with invalid credentialsAccess denied or granted based on authorization rulesTC-03Validate logout functionalityUser redirected to login screen upon logoutTC-04Check cart icon visibilityCart icon always accessible after loginTC-05Random product selection and data extractionSelected product names and prices logged accuratelyTC-06Add selected products to cart and validateCart badge shows count of 4 with correct itemsTC-07Validate product details inside the cartCart items and details match what was addedTC-08Complete checkout and validate orderOrder summary reflects correct data with confirmation messageTC-09Validate sorting functionalityProducts sorted correctly by selected criteriaTC-10Validate Reset App State functionalityCart cleared and app returns to default state

Setup & Installation
Prerequisites

Python 3.8+
Microsoft Edge browser
Edge WebDriver (matching your Edge version)

Install Dependencies
bashpip install robotframework
pip install robotframework-seleniumlibrary
pip install pyyaml
Clone the Repository
bashgit clone <your-repo-url>
cd Guvi-project-3

Running Tests
Run All Test Suites
powershellrobot --outputdir results tests/
Run Individual Suites
powershell# Login tests
robot --outputdir results tests/login_test.robot

# Product tests
robot --outputdir results tests/product_test.robot

# Cart tests
robot --outputdir results tests/cart_test.robot

# Checkout tests
robot --outputdir results tests/checkout_test.robot
Run by Tag
powershell# Run specific test case tag
robot --outputdir results --include TC-06 tests/

# Run all checkout related tests
robot --outputdir results --include checkout tests/
Run with Detailed Logs
powershellrobot --outputdir results --log log.html --report report.html --loglevel DEBUG tests/

Test Data
Test data is managed via test-data/test_data.yaml:
yamlbase_url: https://www.saucedemo.com

valid_users:
  standard_user:
    username: standard_user
    password: secret_sauce

product_selection:
  products_to_select: 4

checkout_info:
  first_name: John
  last_name: Doe
  postal_code: 12345

messages:
  order_confirmation: "Thank you for your order!"

Key Design Decisions

POM Structure — Each page has its own .robot resource file containing locators and keywords, keeping tests clean and maintainable.
YAML Data — All test data is externalized into YAML for easy updates without touching test logic.
Random Product Selection — random_utils.py uses Python's random.sample to pick random product indices, simulating diverse purchase paths.
Suite Setup — Each test suite handles its own browser lifecycle and login, making suites independently executable.
Reset Before Add — Cart is reset before each product addition to ensure clean state across dependent tests.


Reports
After execution, reports are generated in the results/ folder:

log.html — Detailed step-by-step execution log
report.html — High-level pass/fail summary
output.xml — Machine-readable results for CI integration
