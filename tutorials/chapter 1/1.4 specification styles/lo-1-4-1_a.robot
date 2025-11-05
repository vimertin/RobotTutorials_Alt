*** Comments ***
[K2] Understand the basic concepts of Keyword-Driven Specification

BEFORE RUNNING THIS TEST:
enter 'rfbrowser init' into your console


*** Settings ***
Library     Browser


*** Test Cases ***
Verify Foundation Link
    [Documentation]    Test case to verify the correct contents of a webpage
    Open Page    http://robotframework.org
    Click Button    Foundation
    Verify Title    Foundation | Robot Framework
    Verify Url    https://robotframework.org/foundation


*** Keywords ***
Open Page
    [Arguments]    ${page}
    New Browser    chromium    False
    New Page    ${page}

Click Button
    [Arguments]    ${button}
    Click    xpath=(.//a[normalize-space(text())='${button}'])[1]

Verify Title
    [Arguments]    ${expected_title}
    Get Title    equals    ${expected_title}

Verify Url
    [Arguments]    ${expected_url}
    Get Url    equals    ${expected_url}
