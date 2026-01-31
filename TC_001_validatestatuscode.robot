*** Settings ***
Library  RequestsLibrary

*** Variables ***
${Base_URL}  https://dummyjson.com

*** Test Cases ***
VALIDATE RESPONSE STATUS TEST CASE
    Create Session  mytest  ${Base_URL}
    ${response}=  Get On Session  mytest  /carts
    log to console  ${response}
    log to console  ${response.status_code}
    ${actual}=  Convert To String    ${response.status_code}

    # validate status code
    should be equal  ${actual}  200