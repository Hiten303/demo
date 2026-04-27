*** Settings ***
Library  SeleniumLibrary
Resource  ../../locators/home_page_locator.robot
*** Keywords ***
Click To Application
    [Documentation]  this logs in the user

    Click Element    ${account}
    Sleep    3s