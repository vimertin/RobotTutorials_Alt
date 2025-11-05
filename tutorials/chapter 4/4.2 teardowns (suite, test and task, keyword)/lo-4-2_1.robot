*** Comments ***
[K2] Understand the different levels where and how Teardowns can be defined and when they are executed

Typical use cases for Teardowns include:

    Cleaning up the system under test after a test|task has been executed.
    Closing connections to databases, files, or other resources.
    Resetting the system under test to a known state.
    Closing user sessions or logging out users.


*** Settings ***
Suite Teardown      Teardown Environment    dataset=Config_C3


*** Test Cases ***
First Test Case
    [Documentation]    This is a demo test case
    Log    First test case executed...

Second Test Case
    [Documentation]    This is another demo test case
    [Setup]    Cleanup Database    database=mysql
    Log    Second test case executed...


*** Keywords ***
Teardown Environment
    [Documentation]    Example keyword for environment teardwon
    [Arguments]    ${dataset}
    Log    Environment with '${dataset}' shut down...

Cleanup Database
    [Documentation]    Example keyword for database initialization
    [Arguments]    ${database}
    Log    Database '${database}' cleanup finished...
