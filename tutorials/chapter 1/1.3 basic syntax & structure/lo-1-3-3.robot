*** Comments ***
[K2] Explain the difference between User Keywords and Library Keywords


*** Settings ***
Library     robotframework/chapter 1/LibraryKeywords.py
Resource    robotframework/chapter 1/user_keywords.resource


*** Test Cases ***
Print From Library
    [Documentation]    This test cases prints from a library keyword
    Print Anything

Subtract Numbers
    [Documentation]    This testcase uses subtraction from a library keyword
    ${result}    Subtract Two Numbers    10    5
    Log    ${result}

Print From Keyword
    [Documentation]    This testcase prints from a user keyword
    Print Something

Add Numbers
    [Documentation]    This testcases uses addition from a user keyword
    ${result}    Add Two Numbers    10    5
    Log    ${result}
