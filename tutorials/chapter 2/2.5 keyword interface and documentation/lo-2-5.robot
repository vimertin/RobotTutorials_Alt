*** Comments ***
[K2] Understand the structure of keyword interfaces and how to interpret keyword documentation.

To generate the keyword documentation, you can use the libdoc command.
...    For example, to generate the documentation for the keywords.resource file,
...    you can run the following command in the terminal:
...    libdoc ../../../resources/robotframework/chapter\ 2/keywords.resource keywords.html

Similarly, you can generate the documentation for the OperatingSystem documentation:
...    libdoc    OperatingSystem OperatingSystem.html


*** Settings ***
Resource    robotframework/chapter 2/keywords.resource


*** Test Cases ***
Show Keyword Documentation
    [Documentation]    This test case demonstrates the use of
    ...    documented keywords from a library and a resource file.
    Connect To Server    # Keyword with missing documentation
    Login Admin    # Keyword with basic documentation
    Verify User Details    hulk    Bruce Banner    # Keyword with documentation and arguments
