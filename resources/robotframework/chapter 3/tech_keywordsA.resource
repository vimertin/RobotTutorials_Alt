*** Settings ***
Library     python/A.py
Resource    variables.resource


*** Keywords ***
Keyword From A
    [Arguments]    ${arg}
    ${log_from_a}    Log From A    ${arg}
    Log    Keyword From A with argument: ${arg}
    Log    Keyword From A.py: ${log_from_a}
