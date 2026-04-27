*** Settings ***
Library  SeleniumLibrary
Resource   ../../locators/add_to_cart_locator.robot
*** Keywords ***
Add To Cart
     [Documentation]  check user is able to add product to cart
     Click Element    ${product}
     Wait Until Element Is Visible    ${gender}
     Click Element    ${gender}
     sleep  5s
     Select From List By Value    ${size}  UK 8
     Scroll Element Into View         ${add_to_cart}
     Click Element    ${add_to_cart}