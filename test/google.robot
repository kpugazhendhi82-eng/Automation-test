*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.google.com
${BROWSER}    chrome
${SEARCH}     Robot Framework Tutorial

*** Test Cases ***
Google Search Automation
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Wait Until Element Is Visible    name:q    20s
    Input Text    name:q    ${SEARCH}
    Press Keys    name:q    ENTER

    Wait Until Page Contains    Robot Framework    20s

    Click Element    xpath://h3[contains(text(),'Robot Framework')]

    Wait Until Page Contains    Robot Framework    20s

    Capture Page Screenshot

    Close Browser