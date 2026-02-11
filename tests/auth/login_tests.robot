*** Settings ***
Documentation     Auth tests for MoRent
Resource          ../../resources/keywords.robot

Suite Setup       Open MoRent
Suite Teardown    Close MoRent

*** Test Cases ***
Register New User
    ${email}    ${password}=    Register New User
    Set Suite Variable    ${REGISTERED_EMAIL}    ${email} 
    Set Suite Variable    ${REGISTERED_PASSWORD}    ${password}  

Login With Registered User
    ${email}=       Get Test Email
    ${password}=    Get Test Password
    Login With Credentials    ${email}    ${password}
