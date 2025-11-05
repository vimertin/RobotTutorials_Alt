*** Comments ***
[K2] Understand how multiple lines can be used to define scalar variables


*** Variables ***
${EXAMPLE}          This value is joined
...                 together with a space.
${MULTILINE}        First line.
...                 Second line.
...                 separator=\n
${SEARCH_URL}       https://example.com/search
...                 ?query=robot+framework
...                 &page=1
...                 &filter=recent
...                 &lang=en
...                 &category=test-automation
...                 separator=

# ${SEARCH_URL} will contain:
# https://example.com/search?query=robot+framework&page=1&filter=recent&lang=en&category=test-automation


*** Test Cases ***
Log Example
    Log    ${EXAMPLE}

Log Multiline
    Log    ${MULTILINE}

Log Search Url
    Log    ${SEARCH_URL}
