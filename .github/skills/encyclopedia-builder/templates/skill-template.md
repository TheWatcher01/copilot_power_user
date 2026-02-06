# Template de SKILL.md — Encyclopédie Copilot Power User

```yaml
---
name: "skill-name"
description: >
  Description de ce que fait la skill et quand l'utiliser (max 1024 chars).
  Inclure des mots-clés de déclenchement spécifiques. Déclenché par :
  "mot-clé 1", "mot-clé 2", "mot-clé 3".
---

# Skill Name — Description courte

Description détaillée des capacités de la skill.

## Quand utiliser cette skill

- Cas d'usage 1
- Cas d'usage 2

## Instructions

### Étape 1
<!-- Instructions détaillées -->

### Étape 2
<!-- Instructions détaillées -->

## Exemples

### Input
<!-- Exemple d'entrée -->

### Output attendu
<!-- Exemple de sortie -->

## Cas limites

- Cas limite 1 : comment le gérer
- Cas limite 2 : comment le gérer

## Fichiers de référence

- [Fichier 1](references/fichier1.md)
- [Script utile](scripts/script.py)
```

## Contraintes agentskills.io

- `name` doit matcher le nom du dossier parent (lowercase, hyphens)
- `name` max 64 caractères
- `description` max 1024 caractères
- SKILL.md max 500 lignes (< 5000 tokens pour les instructions)
- Contenu lourd dans `references/` ou `assets/`
