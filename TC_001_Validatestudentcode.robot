*** Settings ***
Library  RequestsLibrary

*** Variables ***
${Base_URL}  https://thetestingworldapi.com
${StudentID}  28

*** Test Cases ***
TC_001_VALIDATE_RESPONSE_CODE TEST CASE
    Create Session  studentdetails  ${Base_URL}
    ${response}=  Get On Session  studentdetails  /api/studentsDetails/${StudentID}
    log to console  ${response}
    log to console  ${response.status_code}
    log to console  ${response.content}

    ${actual_code}=  Convert To String    ${response.status_code}
    
    should be equal  ${actual_code}  200