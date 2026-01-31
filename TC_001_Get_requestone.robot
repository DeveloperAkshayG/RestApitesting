*** Settings ***
Library    RequestsLibrary

*** Variables ***
${Base_URL}  https://api.github.com

*** Test Cases ***
tc_001_get_requestone test case
    Create Session  users  ${Base_URL}
    ${response}=  Get On Session  users  /users/octocat
    log to console  ${response}
    log to console  ${response.status_code}
    log to console  ${response.content}