*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://demoqa.com/text-box
${BROWSER}      chrome

${FULLNAME}     Pugal Beckham
${EMAIL}        pugal@gmail.com
${CURRENT}      Bangalore, Karnataka
${PERMANENT}    Chennai, Tamil Nadu

*** Test Cases ***
User Registration Automation

    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Wait Until Element Is Visible    id:userName    20s

    Input Text    id:userName    ${FULLNAME}
    Input Text    id:userEmail    ${EMAIL}
    Input Text    id:currentAddress    ${CURRENT}
    Input Text    id:permanentAddress    ${PERMANENT}

    Click Button    id:submit

    Page Should Contain    ${FULLNAME}
    Page Should Contain    ${EMAIL}
    Page Should Contain    ${CURRENT}
    Page Should Contain    ${PERMANENT}

    Capture Page Screenshot

    Go To    ${URL}

    Wait Until Element Is Visible    id:userName    20s

    Clear Element Text    id:userName
    Clear Element Text    id:userEmail
    Clear Element Text    id:currentAddress
    Clear Element Text    id:permanentAddress

    Close Browser