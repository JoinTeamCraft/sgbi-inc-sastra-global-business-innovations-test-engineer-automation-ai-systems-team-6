*** Settings ***
Documentation     Search tests for MoRent
Resource          ../../resources/keywords.robot

Suite Setup       Open MoRent
Suite Teardown    Close MoRent

*** Test Cases ***
Search Cars By Location And Dates
    ${location}=     Get Default Location
    ${start_date}=   Get Future Date    10
    ${end_date}=     Get Future Date    20
    Validate Date Order    ${start_date}    ${end_date}
    Search Cars    ${location}    ${start_date}    ${end_date}
