# Examen Qualité logicielle — Master GL 2026

Deux labs Robot Framework : **Lab 1** tests UI (Customer Service CRM) et **Lab 2** tests d'API (Swagger Petstore).

```
lab1_ui_customer_service/   config/ data/ resources/(pages, keywords) tests/
lab2_api_petstore/          config/ data/ schemas/ libraries/ resources/ tests/
docs/analyse_cahier_de_tests.md   tools/mock_petstore.py   requirements.txt
```

## Installation
```bash
python -m venv .venv && source .venv/bin/activate      # Windows : .venv\Scripts\activate
pip install -r requirements.txt
```
Chrome installé (Selenium Manager télécharge le driver). Sinon : `CHROMEDRIVER_PATH=/chemin/chromedriver`.

## Lab 1 — UI
```bash
cd lab1_ui_customer_service
robot -d ../results/lab1 tests                          # suite complète -> report.html + log.html
robot -d ../results/lab1_smoke --include smoke tests    # smoke : 1001, 1002, 1005, 1006
HEADLESS=true robot -d ../results/lab1 tests            # sans fenêtre (PowerShell : $env:HEADLESS="true")
```
Les locators sont centralisés dans `resources/pages/*.resource` (à ajuster en un seul endroit si besoin).
Tags : `smoke`/`functional`, `system`/`acceptance`, `priority:*`, `TCxxxx`, `feature:*`.

## Lab 2 — API
```bash
cd lab2_api_petstore
robot -d ../results/lab2 tests
```
* `BASE_URL`/en-têtes : `config/variables.py` ; corps JSON : `data/pet_template.json` ;
  contrat : `schemas/pet_schema.json` ; un mot-clé par opération : `resources/pet_api.resource`.
* Id unique par exécution + `Delete Pet If Exists` en Teardown.
* Les tests négatifs comparent au **contrat Swagger** : un écart = défaut de l'API, le test reste rouge.
  `results/lab2/contract_checks.csv` liste attendu / obtenu / verdict (alimente le tableau du rapport).
* Environnement maîtrisé (anti-flaky) : `python tools/mock_petstore.py [--strict]` puis
  `robot -v BASE_URL:http://127.0.0.1:8099/v2 tests`. C'est un simulateur local, **pas** l'API réelle :
  les rapports de rendu doivent provenir de petstore.swagger.io.
