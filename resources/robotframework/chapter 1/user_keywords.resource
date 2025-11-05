*** Keywords ***
Print Something
    Log    Something

Add Two Numbers
    [Arguments]    ${A}    ${B}
    ${result}    Evaluate    ${A} + ${B}
    RETURN    ${result}
