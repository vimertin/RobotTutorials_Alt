*** Comments ***
[K2] Understand the different types of paths that can be used to import libraries and resource files.


*** Settings ***
Library     OperatingSystem
Library     ../../../resources/python/CustomLibrary.py    # Relative path with path traversal
Library     ${EXECDIR}/tutorials/chapter 2/2.4 keywords imports/resources/AnotherLibrary.py    # Absolute path
Resource    robotframework/chapter 2/keywords.resource    # Relative path from PYTHONPATH
Resource    ${CURDIR}/resources/another_keywords.resource    # Absolute path


*** Test Cases ***
Example Test Case
    [Documentation]    This test case demonstrates importing libraries and resource files
    ...    using different types of paths.
    Run Keyword    Keyword From CustomLibrary
    Run Keyword    Keyword From AnotherLibrary
    Run Keyword    Keyword From Keywords Resource
    Run Keyword    Keyword From Another Keywords Resource


*** Keywords ***
Keyword From CustomLibrary
    [Documentation]    This keyword is defined in CustomLibrary.py.
    CustomLibrary.Connect    192.168.1.1
    ${conn_details}    CustomLibrary.Get Connection Details
    Log    ${conn_details}

Keyword From AnotherLibrary
    [Documentation]    This keyword is defined in AnotherLibrary.py.
    ${return}    AnotherLibrary.Keyword From Another Library
    Log    ${return}

Keyword From Keywords Resource
    [Documentation]    This keyword is defined in keywords.resource.
    keywords.Connect To Server
    keywords.Print Connection Details

Keyword From Another Keywords Resource
    [Documentation]    This keyword is defined in another_keywords.resource.
    another_keywords.Keyword From Another Keywords Resource
