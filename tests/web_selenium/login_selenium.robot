*** Settings ***
Resource    ../../resources/web_selenium/login.robot

*** Test Cases ***
User Should Be Able To Login
    [Documentation]    Test successful user login with valid credentials
    [Teardown]    Close Selenium Browser
    Open Browser To Login Page
    Input Credentials    tomsmith    SuperSecretPassword!
    Submit Credentials
    Login Page Should Display Success Message