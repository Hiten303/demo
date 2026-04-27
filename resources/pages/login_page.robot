*** Settings ***
Library  SeleniumLibrary
Resource  ../../locators/login_page_locator.robot
*** Keywords ***
Login To Application
    [Documentation]  this logs in the user
    [Arguments]    ${email}  ${password}


    Input Text    ${e}    ${email}
    Input Text    ${p}    ${password}
    Click Element    ${sign_in_button}