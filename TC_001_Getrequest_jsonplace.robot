*** Settings ***
Library    RequestsLibrary

*** Variables ***
${Base_URL}  https://jsonplaceholder.typicode.com

*** Test Cases ***
get request test case
    Create Session  comm  ${Base_URL}
    ${response}=  Get On Session  comm  /comments
    Log To Console    ${response}
    Log To Console    ${response.status_code}
    Log To Console    ${response.content}