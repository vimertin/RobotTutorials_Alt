*** Comments ***
[K2] Understand the concept of optional arguments and how they are documented.


*** Test Cases ***
Test Optional Arguments
    [Documentation]    This test case demonstrates the use of optional arguments.
    Log Message    Hello, World!
    Log Message    Hello, World!    level=ERROR    # optional argument -> level
    Log Message    Hello, World!    level=WARN    timestamp=True    # optional arguments -> level + timestamp
    Log Message    Hello, World!    timestamp=True    # optional argument -> timestamp


*** Keywords ***
Log Message
    [Documentation]    Logs a message with an optional log level and timestamp.
    ...    ${message} is the message to log.
    ...    ${level} is the log level (default is INFO).
    ...    ${timestamp} indicates whether to include a timestamp (default is False).
    [Arguments]    ${message}    ${level}=INFO    ${timestamp}=False    # optional arguments declared with default values
    VAR    ${log_message}    ${message}
    IF    ${timestamp}
        ${current_time}=    Get Time
        VAR    ${log_message}    ${log_message} - ${current_time}
    END
    Log   ${log_message}    ${level}
