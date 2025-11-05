*** Comments ***
[K2] Understand how transitive imports of resource files and libraries work.


*** Settings ***
Resource    robotframework/chapter 3/functional_keywords.resource


*** Test Cases ***
Test Transitive Imports
    [Documentation]    This test case demonstrates how transitive imports of resource files and libraries work.
    Functional Keyword    ${EXAMPLE_VARIABLE}
