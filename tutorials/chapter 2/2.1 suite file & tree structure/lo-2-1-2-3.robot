*** Comments ***
[K2] Understand the purpose of the *** Test Cases *** or *** Tasks *** section.


*** Test Cases ***
Task/Test Case Name
    [Setup]    Setup The Test Case
    Keyword Call Without Arguments
    Keyword Call With Arguments
    [Teardown]    Teardown The Test Case


*** Keywords ***
Setup The Test Case
    Log    Test Case successfully set up!

Teardown The Test Case
    Log    Test Case successfully teared down!

Keyword Call Without Arguments
    Log    I don't need Arguments

Keyword Call With ${arguments}
    Log    I need ${arguments}
