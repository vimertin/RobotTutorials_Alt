*** Settings ***
Library     Browser


*** Keywords ***
The Website "${website}" Is Open
    [Arguments]    ${browser}=chromium
    New Browser    ${browser}    False
    New Page    ${website}

The User Clicks The "${button}" Button
    Click    xpath=(.//a[normalize-space(text())='${button}'])[1]

The Page Title Should Be "${expected_title}"
    Get Title    equals    ${expected_title}

The Url Should Be "${expected_url}"
    Get Url    equals    ${expected_url}
