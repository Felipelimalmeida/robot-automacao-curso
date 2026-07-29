*** Settings ***
Documentation       Pasta de testes referente a tela de login

Resource            ../resources/commom.robot
Resource            ../resources/pages/login_page.robot
Resource            ../variables/config.robot

#Tudo que for Setup é para ser executado ants do teste
Test Setup          Abrir Navegador e ir até o site

#Tudo que for Teardown é para ser executado depois do teste
Test Teardown       Fechar Navegador

*** Test Cases ***
TC01 - Validar login com sucesso
    [Documentation]     Teste para validar se o login será efetuado com sucesso
    
    Preencher campo de usuário      standard_user
    Preencher campo de senha        secret_sauce
    Clicar no botão de login
    Validar se o login foi efetuado com sucesso        

TC02 - Login com usuário inválido

    Preencher campo de usuário      standart_
    Preencher campo de senha        secret_sauce
    Clicar no botão de login
    Validar mensagem de erro        Epic sadface: Username and password do not match any user in this service

TC03 - Login com senha inválida

    Preencher campo de usuário      standard_user
    Preencher campo de senha        12345
    Clicar no botão de login
    Validar mensagem de erro        Epic sadface: Username and password do not match any user in this service

TC04 - Usuário não preenche senha
    Preencher campo de usuário      standard_user       
    Clicar no botão de login
    Validar mensagem de erro        Epic sadface: Password is required

TC05 - Usuário não preenche username
    Preencher campo de senha        secret_sauce
    Clicar no botão de login
    Validar mensagem de erro        Epic sadface: Username is required
