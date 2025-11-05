# BEHAVIOUR-DRIVEN TESTING (GHERKIN)

This example contains a test case written in a _BDD-style_ with _embedded_ arguments

## Test Object

We are testing a _fake_ Calculator implemented in _Calculator.py._ It provides the functions

- start_calculator
- calculate_term(term)

## Test Suite

This test suite _(Calculator_Test_Suite.robot)_ contains a test written in a _BDD-style_.
The prefixes _Given/When/Then/And_ are dropped when they are matched to the respective keywords in _Calc_keywords.resource_.
Arguments like _"1 + 1"_ are passed as embedded arguments to improve the readability. Note how the embedded arguments like "`${term}`" or "`${expected}`" _(in Calc_keywords.resource)_ are mentioned in the keyword name and later used as variables inside the keyword. Adding quotes around embedded arguments is optional - but a good practice to improve readability.
The Keyword _Set Test Variable_ is used to make a variables available everywhere within the test (as the variable scope is limited to the keyword by default).
