*** Settings ***
Library  RequestsLibrary

*** Variables ***
${Base_URL}  https://thetestingworldapi.com/

*** Test Cases ***
TC_001_Get_Request test case
	Create Session  Get_Student_Details  ${Base_URL}
	${response}=  Get On Session  Get_Student_Details  api/studentsDetails
	Log to Console  ${response}
	Log to Console  ${response.status_code}
	Log to Console  ${response.content}