*** Settings ***
Library     python/B.py
Resource    variables.resource


*** Keywords ***
Keyword From B
    [Arguments]    ${arg}
    ${log_from_b}    Log From B    ${arg}
    Log    Keyword From B with argument: ${arg}
    Log    Keyword From B.py: ${log_from_b}
