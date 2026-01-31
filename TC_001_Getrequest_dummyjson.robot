*** Settings ***
Library    RequestsLibrary

*** Variables ***
${Base_URL}  https://dummyjson.com

*** Test Cases ***
DUMMY JSON TEST CASE
    Create Session  dummy  ${Base_URL}
    ${response}=  Get On Session  dummy  /products
    log to console  ${response}
    log to console  ${response.status_code}
    log to console  ${response.content}
