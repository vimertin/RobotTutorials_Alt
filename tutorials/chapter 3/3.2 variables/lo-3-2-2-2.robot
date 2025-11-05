*** Comments ***
[K2] Understand how to access primitive data types


*** Variables ***
${STRING}           This is a string
${STILL_STRING}     8270    # These are the four characters 8, 2, 7, and 0
${INTEGER}          ${42}
${FLOAT}            ${3.14}    # Dot is used as decimal separator
${BOOLEAN}          ${True}    # Case-insensitive
${NOTHING}          ${NONE}
${EMPTY_STRING}     ${EMPTY}
${ANSWER}           The answer is ${INTEGER}    # This will be 'The answer is 42'


*** Test Cases ***
Log Variable Values And Types
    [Documentation]    Test case evaluates the primitive data types and logs them

    ${string_type}    Evaluate    type($STRING).__name__
    ${still_string_type}    Evaluate    type($STILL_STRING).__name__
    ${integer_type}    Evaluate    type($INTEGER).__name__
    ${float_type}    Evaluate    type($FLOAT).__name__
    ${boolean_type}    Evaluate    type($BOOLEAN).__name__
    ${nothing_type}    Evaluate    type($NOTHING).__name__
    ${empty_string_type}    Evaluate    type($EMPTY_STRING).__name__
    ${answer_type}    Evaluate    type($ANSWER).__name__

    Log    value=${STRING} | type=${string_type}
    Log    value=${STILL_STRING} | type=${still_string_type}
    Log    value=${INTEGER} | type=${integer_type}
    Log    value=${FLOAT} | type=${float_type}
    Log    value=${BOOLEAN} | type=${boolean_type}
    Log    value=${NOTHING} | type=${nothing_type}
    Log    value=${EMPTY_STRING} | type=${empty_string_type}
    Log    value=${ANSWER} | type=${answer_type}
