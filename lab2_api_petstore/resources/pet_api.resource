*** Settings ***
Documentation     Mots-clés réutilisables : un mot-clé par opération de l'API Petstore.
Library           RequestsLibrary
Library           Collections
Library           ../libraries/PetData.py
Variables         ../config/variables.py


*** Keywords ***
Open Petstore Session
    Create Session    ${SESSION_ALIAS}    ${BASE_URL}    headers=${HEADERS}
    ...    timeout=${REQUEST_TIMEOUT}    disable_warnings=1

Close Petstore Session
    Delete All Sessions

Create Pet
    [Documentation]    POST /pet — renvoie la réponse HTTP complète.
    [Arguments]    ${payload}
    ${response}=    POST On Session    ${SESSION_ALIAS}    /pet    json=${payload}    expected_status=any
    RETURN    ${response}

Get Pet
    [Documentation]    GET /pet/{petId}. L'id est passé tel quel (peut être non numérique).
    [Arguments]    ${pet_id}
    ${response}=    GET On Session    ${SESSION_ALIAS}    /pet/${pet_id}    expected_status=any
    RETURN    ${response}

Update Pet
    [Documentation]    PUT /pet.
    [Arguments]    ${payload}
    ${response}=    PUT On Session    ${SESSION_ALIAS}    /pet    json=${payload}    expected_status=any
    RETURN    ${response}

Delete Pet
    [Documentation]    DELETE /pet/{petId}.
    [Arguments]    ${pet_id}
    ${response}=    DELETE On Session    ${SESSION_ALIAS}    /pet/${pet_id}    expected_status=any
    RETURN    ${response}

Find Pets By Status
    [Arguments]    ${status}
    ${params}=    Create Dictionary    status=${status}
    ${response}=    GET On Session    ${SESSION_ALIAS}    /pet/findByStatus    params=${params}    expected_status=any
    RETURN    ${response}

Create Pet From Raw Body
    [Documentation]    POST /pet avec un corps brut (pour envoyer du JSON malformé).
    [Arguments]    ${raw_body}
    ${response}=    POST On Session    ${SESSION_ALIAS}    /pet    data=${raw_body}    expected_status=any
    RETURN    ${response}

Delete Pet If Exists
    [Documentation]    Nettoyage systématique (Teardown) : ne doit jamais échouer, même si
    ...                l'animal n'existe plus ou si l'API est indisponible.
    [Arguments]    ${pet_id}
    Run Keyword And Ignore Error    Delete Pet    ${pet_id}

Generate Pet Payload
    [Documentation]    Construit un corps JSON depuis le gabarit data/pet_template.json.
    [Arguments]    ${pet_id}    ${name}    ${status}=available
    ${payload}=    Build Pet Payload    ${TEMPLATE_PET}    id=${pet_id}    name=${name}    status=${status}
    RETURN    ${payload}

Response Status Should Be
    [Documentation]    Assertion sur le code HTTP.
    [Arguments]    ${response}    ${expected}
    Should Be Equal As Integers    ${response.status_code}    ${expected}
    ...    msg=Code HTTP attendu ${expected}, obtenu ${response.status_code} : ${response.text}

Pet Response Should Match
    [Documentation]    Assertion sur le contenu (id, nom, statut).
    [Arguments]    ${response}    ${pet_id}    ${name}    ${status}
    ${body}=    Set Variable    ${response.json()}
    Should Be Equal As Integers    ${body}[id]        ${pet_id}
    Should Be Equal As Strings     ${body}[name]      ${name}
    Should Be Equal As Strings     ${body}[status]    ${status}

Verify Contract Status
    [Documentation]    Compare le code obtenu au code attendu par le CONTRAT Swagger.
    ...                Un écart est un DÉFAUT de l'API : le test échoue volontairement
    ...                (il n'est pas « corrigé » pour passer) et l'écart est tracé.
    [Arguments]    ${case_id}    ${operation}    ${response}    ${expected_by_contract}
    Record Contract Check    ${case_id}    ${operation}    ${expected_by_contract}    ${response.status_code}
    Should Be Equal As Integers    ${response.status_code}    ${expected_by_contract}
    ...    msg=DÉFAUT API (${case_id}) : ${operation} — le contrat Swagger attend ${expected_by_contract}, l'API renvoie ${response.status_code}.
