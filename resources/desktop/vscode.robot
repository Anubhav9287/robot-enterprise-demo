*** Settings ***
Library    ${LIBRARIES}/DesktopVSCode.py
Library    OperatingSystem
Resource   ../common.robot

*** Variables ***
${LIBRARIES}    ${CURDIR}/../../libraries

*** Keywords ***
Prepare Workspace For VSCode
    [Documentation]    Create and prepare a workspace directory for VS Code
    [Arguments]    ${workspace_path}
    ${cfg}=    Load Env
    ${ws}=    Ensure Workspace    ${workspace_path}
    RETURN    ${ws}

Create File In Workspace
    [Documentation]    Create a file with content in the workspace
    [Arguments]    ${workspace}    ${filename}    ${content}
    ${file_path}=    DesktopVSCode.Create File    ${workspace}    ${filename}    ${content}
    RETURN    ${file_path}

Open Workspace In VSCode
    [Documentation]    Open the workspace using VS Code CLI
    [Arguments]    ${workspace_path}
    DesktopVSCode.Open In VS Code    ${workspace_path}

Bring VSCode To Front
    [Documentation]    Focus VS Code window on macOS
    DesktopVSCode.Focus VS Code

File Should Exist In Workspace
    [Documentation]    Verify that a file exists in the workspace
    [Arguments]    ${file_path}
    File Should Exist    ${file_path}
