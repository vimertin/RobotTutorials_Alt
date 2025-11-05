*** Comments ***
[K2] Understand the basic concepts of Behavior-Driven Specification


*** Settings ***
Resource    robotframework/chapter 1/bdd_2.resource


*** Test Cases ***
Verify Server Connection And Login Functions
    Given The Server Is Connected Via 192.168.0.1 In Mode Headless    False
    When The User captain With Password 1234567890 Is Logged In
    Then The Connection Details Should Be Displayed
    And The Logout Of The User Is Possible
