"""Bibliothèque utilitaire du Lab 2 : gabarits JSON, identifiants uniques, traçage des écarts."""
import csv
import json
import random
import time
from pathlib import Path

from robot.api import logger
from robot.api.deco import keyword, library
from robot.libraries.BuiltIn import BuiltIn

DATA_DIR = Path(__file__).resolve().parent.parent / "data"


@library(scope="GLOBAL", auto_keywords=False)
class PetData:

    @keyword("Generate Unique Pet Id")
    def generate_unique_pet_id(self) -> int:
        """Id unique par exécution (l'API est partagée) : timestamp en ms + aléa."""
        return int(f"{int(time.time() * 1000)}{random.randint(10, 99)}")

    @keyword("Build Pet Payload")
    def build_pet_payload(self, template: str, **overrides) -> dict:
        """Charge le gabarit data/<template> et applique les valeurs fournies (id, name, status...)."""
        payload = json.loads((DATA_DIR / template).read_text(encoding="utf-8"))
        for key, value in overrides.items():
            if key == "id":
                value = int(value)
            payload[key] = value
        return payload

    @keyword("Load Raw Text Data")
    def load_raw_text_data(self, filename: str) -> str:
        """Lit un fichier de data/ tel quel (ex. JSON volontairement malformé)."""
        return (DATA_DIR / filename).read_text(encoding="utf-8").strip()

    @keyword("Record Contract Check")
    def record_contract_check(self, case_id: str, operation: str, expected, actual) -> None:
        """Ajoute une ligne « attendu / obtenu » à ${OUTPUT DIR}/contract_checks.csv
        (alimente le tableau des défauts du rapport)."""
        out_dir = Path(BuiltIn().get_variable_value("${OUTPUT DIR}"))
        path = out_dir / "contract_checks.csv"
        new_file = not path.exists()
        with path.open("a", newline="", encoding="utf-8") as fh:
            writer = csv.writer(fh)
            if new_file:
                writer.writerow(["case", "operation", "expected_contract", "actual", "verdict"])
            verdict = "OK" if str(expected) == str(actual) else "DEFECT"
            writer.writerow([case_id, operation, expected, actual, verdict])
        logger.info(f"{case_id} | {operation} | attendu={expected} | obtenu={actual} | {verdict}",
                    also_console=True)
