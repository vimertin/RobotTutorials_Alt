*** Comments ***
[K2] Understand the concept of return type hints.


*** Settings ***
Library     python/Coordinates.py


*** Test Cases ***
Perform Coordinate Creation and Updates
    [Documentation]    This task demonstrates the use of return type hints.
    ...    Hover over the library functions to get detailed information on return types.
    Click On Coordinates    15    5
    ${result}=    Get Coordinates
    Log    \nThe coordinates are: ${result}
    ${added_coordinates}=    Add To Coordinates    5    10
    Log    New coordinates are: ${added_coordinates}
