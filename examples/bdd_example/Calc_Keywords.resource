*** Settings ***
Library     Calculator.py


*** Variables ***
${TERM}         ${EMPTY}
${RESULT}       ${EMPTY}


*** Keywords ***
The Calculator Is Running
    Log    Opening Calculator
    Start Calculator

The User Enters The Term "${TERM}"
    Log    Entering ${TERM}
    VAR    ${TERM}    ${TERM}    scope=TEST

The User Triggers The Calculation
    Log    Triggering Calculation
    ${RESULT}    Calculate Term    ${TERM}
    VAR    ${RESULT}    ${RESULT}    scope=TEST

The Result Should Be "${expected}"
    Log    Checking Result
    Should Be Equal As Numbers    ${RESULT}    ${expected}
