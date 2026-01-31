*** Settings ***
Library  RequestsLibrary

*** Variables ***
${Base_URL}  https://thetestingworldapi.com/

*** Test Cases ***
Get request i.e Get on session test case
    Create Session  Get_Technical_Details  ${Base_URL}
    ${response}=  Get On Session  Get_Technical_Details  api/technicalskills
    Log to Console  ${response}
    Log to Console  ${response.status_code}
    Log to Console  ${response.content}