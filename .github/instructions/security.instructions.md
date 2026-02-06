---
name: "Security rules"
description: "Règles de sécurité transversales pour tous les fichiers du projet"
applyTo: "**"
---

# Instructions Sécurité

## Secrets et données sensibles

- **Ne jamais exposer** de secrets, tokens, clés API ou mots de passe en clair
  dans le code source ou les fichiers de configuration
- Utiliser des variables d'environnement (`$ENV_VAR`) ou des inputs sécurisés
  (`${input:variableName}` avec `password: true`) dans les configurations
- Vérifier qu'aucun fichier `.env` contenant des valeurs réelles n'est versionné
- Ajouter `.env`, `.env.local`, `*.key`, `*.pem` dans `.gitignore`

## Entrées utilisateur

- Sanitiser toute entrée utilisateur avant traitement ou affichage
- Valider les types, longueurs et formats attendus
- Utiliser des listes blanches plutôt que des listes noires pour la validation
- Échapper les sorties HTML pour prévenir les attaques XSS

## Dépendances

- Utiliser uniquement des packages de sources fiables (npm, PyPI officiels)
- Vérifier les scores de sécurité (audit npm, Safety pour Python)
- Mettre à jour régulièrement les dépendances (`npm audit`, `pip audit`)
- Verrouiller les versions exactes dans les lockfiles

## Exécution de code

- Ne jamais utiliser `eval()`, `exec()` ou équivalents sur des données
  non fiables
- Préférer `subprocess.run(shell=False)` à `os.system()` en Python
- Éviter les injections de commandes via la concaténation de chaînes
- Utiliser des requêtes paramétrées pour les accès base de données

## Fichiers et chemins

- Utiliser `pathlib.Path` (Python) ou `path.resolve()` (Node.js) pour la
  manipulation de chemins
- Valider que les chemins ne traversent pas les répertoires autorisés
  (path traversal)
- Vérifier les permissions des fichiers créés

## Configuration MCP

- Toujours configurer les approbations d'outils (`chat.tools.autoApprove`)
  avec parcimonie
- Utiliser les patterns regex dans `terminal.autoApprove` uniquement pour les
  commandes sûres (lint, test, build)
- Ne jamais activer `chat.tools.global.autoApprove` en production
- Utiliser le sandbox terminal quand disponible (Linux/macOS)

## Revue de sécurité

- Chaque PR modifiant des chemins d'accès, des permissions ou des dépendances
  doit inclure une revue de sécurité
- Utiliser le prompt `/security-audit` pour auditer le code avant commit
