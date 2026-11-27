*** Settings ***
Documentation     Étape 2 — Cas accidentels. Chaque test compare le code obtenu au code attendu par
...               le contrat Swagger. Un écart = défaut de l'API à signaler (le test reste en échec).
Resource          ../resources/pet_api.resource
Suite Setup       Open Petstore Session
Suite Teardown    Close Petstore Session
Test Tags         lab2    negative    system


*** Variables ***
${UNKNOWN_ID}           999999999999999
${NON_NUMERIC_ID}       abc
${INVALID_STATUS}       not-a-status


*** Test Cases ***
NEG-01 Get Unknown Pet Id
    [Documentation]    Contrat : 404 « Pet not found ».
    [Tags]    TC-API-02    priority:high
    ${resp}=    Get Pet    ${UNKNOWN_ID}
    Verify Contract Status    NEG-01    GET /pet/{unknown id}    ${resp}    404
    Should Be Equal As Strings    ${resp.json()}[message]    Pet not found

NEG-02 Get Pet With Non Numeric Id
    [Documentation]    Contrat : 400 « Invalid ID supplied ».
    [Tags]    TC-API-03    priority:medium
    ${resp}=    Get Pet    ${NON_NUMERIC_ID}
    Verify Contract Status    NEG-02    GET /pet/abc    ${resp}    400

NEG-03 Create Pet With Malformed Json
    [Documentation]    Contrat : 405 « Invalid input » (POST /pet).
    [Tags]    TC-API-04    priority:medium
    ${raw}=    Load Raw Text Data    pet_malformed.json.txt
    ${resp}=    Create Pet From Raw Body    ${raw}
    Verify Contract Status    NEG-03    POST /pet (JSON malformé)    ${resp}    405

NEG-04 Find Pets By Invalid Status
    [Documentation]    Contrat : 400 « Invalid status value ».
    [Tags]    TC-API-05    priority:medium
    ${resp}=    Find Pets By Status    ${INVALID_STATUS}
    Verify Contract Status    NEG-04    GET /pet/findByStatus?status=${INVALID_STATUS}    ${resp}    400

NEG-05 Delete An Already Deleted Pet
    [Documentation]    Contrat : 404 « Pet not found » sur la 2e suppression.
    [Tags]    TC-API-06    priority:high
    [Teardown]    Delete Pet If Exists    ${PET_ID}
    ${PET_ID}=    Generate Unique Pet Id
    Set Test Variable    ${PET_ID}
    ${payload}=    Generate Pet Payload    ${PET_ID}    neg-delete-twice
    ${resp}=    Create Pet    ${payload}
    Response Status Should Be    ${resp}    200
    ${resp}=    Delete Pet    ${PET_ID}
    Response Status Should Be    ${resp}    200
    ${resp}=    Delete Pet    ${PET_ID}
    Verify Contract Status    NEG-05    DELETE /pet/{id} déjà supprimé    ${resp}    404

NEG-06 Update A Non Existing Pet
    [Documentation]    Contrat : 404 « Pet not found » pour PUT /pet avec un id inexistant.
    [Tags]    TC-API-07    priority:medium
    [Teardown]    Delete Pet If Exists    ${PET_ID}
    ${PET_ID}=    Generate Unique Pet Id
    Set Test Variable    ${PET_ID}
    ${payload}=    Generate Pet Payload    ${PET_ID}    neg-put-unknown
    ${resp}=    Update Pet    ${payload}
    Verify Contract Status    NEG-06    PUT /pet (id inexistant)    ${resp}    404

NEG-07 Delete Pet With Non Numeric Id
    [Documentation]    Contrat : 400 « Invalid ID supplied ».
    [Tags]    TC-API-08    priority:low
    ${resp}=    Delete Pet    ${NON_NUMERIC_ID}
    Verify Contract Status    NEG-07    DELETE /pet/abc    ${resp}    400
