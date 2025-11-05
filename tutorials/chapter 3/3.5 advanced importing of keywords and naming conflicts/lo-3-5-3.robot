*** Comments ***
[K2] Explain how naming conflicts can happen and how to mitigate them.


*** Settings ***
Library     python/MockTelnet.py
Library     python/MockSSH.py


*** Variables ***
${USERNAME}     user
${PASSWORD}     pass
${HOST}         localhost
${PORT}         22


*** Test Cases ***
Testcase With Naming Conflicts
    [Documentation]    This test case demonstrates how naming conflicts can happen.
    Open Connection    ${HOST}
    Login    ${USERNAME}    ${PASSWORD}
    ${telnet_init} =    Read Until Prompt
    Close Connection

Test Using Telnet
    [Documentation]    This test case demonstrates how naming conflicts can happen and how to mitigate them.
    MockTelnet.Open Connection    ${HOST}
    MockTelnet.Login    ${USERNAME}    ${PASSWORD}
    ${telnet_init} =    MockTelnet.Read Until Prompt
    MockTelnet.Close Connection

Test Using SSH
    [Documentation]    This test case demonstrates how naming conflicts can happen and how to mitigate them.
    MockSSH.Open Connection    ${HOST}    ${PORT}
    MockSSH.Login    ${USERNAME}    ${PASSWORD}
    ${ssh_init} =    MockSSH.Read Until Prompt
    MockSSH.Close Connection
