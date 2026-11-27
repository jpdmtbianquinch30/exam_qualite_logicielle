*** Settings ***
Documentation     Étape 1 — Scénario CRUD nominal (cycle de vie complet d'un animal).
Resource          ../resources/pet_api.resource
Suite Setup       Open Petstore Session
Suite Teardown    Close Petstore Session
Test Tags         lab2    crud    system


*** Variables ***
${PET_NAME}            Rex-exam
${PET_NAME_UPDATED}    Rex-exam-updated


*** Test Cases ***
CRUD Lifecycle Of A Pet
    [Documentation]    Créer → Lire → Mettre à jour → Supprimer → Vérifier la suppression.
    ...                Id unique par exécution ; nettoyage systématique en Teardown.
    [Tags]    TC-API-01    smoke    priority:high
    [Teardown]    Delete Pet If Exists    ${PET_ID}
    ${PET_ID}=    Generate Unique Pet Id
    Set Test Variable    ${PET_ID}

    # 1. Créer
    ${payload}=    Generate Pet Payload    ${PET_ID}    ${PET_NAME}    available
    ${resp}=    Create Pet    ${payload}
    Response Status Should Be    ${resp}    200
    Pet Response Should Match    ${resp}    ${PET_ID}    ${PET_NAME}    available

    # 2. Lire
    ${resp}=    Get Pet    ${PET_ID}
    Response Status Should Be    ${resp}    200
    Pet Response Should Match    ${resp}    ${PET_ID}    ${PET_NAME}    available
    Should Be Equal    ${resp.json()}[category][name]    ${payload}[category][name]

    # 3. Mettre à jour (nom + statut sold) puis relire pour confirmer
    ${updated}=    Generate Pet Payload    ${PET_ID}    ${PET_NAME_UPDATED}    sold
    ${resp}=    Update Pet    ${updated}
    Response Status Should Be    ${resp}    200
    ${resp}=    Get Pet    ${PET_ID}
    Response Status Should Be    ${resp}    200
    Pet Response Should Match    ${resp}    ${PET_ID}    ${PET_NAME_UPDATED}    sold

    # 4. Supprimer
    ${resp}=    Delete Pet    ${PET_ID}
    Response Status Should Be    ${resp}    200

    # 5. Vérifier
    ${resp}=    Get Pet    ${PET_ID}
    Response Status Should Be    ${resp}    404
    Should Be Equal As Strings    ${resp.json()}[message]    Pet not found
