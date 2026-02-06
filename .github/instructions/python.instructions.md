---
name: "Python conventions"
description: "Conventions Python : typing complet, PEP 8, PEP 257, sécurité"
applyTo: "**/*.py"
---

# Instructions Python

## Style

- Suivre PEP 8 pour le formatage
- Longueur de ligne maximale : 88 caractères (compatible Black)
- Imports triés avec `isort` : stdlib, third-party, local

## Typing

- **Typing complet obligatoire** sur toutes les fonctions et méthodes publiques
- Utiliser `from __future__ import annotations` pour le support des types modernes
- Préférer les types génériques natifs (`list[str]`, `dict[str, Any]`) aux
  imports `typing` quand possible (Python 3.10+)
- Annoter les retours avec `-> None` explicitement quand applicable
- Utiliser `TypeAlias` pour les types complexes réutilisés

## Docstrings

- Format PEP 257 (Google style)
- Obligatoire sur toutes les fonctions, classes et modules publics
- Structure : description courte, puis `Args:`, `Returns:`, `Raises:`

```python
def process_data(input_path: str, *, verbose: bool = False) -> dict[str, Any]:
    """Traite les données depuis le fichier source.

    Args:
        input_path: Chemin vers le fichier à traiter.
        verbose: Active les logs détaillés.

    Returns:
        Dictionnaire contenant les résultats du traitement.

    Raises:
        FileNotFoundError: Si le fichier source n'existe pas.
        ValueError: Si le format des données est invalide.
    """
```

## Sécurité

- Sanitiser toute entrée utilisateur avant traitement
- Ne jamais utiliser `eval()`, `exec()`, ou `pickle.loads()` sur des données
  non fiables
- Utiliser `pathlib.Path` pour la manipulation de chemins (eviter les
  injections de chemin)
- Préférer `subprocess.run()` avec `shell=False` à `os.system()`

## Tests

- Framework : `pytest`
- Nommage : `test_<nom_module>.py` dans un dossier `tests/`
- Couverture minimale attendue : fonctions publiques et cas limites
- Utiliser des fixtures et du paramétrage (`@pytest.mark.parametrize`)

## Dépendances

- Gestion via `pyproject.toml` (PEP 621)
- Verrouillage avec `uv.lock` ou `requirements.txt` selon le projet
- Environnement virtuel obligatoire (`.venv/`)
