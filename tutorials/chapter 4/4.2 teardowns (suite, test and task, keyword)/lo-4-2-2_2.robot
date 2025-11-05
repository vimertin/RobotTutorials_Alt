*** Comments ***
[K2] Understand when Test|Task Teardown is executed and used

Key characteristics of Test|Task Teardown:

    Test|Task Teardown is a single keyword call with potential argument values.
    Executed after the test|task has been executed, regardless of its status.
    Runs even if the Test|Task Setup fails.
    If the Test|Task Teardown fails, the test|task is marked as failed in reports and logs.
    All keywords within the Test|Task Teardown are executed, even if one of them fails.
    Can be set globally for all tests|tasks in a suite and overridden locally.

Typical use cases:

    Logging out of an application after a test|task completes.
    Deleting test data created during the test|task.
    Restoring configurations altered during the test|task.
    Distinguishing phases of a test|task in setup (aka preparation or precondition checking), steps, and teardown (aka clean up or postconditions).


*** Settings ***
Resource            robotframework/chapter 4/keywords.resource

Test Teardown       Logout User    ${USER}[login]    # Default Teardown for all tests


*** Variables ***
&{USER}
...         login=captain
...         password=1234567890


*** Test Cases ***
Test with Default Teardown    # Default Teardown is applied
    Login User    ${USER}[login]    ${USER}[password]
    Do Some Testing

Another Test with Default Teardown    # Default Teardown is applied
    Login User    ${USER}[login]    ${USER}[password]
    Do Some Other Testing

Custom Teardown Test
    Perform Test Steps
    [Teardown]    Cleanup Specific Data    # Override the default teardown

No Teardown Test
    Perform Other Steps
    [Teardown]    NONE    # Override and disable the teardown by case-sensitive NONE
