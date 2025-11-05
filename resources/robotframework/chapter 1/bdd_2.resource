*** Settings ***
Library     python/CustomLibrary.py


*** Keywords ***
The Server Is Connected Via ${server_ip} In Mode Headless
    [Arguments]    ${headless}=True
    Connect    ${server_ip}
    ${conn_details}    Get Connection Details
    Log    Headless Mode = ${headless}
    Log    ${conn_details}

The User ${username} With Password ${password} Is Logged In
    Login User    ${username}    ${password}

The Connection Details Should Be Displayed
    ${user_details}    Get User Details
    Log    ${user_details}

The Logout Of The User Is Possible
    Logout User
    Run Keyword And Expect Error    PermissionError: Token not valid or account locked.    Get User Details
    Disconnect
    Run Keyword And Expect Error    SystemError: No Connection established! Connect to server first!    Get Connection Details