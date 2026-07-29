*** Settings ***
Documentation   Arquivo de configurações globais do projeto
*** Variables ***
#aqui definimos "apelidos" para valores que usamos muitas vezes no projeto, para facilitar a manutenção

${URL_BASE}     https://www.saucedemo.com/
#URL BASE é um atalho, sempre que usar url base, o robot vai entender que é a url que passamos na variavel

${BROWSER}      chromium
# chromium = navegador do google, firefox = navegador do mozilla, webkit = navegador do safari

${HEADLESS}     False
#False = abre o navegador, True = não abre o navegador, roda em background

${TIMEOUT}      10s
#Timeout é o tempo que o robot vai esperar para encontrar um elemento a tela, se não encontrar dentro do tempo