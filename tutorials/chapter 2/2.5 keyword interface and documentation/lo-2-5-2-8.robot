*** Comments ***
[K2] Understand the concept of argument types and automatic type conversion.


*** Settings ***
Library     python/Coordinates.py


*** Test Cases ***
Test Conversion
    [Documentation]    Test case to demonstate argument types of user defined library
    Click On Coordinates    10    20    # This will work
    Click On Coordinates    10    Not_A_Number    # This will fail
