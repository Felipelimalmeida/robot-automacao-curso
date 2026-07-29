*** Settings ***
Documentation   Nesta pasta vamos configurar as keywords (ações/palavras chave) que serão utilizadas nos testes.

#Esta linha chamada library importa as bibliotecas que irei utilizar no meu projeto
#Neste caso de projeto estou utilizando a biblioteca browser, pois é focada em interações com navegador web
Library         Browser

#Esta linha chamada Resource me permite importar variáveis de outro arquivo 
#nesse caso, estou importado as variáveis do arquivo config.robot, que são referentes a url, navegador, timeout e hedless
Resource        ../variables/config.robot

*** Keywords ***

Abrir Navegador e ir até o site
    #esta documentation é uma descrição  do que essa keyword faz
    [Documentation]     Esta keyword abre o navegador e vai até a url do site

    #abre um navegador, utilizando as variáveis que definimos no arquivo config.robot
    New Browser     browser=${BROWSER}  headless=${HEADLESS}    
    #Abre uma nova aba no navegador e vai até o site/url que foi definido na variável
    New page        ${URL_BASE}
    #Define o tempo de espera na tela para o robot encontrar o elemento que terá interação 
    Set Browser timeout     ${TIMEOUT}   

Fechar Navegador
    [Documentation]     Essa keyword fecha o navegador do teste

    #Essa keyword fecha o navegador
    Close Browser
