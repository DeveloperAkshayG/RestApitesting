*** Settings ***
Library    RequestsLibrary

*** Variables ***
${Base_URL}  https://jsonplaceholder.typicode.com

*** Test Cases ***
get request test case
    Create Session  place  ${Base_URL}
    ${response}=  Get On Session  place  /posts
    log to console  ${response}
    log to console  ${response.status_code}
    log to console  ${response.content}