# Robot Enterprise Demo

Automated testing framework using Robot Framework for API, Web (Selenium & Playwright), and Desktop (VSCode) testing.

## Project Structure

```
robot-enterprise-demo/
├── README.md                          # Project documentation
├── requirements.txt                   # Python dependencies
├── run_tests.sh                       # Test runner script
├── .gitignore                         # Git ignore rules
├── .github/
│   └── copilot-instructions.md        # GitHub Copilot guidelines
├── config/
│   └── env.dev.yaml                   # Development environment configuration
├── libraries/
│   ├── __init__.py                    # Python package marker
│   ├── Config.py                      # Configuration management library
│   ├── DesktopVSCode.py               # VSCode automation library
│   └── WebPlaywrightPOM.py            # Playwright POM library
├── resources/
│   └── common.robot                   # Shared Robot Framework keywords
├── tests/
│   ├── api/
│   │   └── users_api.robot            # API tests
│   ├── web_selenium/
│   │   └── login_selenium.robot       # Selenium web tests
│   ├── web_playwright/
│   │   └── login_playwright_pom.robot # Playwright web tests with POM
│   └── desktop/
│       └── vscode_create_file.robot   # Desktop/VSCode tests
└── output/
    └── (test results and logs)
```

## Setup

1. **Create Python virtual environment:**

   ```bash
   python3 -m venv .venv
   source .venv/bin/activate
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   rfbrowser init
   ```

## Running Tests

### Using the test runner script (recommended):

```bash
./run_tests.sh -d output tests/
```

### Run specific test suites:

```bash
./run_tests.sh -d output tests/api
./run_tests.sh -d output tests/web_selenium
./run_tests.sh -d output tests/web_playwright
./run_tests.sh -d output tests/desktop
```

### Manual execution with PYTHONPATH:

```bash
source .venv/bin/activate
export PYTHONPATH=$(pwd):$PYTHONPATH
robot -d output tests/
```

## Test Results

After running tests, view results in:

- **HTML Report:** `output/report.html`
- **HTML Log:** `output/log.html`
- **XML Results:** `output/output.xml`

## Technologies

- **Robot Framework** - Test automation framework
- **SeleniumLibrary** - Web testing with Selenium
- **Browser Library** - Web testing with Playwright
- **RequestsLibrary** - API testing
- **PyYAML** - Configuration management
