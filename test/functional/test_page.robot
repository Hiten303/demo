*** Settings ***
Resource  ../../resources/common_resources.robot
Resource  ../../resources/pages/home_page.robot
Resource    ../../resources/pages/login_page.robot
Resource    ../../resources/pages/logout_page.robot
Resource    ../../resources/pages/search_page.robot
Resource    ../../resources/pages/add_to_cart_page.robot

Suite Setup  Load Environment
Test Setup  Open Application
Test Teardown  Close Application
*** Test Cases ***
TC01 Login User
     [Documentation]  check if user is able to login
     [Tags]  functional
     Click To Application
     Login To Application   ${USER_EMAIL}  ${USER_PWD}
TC02 Logout
     [Documentation]  check user is able to logout
     [Tags]  functional
     Click To Application
     Login To Application    ${USER_EMAIL}    ${USER_PWD}
     Logout Application

TC03 Search Product
     [Documentation]  search product
     [Tags]  functional
     Seach Product   Barfi Burgundy
TC04 add cart
     [Documentation]  add to cart functionality
     [Tags]  functional
     Seach Product   Barfi Burgundy
     Add To Cart

TC05 Verify product from cart
     [Documentation]  verify product
     [Tags]  Integration
     Click To Application
     Login To Application    ${USER_EMAIL}    ${USER_PWD}
     Seach Product   Barfi Burgundy
     Add To Cart
#     Click Button    xpath=//button[@data-open="#cartBox"]
     Page Should Contain  Barfi Burgundy

TC06 Complete user journy
     Click To Application
     Login To Application    ${USER_EMAIL}    ${USER_PWD}
     Seach Product   Barfi Burgundy
     Add To Cart
#     Click Button    xpath=//button[@data-open="#cartBox"]
     Page Should Contain  Barfi Burgundy
     Wait Until Element Is Enabled    xpath=//button[@data-entity-id="Close"]/span
     Click Button    xpath=//button[@data-entity-id="Close"]/span
     Click To Application
     Logout Application
TC07 invalid login
      [Tags]  Negative
      Click To Application
      Login To Application    oweih@gmail.com    dsfsdf
      Page Should Contain   Incorrect email or password.

TC08 search invalid product
      [Tags]  Negative
      Seach Product   cricket pitch
      Page Should Contain    No results found for “cricket pitch”


