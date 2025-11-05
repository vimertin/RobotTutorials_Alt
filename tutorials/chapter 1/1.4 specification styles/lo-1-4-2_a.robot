*** Comments ***
[K2] Understand the basic concepts of Behavior-Driven Specification


*** Settings ***
Resource    robotframework/chapter 1/bdd_1.resource


*** Test Cases ***
Opening Foundation Page
    Given The Website "http://robotframework.org" Is Open    browser=firefox
    When The User Clicks The "Foundation" Button
    Then The Page Title Should Be "Foundation | Robot Framework"
    And The Url Should Be "https://robotframework.org/foundation"
