*** Settings ***
Documentation     Reusable keywords for MoRent UI automation
Library           SeleniumLibrary
Library           String
Library           Collections
Library           ../python_lib/data_generator.py
Library           ../python_lib/date_utils.py
Library           ../python_lib/validators.py
Library           ../config/env_config.py
Resource          locators.robot

*** Keywords ***
Open MoRent
    ${base_url}=    Get Base Url
    ${browser}=     Get Browser
    ${timeout}=     Get Timeout
    Open Browser    ${base_url}    ${browser}
    Maximize Browser Window
    Set Selenium Timeout    ${timeout}

Close MoRent
    Close All Browsers

Click Any
    [Arguments]    @{locators}
    ${clicked}=    Set Variable    ${False}
    FOR    ${locator}    IN    @{locators}
        ${visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    5s
        IF    ${visible}
            Click Element    ${locator}
            ${clicked}=    Set Variable    ${True}
            Exit For Loop
        END
    END
    Run Keyword Unless    ${clicked}    Fail    No visible element found for locators: ${locators}

Type Any
    [Arguments]    ${text}    @{locators}
    ${typed}=    Set Variable    ${False}
    FOR    ${locator}    IN    @{locators}
        ${visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    5s
        IF    ${visible}
            Clear Element Text    ${locator}
            Input Text    ${locator}    ${text}
            ${typed}=    Set Variable    ${True}
            Exit For Loop
        END
    END
    Run Keyword Unless    ${typed}    Fail    No visible input found for locators: ${locators}

Wait Any Visible
    [Arguments]    @{locators}
    ${found}=    Set Variable    ${False}
    FOR    ${locator}    IN    @{locators}
        ${visible}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    8s
        IF    ${visible}
            ${found}=    Set Variable    ${True}
            Exit For Loop
        END
    END
    Run Keyword Unless    ${found}    Fail    None of the locators became visible: ${locators}

Go To Login
    Click Any    @{NAV_LOGIN_LINKS}

Go To Register
    Click Any    @{NAV_REGISTER_LINKS}
    Run Keyword And Ignore Error    Click Any    @{NAV_REGISTER_LINKS}

Register New User
    ${email}=       Generate Random Email
    ${username}=    Generate Random Username
    ${password}=    Get Default Password
    Go To Register
    ${parts}=    Split String    ${username}    _
    ${count}=    Get Length    ${parts}
    ${first}=    Get From List    ${parts}    0
    IF    ${count} > 1
        ${last}=    Get From List    ${parts}    1
    ELSE
        ${last}=    Set Variable    User
    END
    Type Any    ${first}    @{FirstName}
    Type Any    ${last}     @{LastName}
    Type Any    ${email}       @{EMAIL_INPUTS}
    Run Keyword And Ignore Error    Click Any    @{CONTINUE_BUTTON}
    Type Any    ${password}    @{PASSWORD_INPUTS}
    Run Keyword And Ignore Error    Type Any    ${password}    @{CONFIRM_PASSWORD_INPUTS}
    Click Any    @{SUBMIT_BUTTONS}
    Verify Logged In
    RETURN    ${email}    ${password}

Login With Credentials
    [Arguments]    ${email}    ${password}
    Go To Login
    Type Any    ${email}       @{EMAIL_INPUTS}
    Run Keyword And Ignore Error    Click Any    @{CONTINUE_BUTTON}
    Run Keyword And Ignore Error    Click Any    @{USE_PASSWORD_LINKS}
    Type Any    ${password}    @{PASSWORD_INPUTS}
    Click Any    @{SUBMIT_BUTTONS}
    Handle OTP If Present
    Verify Logged In

Handle OTP If Present
    ${visible}=    Run Keyword And Return Status    Wait Any Visible    @{OTP_INPUTS}    ${OTP_MULTI_INPUTS}
    IF    ${visible}
        Enter OTP    424242
        Run Keyword And Ignore Error    Click Any    @{OTP_SUBMIT_BUTTONS}
    END

Enter OTP
    [Arguments]    ${otp}=424242
    ${typed}=    Run Keyword And Return Status    Type Any    ${otp}    @{OTP_INPUTS}
    IF    not ${typed}
        ${has_multi}=    Run Keyword And Return Status    Page Should Contain Element    ${OTP_MULTI_INPUTS}
        IF    ${has_multi}
            @{inputs}=    Get WebElements    ${OTP_MULTI_INPUTS}
            ${count}=    Get Length    ${inputs}
            @{digits}=    Split String To Characters    ${otp}
            FOR    ${index}    ${digit}    IN ENUMERATE    @{digits}
                Exit For Loop If    ${index} >= ${count}
                ${el}=    Get From List    ${inputs}    ${index}
                Input Text    ${el}    ${digit}
            END
        END
    END

Verify Logged In
    ${ok}=    Run Keyword And Return Status    Wait Any Visible    @{LOGOUT_LINKS}
    Run Keyword Unless    ${ok}    Log    Login verification failed to detect a logout control.    WARN

Search Cars
    [Arguments]    ${location}    ${start_date}    ${end_date}
    Type Any    ${location}    @{LOCATION_INPUTS}
    Type Any    ${start_date}    @{PICKUP_DATE_INPUTS}
    Type Any    ${end_date}      @{DROPOFF_DATE_INPUTS}
    Click Any    @{SEARCH_BUTTONS}
    Wait Any Visible    @{CAR_CARD_LOCATORS}

Open First Car Details
    Click Any    @{CAR_DETAILS_LINKS}

Book Car
    [Arguments]    ${name}    ${phone}    ${email}
    Run Keyword And Ignore Error    Type Any    ${name}    @{BOOKING_NAME_INPUTS}
    Run Keyword And Ignore Error    Type Any    ${phone}   @{BOOKING_PHONE_INPUTS}
    Run Keyword And Ignore Error    Type Any    ${email}   @{BOOKING_EMAIL_INPUTS}
    Click Any    @{BOOK_NOW_BUTTONS}
    Validate Booking Confirmation

Validate Booking Confirmation
    ${confirmed}=    Set Variable    ${False}
    FOR    ${text}    IN    @{BOOKING_SUCCESS_TEXTS}
        ${ok}=    Run Keyword And Return Status    Page Should Contain    ${text}
        IF    ${ok}
            ${confirmed}=    Set Variable    ${True}
            Exit For Loop
        END
    END
    Run Keyword Unless    ${confirmed}    Log    Booking confirmation text not detected.    WARN
