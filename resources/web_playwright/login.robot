*** Settings ***
Library    Browser
Library    ${LIBRARIES}/WebPlaywrightPOM.py
Resource   ../common.robot

*** Variables ***
${LIBRARIES}    ${CURDIR}/../../libraries

*** Keywords ***
Open Browser To Login Page With Playwright
    [Documentation]    Open The Internet login page using Playwright
    ${cfg}=    Load Env
    ${base}=    Set Variable    ${cfg['web']['base_url']}
    ${headless}=    Set Variable    ${cfg['web']['headless']}
    New Browser    chromium    headless=${headless}
    New Context
    New Page    ${base}/login

Input Username
    [Documentation]    Enter username in the login form
    [Arguments]    ${username}
    ${selector}=    Get Selector    username
    Fill Text    ${selector}    ${username}

Input Password
    [Documentation]    Enter password in the login form
    [Arguments]    ${password}
    ${selector}=    Get Selector    password
    Fill Text    ${selector}    ${password}

Submit Credentials
    [Documentation]    Click the login submit button
    ${selector}=    Get Selector    submit
    Click    ${selector}

Login Page Should Display Success Message
    [Documentation]    Verify the login success message is displayed
    ${selector}=    Get Selector    flash
    ${msg}=    Get Text    ${selector}
    Should Contain    ${msg}    You logged into a secure area!

Close Playwright Browser
    [Documentation]    Close the browser and context
    Close Browser
