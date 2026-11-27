"""Variables du Lab 2 : URL de base et en-têtes (jamais écrits en dur dans les tests)."""
import os

BASE_URL = os.getenv("PETSTORE_BASE_URL", "https://petstore.swagger.io/v2")
SESSION_ALIAS = "petstore"

HEADERS = {
    "Content-Type": "application/json",
    "Accept": "application/json",
}

REQUEST_TIMEOUT = 20  # secondes ; l'instance publique est parfois lente

# Valeurs autorisées par le contrat Swagger pour Pet.status
ALLOWED_STATUSES = ["available", "pending", "sold"]

# Gabarits JSON (dossier data/)
TEMPLATE_PET = "pet_template.json"
