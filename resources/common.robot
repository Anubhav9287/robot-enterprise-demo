*** Settings ***
Library    ${LIBRARIES}/Config.py

*** Variables ***
${ENV_FILE}    config/env.dev.yaml
${LIBRARIES}    ${CURDIR}/../libraries

*** Keywords ***
Load Env
    [Documentation]    Load environment configuration from YAML file
    ${cfg}=    Load    ${ENV_FILE}
    RETURN    ${cfg}