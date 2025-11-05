*** Comments ***
[K2] Understand the difference between argument kinds.


*** Test Cases ***
Show Argument Kinds
    [Documentation]    This test case demonstrates the different kinds of arguments.
    Positional Or Named Arguments    arg1    arg2
    Positional Or Named Arguments    arg1    arg2=arg2
    Positional Or Named Arguments    arg1
    Variable Number Of Positional Arguments    arg1    arg2    arg3
    Named Only Arguments    named_arg1=arg1    named_arg2=arg2
    Free Named Arguments    arg1    arg2    free_named_arg1=arg3    free_named_arg2=arg4


*** Keywords ***
Positional Or Named Arguments
    [Arguments]    ${arg1}    ${arg2}=default_value
    Log   Positional or Named Arguments: ${arg1}, ${arg2}

Variable Number Of Positional Arguments
    [Arguments]    @{args}
    Log    Variable Number of Positional Arguments: ${args}

Named Only Arguments
    [Arguments]    ${named_arg1}    ${named_arg2}
    Log    Named Only Arguments: ${named_arg1}, ${named_arg2}

Free Named Arguments
    [Arguments]    ${arg1}    ${arg2}    &{free_named_args}
    Log    Free Named Arguments: ${arg1}, ${arg2}, ${free_named_args}
