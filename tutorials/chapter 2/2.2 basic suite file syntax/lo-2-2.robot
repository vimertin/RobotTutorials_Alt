*** Comments ***
[K2] Understand the basic syntax of test cases and tasks.


*** Settings ***
Documentation       This is a basic test suite to understand the syntax of test cases and tasks.


*** Variables ***
${MESSAGE}      Hello, Robot Framework!


*** Test Cases ***
Example Test Case
    [Documentation]    This is an example test case.
    Log    ${MESSAGE}
    Should Be Equal    ${MESSAGE}    Hello, Robot Framework!
