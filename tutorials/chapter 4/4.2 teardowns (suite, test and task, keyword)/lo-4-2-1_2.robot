*** Comments ***
[K2] Understand when Suite Teardown is executed and used

Key characteristics of Suite Teardown:

    Suite Teardown is a single keyword call with potential argument values.
    Executed after all tests|tasks and child suites have completed.
    Runs even if the Suite Setup fails or any test|task within the suite fails.
    If the Suite Teardown fails, all tests|tasks in the suite are marked as failed in reports and logs.
    All keywords within the Suite Teardown are executed, even if one of them fails, ensuring all cleanup actions are attempted.

Typical use cases:

    Cleaning up the environment after all test|task executions.
    Performing actions that need to occur after the entire suite has finished running.


*** Settings ***
Suite Teardown      Close All Resources    force=True


*** Test Cases ***
First Test Case
    [Documentation]    This is a demo test case
    Log    First test case executed...

Second Test Case
    [Documentation]    This is another demo test case
    Log    Second test case executed...


*** Keywords ***
Close All Resources
    [Documentation]    Example keyword for teardown
    [Arguments]    ${force}=False
    Log    Resources closed (forced = ${force})...
