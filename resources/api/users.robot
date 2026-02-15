*** Settings ***
Library    RequestsLibrary
Resource   ../common.robot

*** Keywords ***
Create API Session
    [Documentation]    Initialize a session with the API base URL
    ${cfg}=    Load Env
    ${base}=    Set Variable    ${cfg['api']['base_url']}
    Create Session    api    ${base}    verify=False

Get User By ID
    [Documentation]    Retrieve a user by ID from the API
    [Arguments]    ${user_id}
    ${resp}=    GET On Session    api    /users/${user_id}
    RETURN    ${resp}

API Response Should Be Successful
    [Documentation]    Verify the API response status is 200
    [Arguments]    ${response}
    Status Should Be    200    ${response}

API Response Should Contain User ID
    [Documentation]    Verify the response contains the expected user ID
    [Arguments]    ${response}    ${expected_id}
    ${json}=    Set Variable    ${response.json()}
    Should Be Equal As Integers    ${json["id"]}    ${expected_id}

API Response Should Contain Valid Email
    [Documentation]    Verify the response contains a valid email address
    [Arguments]    ${response}
    ${json}=    Set Variable    ${response.json()}
    Should Contain    ${json["email"]}    @
