*** Variables ***
${product}  xpath=(//div[@id='ProductGridContainer']//a[contains(@class,'product-card__title')])[1]
${add_to_cart}   xpath=//a[@data-entity-id="/cart"]
${gender}   xpath=//a[text()='Men']
${size}   xpath=//select[@id="Option-template--25387475894556__main-product-9999675588892-1"]
#${quantity}    xpath=//input[@id="Quantity-template--25420726337820__main"]