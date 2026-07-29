***Settings ***
Documentation   Page de carrinho armazena os elementos de interação da automação na área de compras
Library         Browser

***Variables ***
#No bloco de variables, vamos preencher os elementos com a estrutura de Variável + Locator

#css com # no início, significa que é um locator com ID
${ADD_BACKPACK}     css=#add-to-cart-sauce-labs-backpack

#() no ínício e no final do xpath + [POSIÇÃO] é porque quero que o xpath seja selecionado por posição
${PRICE_BACKPACK}   xpath=(//div[@class="inventory_item_price"]) [1]

#css com  no inicio, significa que é um locator de Class
${NAME_PRODUCTS}    css=.inventory_item_name

${MY_CART}          css=.shopping_cart_link

${CART_COUNTER}     css=.shopping_cart_badge


***Keywords ***
Validar produto e adicionar no carrinho
    [Documentation]     Essa keyword vai validar o nome do produto e incluir no carrinho
    Get text            ${PRICE_BACKPACK}      ==       $29.99
    Click               ${ADD_BACKPACK}     

Validar quantidade de itens no carrinho
    [Documentation]     Valida quantidade de itens no carrinho
    [Arguments]         ${qtd_prodcarrinho}
    Get text            ${CART_COUNTER}     ==      ${qtd_prodcarrinho}
