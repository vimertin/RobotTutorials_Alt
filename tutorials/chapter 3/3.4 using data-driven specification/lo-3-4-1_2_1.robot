*** Comments ***
[K2] Understand the basic concept and syntax of Data-Driven Specification


*** Test Cases ***
Addition Tests
    [Documentation]    This test case demonstrates the Data-Driven Specification style.
    [Template]    Perform Addition
    1    2    3
    2    3    5
    3    4    7
    4    5    9


*** Keywords ***
Perform Addition
    [Arguments]    ${a}    ${b}    ${expected}
    ${result}=    Evaluate    ${a} + ${b}
    Should Be Equal As Integers    ${result}    ${expected}
