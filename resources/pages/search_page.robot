*** Settings ***
Library  SeleniumLibrary
Resource   ../../locators/search_locators.robot
*** Keywords ***
Seach Product
     [Documentation]  check user is able to search product
     [Arguments]  ${Product}

     Click Element    ${search_button2}
     Sleep  5s
     Input Text    ${search_input}     ${Product}
     Press Keys    ${search_input}    ENTER
