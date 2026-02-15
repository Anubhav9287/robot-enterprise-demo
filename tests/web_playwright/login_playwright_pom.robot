*** Settings ***
Resource    ../../resources/web_playwright/login.robot

*** Test Cases ***
User Should Be Able To Login With Playwright
    [Documentation]    Test successful user login using Playwright with Page Object Model
    [Teardown]    Close Playwright Browser
    Open Browser To Login Page With Playwright
    Input Username    tomsmith
    Input Password    SuperSecretPassword!
    Submit Credentials
    Login Page Should Display Success Message