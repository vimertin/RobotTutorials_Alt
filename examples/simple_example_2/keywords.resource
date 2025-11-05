*** Settings ***
Library     Collections
Library     DateTime
Library     String


*** Variables ***
${STORED_TEXT}      ${EMPTY}


*** Keywords ***
Store Text
    [Arguments]    ${text}
    Log    The text "${text}" will be stored in the variable \${STORED_TEXT}.
    VAR    ${STORED_TEXT}    ${text}    scope=SUITE

Add Text To Stored Text
    [Arguments]    ${text}
    ${full_text}=    Set Variable    ${STORED_TEXT} ${text}
    Log    The resulting text is: ${full_text}
    VAR    ${STORED_TEXT}    ${full_text}    scope=SUITE

Verify Stored Text Length
    [Arguments]    ${expected_length}
    Length Should Be    ${STORED_TEXT}    ${expected_length}

Get Stored Text
    RETURN    ${STORED_TEXT}

Verify Correct Greeting
    [Arguments]    ${greeting}
    IF    $greeting == 'Hail Our Robot Overlords!'
        Log To Console    \nYou may proceed...
    ELSE
        Fail    Sorry. But that was the wrong answer... Bye Bye...
    END
