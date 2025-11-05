*** Comments ***
[K2] Understand how to define and use test|task templates

*** Settings ***
Test Template    Perform Multiplication

*** Test Cases ***
Multiplication Tests
    [Documentation]    This test case demonstrates how to define and use test templates.
    1    2    2
    2    3    6
    3    4    12
    4    5    20

*** Keywords ***
Perform Multiplication
    [Arguments]    ${a}    ${b}    ${expected}
    ${result}=    Evaluate    ${a} * ${b}
    Should Be Equal As Integers    ${result}    ${expected}