"""Variables de configuration du Lab 1 (surchargeables par variables d'environnement
ou en ligne de commande : robot -v BROWSER:firefox ...)."""
import os

BASE_URL = os.getenv("CRM_BASE_URL", "https://automationplayground.com/crm")
HOME_URL = f"{BASE_URL}/index.html"

# Application de démonstration publique : identifiants fournis par l'énoncé.
VALID_EMAIL = os.getenv("CRM_EMAIL", "admin@robotframeworktutorial.com")
VALID_PASSWORD = os.getenv("CRM_PASSWORD", "pwd")

BROWSER = os.getenv("BROWSER", "chrome")
HEADLESS = os.getenv("HEADLESS", "false").lower() == "true"
CHROMEDRIVER_PATH = os.getenv("CHROMEDRIVER_PATH", "")  # vide = Selenium Manager

SELENIUM_TIMEOUT = "10 seconds"
SELENIUM_SPEED = "0 seconds"
