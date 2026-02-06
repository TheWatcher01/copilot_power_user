# Template de prompt file — Encyclopédie Copilot Power User

```yaml
---
name: "command-name"
description: "Ce que fait ce slash command"
argument-hint: "Texte guide dans le champ de saisie"
agent: "agent"
tools:
  - "codebase"
  - "search"
  # Ajouter les outils nécessaires
---

# Command Name — Description

Description détaillée de ce que fait le prompt et dans quel contexte l'utiliser.

## Processus

1. Étape 1
2. Étape 2

## Format de sortie

<!-- Définir le format attendu -->

## Contraintes

- Contrainte 1
- Contrainte 2

## Input

`${input:variableName:Placeholder texte}`
```
