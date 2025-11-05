*** Settings ***
Resource    tech_keywordsA.resource
Resource    tech_keywordsB.resource

*** Keywords ***
Functional Keyword
    [Arguments]    ${arg}
    Keyword From A    ${arg}
    Keyword From B    ${arg}
    Log    Functional keyword executed with argument: ${arg}