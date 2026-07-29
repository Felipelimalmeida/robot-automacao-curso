***Settings ***
Documentation   Testes do fluxo de carrinho

Resource        ../resources/commom.robot
Resource        ../resources/pages/login_page.robot
Resource        ../resources/pages/cart_page.robot

Test Setup       Abrir Navegador e ir até o site
Test Teardown    Fechar Navegador

**Test Cases ***
TC01- Validar quantidade de produtos no carrinho
    [Documentation]  Valida quantidade de produtos no carrinho

    Preencher campo de usuário      standard_user
    Preencher campo de senha        secret_sauce
    Clicar no botão de login
    Validar produto e adicionar no carrinho
    Validar quantidade de itens no carrinho     1