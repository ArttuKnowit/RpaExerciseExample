*** Settings ***
Library     Browser
Resource    common_vars.resource
Variables    locators.py


*** Keywords ***
Open Task Page
    New Browser    chromium    headless=False
    New Page    ${URL}/login

Login To Page
    [Arguments]    ${username}    ${password}
    Type Text    ${LOGIN_USERNAME_FIELD}    ${username}
    Type Secret    ${LOGIN_PASSWORD_FIELD}    $password
    Click    ${LOGIN_BUTTON}

Suite Setup Task
    Open Task Page
    Login To Page    ${USERNAME}    ${PASSWORD}

Suite Teardown Task
    Close Browser
