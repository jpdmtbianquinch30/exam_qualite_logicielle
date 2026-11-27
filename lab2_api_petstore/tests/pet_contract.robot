*** Settings ***
Documentation     Étape 3 — Validation du contrat : la réponse de GET /pet/{petId} est validée
...               contre un schéma JSON (champs obligatoires, types, valeurs de status).
Library           JSONSchemaLibrary    ${CURDIR}/../schemas
Resource          ../resources/pet_api.resource
Suite Setup       Open Petstore Session
Suite Teardown    Close Petstore Session
Test Tags         lab2    contract    system


*** Test Cases ***
GET Pet Response Should Match Json Schema
    [Documentation]    Réponse valide : schéma pet_schema.json respecté.
    [Tags]    TC-API-09    priority:high
    [Teardown]    Delete Pet If Exists    ${PET_ID}
    ${PET_ID}=    Generate Unique Pet Id
    Set Test Variable    ${PET_ID}
    ${payload}=    Generate Pet Payload    ${PET_ID}    contract-pet    pending
    ${resp}=    Create Pet    ${payload}
    Response Status Should Be    ${resp}    200
    ${resp}=    Get Pet    ${PET_ID}
    Response Status Should Be    ${resp}    200
    Validate Json    pet_schema.json    ${resp.json()}
    List Should Contain Value    ${ALLOWED_STATUSES}    ${resp.json()}[status]

Schema Should Reject A Pet With Invalid Status
    [Documentation]    Garde-fou : le schéma détecte bien un status hors énumération
    ...                (sinon une validation « toujours verte » ne prouverait rien).
    [Tags]    TC-API-10    priority:medium
    ${bad}=    Evaluate    {"id": 1, "name": "x", "photoUrls": [], "status": "flying"}
    Run Keyword And Expect Error    *Validation error*    Validate Json    pet_schema.json    ${bad}

Schema Should Reject A Pet Missing Required Fields
    [Tags]    TC-API-11    priority:medium
    ${bad}=    Evaluate    {"id": 1, "status": "sold"}
    Run Keyword And Expect Error    *Validation error*    Validate Json    pet_schema.json    ${bad}
