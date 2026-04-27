*** Settings ***
Library  SeleniumLibrary
Resource   ../../locators/logout_locator.robot
*** Keywords ***
Logout Application
     [Documentation]  check user is able to logout
     Click Element    ${logout_button}