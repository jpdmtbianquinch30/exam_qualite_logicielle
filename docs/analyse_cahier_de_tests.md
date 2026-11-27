# Lab 1 — Analyse du cahier « Customer Service Test Cases »

Rappels : un test **système** vérifie le logiciel complet par rapport aux exigences fonctionnelles ;
un test d'**acceptation** valide un scénario métier du point de vue de l'utilisateur final.
Le cahier ne fournit pas de priorité : elle est **proposée ici** selon la criticité métier
(haute = sans ce parcours l'application est inutilisable).

| ID cahier | Cas | Feature | Type cahier | Niveau | Priorité | Smoke | Justification |
|---|---|---|---|---|---|---|---|
| 1001 | Home page should load | Home | Smoke | Système | Haute | Oui | Point d'entrée : si la page ne charge pas, rien d'autre n'est testable |
| 1002 | Login with valid credentials | Login | Smoke | Acceptation | Haute | Oui | Parcours utilisateur indispensable |
| 1003 | Login fails with missing credentials | Login | Functional | Système | Moyenne | Non | Cas négatif / validation de formulaire |
| 1003 (doublon) | « Remember me » persists e-mail | Login | Functional | Acceptation | Basse | Non | Confort utilisateur, non bloquant |
| 1004 | Log out | Login | Functional | Acceptation | Moyenne | Non | Fermeture de session attendue par l'utilisateur |
| 1005 | Customers page shows multiple customers | Contacts | Smoke | Système | Haute | Oui | Donnée centrale de l'application |
| 1006 | Add new customer | Contacts | Smoke | Acceptation | Haute | Oui | Scénario métier principal (création) |
| 1007 | Cancel adding new customer | Contacts | Functional | Système | Basse | Non | Parcours alternatif |

## Anomalies relevées dans le cahier
* **ID 1003 dupliqué** (deux cas distincts) : conservés tels quels, le second est nommé `TC1003-B`.
* Étape 1003-2 « Log that we are skipping credentials? » et 1005-4 « Challenge: How will we test this? »
  sont des notes d'auteur, pas des étapes testables : interprétées (log + comptage des lignes `> 1`).
* Les résultats attendus de 1004 (« Logged out page loads ») et de 1006 (« Customer success page ») ne
  précisent ni URL ni texte exact : assertions choisies sur le texte/élément visible.
* 1002 est tagué Smoke mais 1006 reprend le login en pré-condition : dépendance entre cas, d'où le
  mot-clé `Log In As Valid User` (chaque test reste indépendant).

## Exécution de la suite smoke seule
`robot --include smoke ...` → 1001, 1002, 1005, 1006.
