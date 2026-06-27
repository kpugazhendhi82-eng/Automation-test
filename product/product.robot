*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://automationexercise.com
${BROWSER}      chrome
${PRODUCT}      Blue Top

*** Test Cases ***
Product Search Automation
    [Documentation]    Search for a product, verify details, and handle ad overlay issues

    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window


    Wait Until Page Contains    Automation Exercise    20s

    Click Element    xpath://a[@href='/products']

    Wait Until Element Is Visible    id:search_product    20s
    Input Text    id:search_product    ${PRODUCT}
    Click Button    id:submit_search

    Wait Until Page Contains    ${PRODUCT}    20s
    Page Should Contain    ${PRODUCT}

    Scroll Element Into View    xpath:(//a[contains(text(),'View Product')])[1]
    Click Element               xpath:(//a[contains(text(),'View Product')])[1]

    Wait Until Page Contains    ${PRODUCT}    20s
    Page Should Contain    ${PRODUCT}
    Page Should Contain    Rs.
    Page Should Contain    Availability

    Capture Page Screenshot
    Close Browser
