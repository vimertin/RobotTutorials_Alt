*** Comments ***
[K1] Recall the key attributes of the syntax that makes Robot Framework simple and human-readable


*** Settings ***
Documentation       A test suite for valid login.
...
...                 Keywords are imported from the resource file

Resource            robotframework/chapter 1/keywords.resource

Suite Setup         Connect To Server
Suite Teardown      Disconnect
Test Teardown       Logout User


*** Test Cases ***
Access All Users With Admin Rights
    [Documentation]    Tests if all users can be accessed with Admin User.
    Login Admin
    Verify All Users

Create User With Admin Rights
    [Documentation]    Tests if a new user can be created with Admin User.
    Login Admin
    Create New User
    ...    name=Peter Parker
    ...    login=spider
    ...    password=123spiderman321
    ...    right=user
    Verify User Details    spider    Peter Parker
    Logout User
    Login User    spider    123spiderman321
