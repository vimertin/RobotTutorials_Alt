*** Comments ***
[K2] Understand when Keyword Setup is executed and used


*** Test Cases ***
Test User Actions
    Perform User Actions    Robotframework


*** Keywords ***
Perform User Actions
    [Arguments]    ${action}
    [Setup]    Open User Connection
    Perform Action    ${action}

Open User Connection
    Log    Open the connection!

Perform Action
    [Arguments]    ${action}
    Log    Do Something with ${action}!
