*** Settings ***
Documentation     Locators for MoRent application
Library           SeleniumLibrary

*** Variables ***
${BASE_URL}    https://morent-car.archisacademy.com/

@{NAV_LOGIN_LINKS}    xpath=//a[normalize-space()='Login' or normalize-space()='Log in' or normalize-space()='Sign in' or normalize-space()='Sign In']    xpath=//button[normalize-space()='Login' or normalize-space()='Log in' or normalize-space()='Sign in' or normalize-space()='Sign In']    xpath=//button[@component='SignInButton']
@{NAV_REGISTER_LINKS}    xpath=//button[@component='SignInButton']    xpath=//button[normalize-space()='Sign up' or normalize-space()='Sign Up' or normalize-space()='Create account' or normalize-space()='Create Account']    xpath=//a[contains(@class,'cl-footerActionLink') and (contains(normalize-space(),'Sign up') or contains(normalize-space(),'Create'))]
@{Sinup}       xpath=//button[@component='SignInButton']
@{Singup-Button}      xpath=//a[@class='cl-footerActionLink 🔒️ cl-internal-1y379sr']
@{FirstName}  xpath=//input[@id='firstName-field']
@{LastName}   xpath=//input[@id='lastName-field']
@{Email}      xpath=//input[@id='emailAddress-field']
@{Password}   xpath=//input[@id='password-field']

@{EMAIL_INPUTS}    xpath=//input[@type='email']  xpath=//input[@id='identifier-field']  xpath=//input[@id='emailAddress-field']    xpath=//input[contains(@name,'email')]    xpath=//input[contains(@placeholder,'Email')]
@{CONTINUE_BUTTON}   xpath=//button[contains(@class,'cl-formButtonPrimary')]   xpath=//button[normalize-space()='Continue' or normalize-space()='Next' or normalize-space()='Submit' or normalize-space()='Register' or normalize-space()='Sign up' or normalize-space()='Login']
@{USE_PASSWORD_LINKS}    xpath=//button[normalize-space()='Use password' or normalize-space()='Use Password' or normalize-space()='Use your password']    xpath=//a[normalize-space()='Use password' or normalize-space()='Use Password' or normalize-space()='Use your password']    xpath=//button[contains(translate(normalize-space(.),'PASSWORD','password'),'password') and contains(translate(normalize-space(.),'USE','use'),'use')]
@{USERNAME_INPUTS}    xpath=//input[contains(@name,'user') or contains(@name,'name')]    xpath=//input[contains(@placeholder,'Username') or contains(@placeholder,'Name')]
@{PASSWORD_INPUTS}    xpath=//input[@type='password']    xpath=//input[@id='password-field']    xpath=//input[@id='password']    xpath=//input[contains(@name,'password')]    xpath=//input[contains(@placeholder,'Password')]
@{CONFIRM_PASSWORD_INPUTS}    xpath=//input[contains(@name,'confirm') or contains(@placeholder,'Confirm')]

@{OTP_INPUTS}    xpath=//input[@inputmode='numeric' and (@autocomplete='one-time-code' or contains(@name,'otp') or contains(@id,'otp'))]    xpath=//input[contains(@name,'code') or contains(@id,'code') or contains(@placeholder,'code')]    xpath=//input[@type='tel' and (@autocomplete='one-time-code' or contains(@name,'otp') or contains(@id,'otp'))]
${OTP_MULTI_INPUTS}    xpath=//input[(contains(@aria-label,'digit') or contains(@aria-label,'code') or contains(@aria-label,'OTP')) and ( @type='tel' or @inputmode='numeric' or @maxlength='1')]
@{OTP_SUBMIT_BUTTONS}    xpath=//button[normalize-space()='Verify' or normalize-space()='Continue' or normalize-space()='Submit' or normalize-space()='Next']    xpath=//button[contains(translate(normalize-space(.),'VERIFY','verify'),'verify') or contains(translate(normalize-space(.),'CONTINUE','continue'),'continue')]

@{SUBMIT_BUTTONS}    xpath=//button[contains(@class,'cl-formButtonPrimary')]    xpath=//button[@type='submit']    xpath=//button[normalize-space()='Submit' or normalize-space()='Register' or normalize-space()='Sign up' or normalize-space()='Login' or normalize-space()='Continue' or normalize-space()='Next']
@{LOGOUT_LINKS}    xpath=//a[normalize-space()='Logout' or normalize-space()='Log out' or normalize-space()='Sign out']    xpath=//button[normalize-space()='Logout' or normalize-space()='Log out' or normalize-space()='Sign out']

@{LOCATION_INPUTS}    css=input[placeholder='Search something here']    xpath=(//input[@type='search'])[1]    xpath=//input[contains(@placeholder,'Location')]    xpath=//input[contains(@name,'location') or @id='location']
@{PICKUP_DATE_INPUTS}    xpath=(//input[@placeholder='Select date'])[1]    xpath=//input[@type='date' and (contains(@name,'pick') or contains(@id,'pick') or contains(@placeholder,'Pick'))]    xpath=(//input[@type='date'])[1]    xpath=//input[contains(@placeholder,'Pick-up') or contains(@placeholder,'Pickup')]
@{DROPOFF_DATE_INPUTS}    xpath=(//input[@placeholder='Select date'])[2]    xpath=//input[@type='date' and (contains(@name,'drop') or contains(@id,'drop') or contains(@placeholder,'Drop'))]    xpath=(//input[@type='date'])[2]    xpath=//input[contains(@placeholder,'Drop-off') or contains(@placeholder,'Return')]

@{SEARCH_BUTTONS}    xpath=//button[normalize-space()='Search' or normalize-space()='Find' or normalize-space()='Explore']    xpath=//a[normalize-space()='Search' or normalize-space()='Find' or normalize-space()='Explore']

@{CAR_CARD_LOCATORS}    css=.car-card    xpath=//div[contains(@class,'car') and (contains(@class,'card') or contains(@class,'item'))]    xpath=//article[contains(@class,'car')]

@{CAR_DETAILS_LINKS}    xpath=(//a[normalize-space()='Details' or normalize-space()='View Details' or normalize-space()='Rent Now' or normalize-space()='Book Now'])[1]    xpath=(//button[normalize-space()='Details' or normalize-space()='View Details' or normalize-space()='Rent Now' or normalize-space()='Book Now'])[1]

@{BOOK_NOW_BUTTONS}    xpath=//button[normalize-space()='Book Now' or normalize-space()='Rent Now' or normalize-space()='Proceed' or normalize-space()='Continue']    xpath=//a[normalize-space()='Book Now' or normalize-space()='Rent Now' or normalize-space()='Proceed' or normalize-space()='Continue']

@{BOOKING_NAME_INPUTS}    xpath=//input[contains(@name,'name') or contains(@placeholder,'Name')]
@{BOOKING_PHONE_INPUTS}    xpath=//input[contains(@name,'phone') or contains(@placeholder,'Phone')]
@{BOOKING_EMAIL_INPUTS}    xpath=//input[@type='email']    xpath=//input[contains(@name,'email') or contains(@placeholder,'Email')]

@{BOOKING_SUCCESS_TEXTS}    Booking Confirmed    Thank you    Reservation    Booking Successful
