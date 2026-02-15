*** Settings ***
Resource    ../../resources/api/users.robot

*** Test Cases ***
Get User Should Return Valid Data
    [Documentation]    Test retrieving a user by ID returns valid data
    Create API Session
    ${response}=    Get User By ID    1
    API Response Should Be Successful    ${response}
    API Response Should Contain User ID    ${response}    1
    API Response Should Contain Valid Email    ${response}