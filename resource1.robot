
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    Chrome
${URL}        https://www.amazon.com.br

*** Keywords ***

Acessar a página da amazon
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.5s

Pesquisar por celulares
    Input Text      locator=id:twotabsearchtextbox    text=celulares
    Click Button    locator=id:nav-search-submit-button

Validar o resultado da pesquisa
    Wait Until Page Contains   text=Resultados 



