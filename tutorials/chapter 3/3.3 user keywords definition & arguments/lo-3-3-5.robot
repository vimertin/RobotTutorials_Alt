*** Comments ***
[K2] Understand the purpose and syntax of the [Arguments] setting in User Keywords.


*** Variables ***
${DEFAULT_USERNAME}     default_user
${DEFAULT_PASSWORD}     default_pass


*** Test Cases ***
Test User Keyword With Arguments
    [Documentation]    This test case demonstrates how to use user keywords with arguments.
    Login User    admin    admin_pass
    Login User    ${DEFAULT_USERNAME}    ${DEFAULT_PASSWORD}
    Login User    guest    guest_pass


*** Keywords ***
Login User
    [Documentation]    Logs in a user with the provided username and password.
    [Arguments]    ${username}    ${password}
    Log    Logging in with username: '${username}' and password: '${password}'
    # Here you would add the actual login steps, e.g., inputting the username and password into a login form
