*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Keywords ***
Open Browser To Login Page
    [Documentation]    Open The Internet login page in Selenium
    ${cfg}=    Load Env
    ${base}=    Set Variable    ${cfg['web']['base_url']}
    ${browser}=    Set Variable    ${cfg['web']['selenium_browser']}
    Open Browser    ${base}/login    ${browser}
    Maximize Browser Window

Input Credentials
    [Documentation]    Enter username and password for login
    [Arguments]    ${username}    ${password}
    Input Text    id=username    ${username}
    Input Password    id=password    ${password}

Submit Credentials
    [Documentation]    Click the login submit button
    Click Button    css=button[type="submit"]

Login Page Should Display Success Message
    [Documentation]    Verify the login success message is displayed
    Page Should Contain    You logged into a secure area!

Close Selenium Browser
    [Documentation]    Close the browser session
    Close Browser
