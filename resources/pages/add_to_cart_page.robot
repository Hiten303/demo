*** Settings ***
Library  SeleniumLibrary
Resource   ../../locators/add_to_cart_locator.robot
*** Keywords ***
Add To Cart
     [Documentation]  check user is able to add product to cart
     Wait Until Element Is Enabled    ${product} 
     Click Element    ${product}
     Wait Until Element Is Visible    ${gender}
     Click Element    ${gender}
     sleep  5s
     check popup
#     Click Element    xpath= //div[@aria-label="Close popup"]
     Wait Until Element Is Enabled    ${size}
     Select From List By Value    ${size}   UK 8
     Scroll Element Into View         ${add_to_cart}
     Click Element    ${add_to_cart}
     
*** Keywords ***
check popup
    ${count}=  Get Element Count    xpath= //div[@aria-label="Close popup"]
    IF  ${count}>0
        Log To Console    popup appear
        Click Element    xpath= //div[@aria-label="Close popup"]
    ELSE
         Log To Console   popup not present
    END