*** Settings ***
Documentation     Booking tests for MoRent
Resource          ../../resources/keywords.robot

Suite Setup       Open MoRent
Suite Teardown    Close MoRent

*** Test Cases ***
Book A Car End To End
    ${location}=     Get Default Location
    ${start_date}=   Get Future Date    2
    ${end_date}=     Get Future Date    5
    Validate Date Order    ${start_date}    ${end_date}
    Search Cars    ${location}    ${start_date}    ${end_date}
    Open First Car Details
    ${name}=    Generate Random Username 
    ${email}=   Generate Random Email
    ${phone}=   Get Default Phone
    Book Car    ${name}    ${phone}    ${email}
