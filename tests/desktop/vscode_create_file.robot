*** Settings ***
Resource    ../../resources/desktop/vscode.robot

*** Test Cases ***
Workspace Should Be Created With File And Opened In VSCode
    [Documentation]    Test creating a workspace with a file and opening it in VS Code
    ${cfg}=    Load Env
    ${workspace}=    Prepare Workspace For VSCode    ${cfg['desktop']['vscode_workspace']}
    ${file}=    Create File In Workspace    ${workspace}    ${cfg['desktop']['filename']}    ${cfg['desktop']['file_content']}
    File Should Exist In Workspace    ${file}
    Open Workspace In VSCode    ${workspace}
    Bring VSCode To Front