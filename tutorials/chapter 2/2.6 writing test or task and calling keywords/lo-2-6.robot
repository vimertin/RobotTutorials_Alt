*** Comments ***
[K2] Understand how to call imported keywords and how to structure keyword calls.


*** Test Cases ***
Mandatory Positional Arguments
    [Documentation]    Only mandatory arguments are used positionally.
    Should Be Equal    1    1

Mixed Positional Arguments
    [Documentation]    Mandatory and optional arguments are used positionally.
    ...
    ...    It is hard to figure out what the values are doing and which arguments are filled,
    ...    without looking into the keyword documentation.
    ...    Even though the argument `values` is kept at its default value `True` it must be set
    ...    if later arguments shall be set positionally.
    Should Be Equal    hello    HELLO    Values are case-insensitive NOT equal    True    True

All Named Arguments
    [Documentation]    Arguments are used named.
    ...
    ...    It is clear what the values are doing and which arguments are filled and order is not relevant.
    ...    The argument `values` can be omitted and the order can be mixed
    Should Be Equal    second=HELLO    first=hello    ignore_case=True    msg=Values are case-insensitive NOT equal

Mixed Named and Positional Arguments
    [Documentation]    Arguments are used named and positionally.
    ...
    ...    The positional arguments must be in order, but the subsequent named arguments
    ...    may be in an arbitrary order.
    ...    The first arg has the string value `" hello    space "` and the second arg 
    ...    has the string value `"HELLO    SPACE"`.
    Should Be Equal
    ...    \ hello \ space \
    ...    HELLO \ SPACE
    ...    ignore_case=True
    ...    strip_spaces=True
    ...    msg=Values are case-insensitive NOT equal
