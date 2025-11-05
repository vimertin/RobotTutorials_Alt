*** Comments ***
[K2] Understand how to create variables using the VAR statement


*** Settings ***
Library     OperatingSystem
Library     String


*** Variables ***
${FILE_DIR}     ${CURDIR}/server/logs/


*** Test Cases ***
Test with VAR
    [Documentation]    This test case demonstrates how to create variables using the VAR statement.
    VAR    ${filename}    ${FILE_DIR}test.log
    ${file}    Get File    ${filename}
    ${time}    Get Time
    ${login}    Get Login From File    ${file}
    ${length}    Get Length    ${file}
    VAR    &{file_info}
    ...    name=${filename}
    ...    content=${file}
    ...    time=${time}
    ...    login=${login}
    ...    length=${length}
    Log    File Info: ${file_info}
    IF    '${login}' == 'matti'
        VAR    &{USER}    name=Matti    address=xxx    phone=123
    ELSE
        VAR    &{USER}    name=Teppo    address=yyy    phone=456
    END
    Log    User Info: ${USER}


*** Keywords ***
Get Login From File
    [Documentation]    Extracts the login information from the file content.
    [Arguments]    ${file_content}
    ${lines}    Split String    ${file_content}    \n
    FOR    ${line}    IN    @{lines}
        IF    '${line}'.startswith('Login:')    VAR    ${login}    ${line}[7:]
    END
    RETURN    ${login}
