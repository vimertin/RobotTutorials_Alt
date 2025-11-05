*** Comments ***
[K2] Understand the concept of named arguments and how to set argument values by their name.


*** Test Cases ***
Test Escaping Equal Sign
    [Documentation]    Example of conflicting equal signs.
    ...    First argument gets the value 'second=2' and the second argument gets the value 'Second=2'
    Should Be Equal    second\=2    Second\=2    ignore_case=True

Test Creating Users
    [Documentation]    This test case demonstrates the use of named arguments.
    Create User    name=John Doe    email=john.doe@example.com    role=admin    active=True
    Create User    name=Jane Smith    email=jane.smith@example.com    active=False


*** Keywords ***
Create User
    [Documentation]    Creates a user with the given details.
    ...    ${name} is the name of the user.
    ...    ${email} is the email of the user.
    ...    ${role} is the role of the user (default is user).
    ...    ${active} indicates whether the user is active (default is True).
    [Arguments]    ${name}    ${email}    ${role}=user    ${active}=True
    Log    \nCreating user: ${name}, ${email}, ${role}, ${active}
