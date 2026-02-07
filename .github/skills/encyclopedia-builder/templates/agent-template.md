# Template d'agent — Encyclopédie Copilot Power User

```yaml
---
name: "AgentName"
description: "Description courte du rôle de l'agent"
argument-hint: "Guide affiché dans le champ de saisie"
tools:
  - "codebase"
  - "search"
  # Ajouter les outils nécessaires
agents:
  - "SubagentName"
  # ou '*' pour tous, ou [] pour aucun
model:
  - "Claude Opus 4.6"
  - "Claude Sonnet 4.5"
user-invokable: true
disable-model-invocation: false
handoffs:
  - label: "Texte du bouton"
    agent: "target-agent"
    prompt: "Instructions pour l'agent cible."
    send: false
---

# AgentName — Rôle de l'agent

Description détaillée du rôle et des responsabilités.

## Principes

- Principe 1
- Principe 2

## Processus

1. Étape 1
2. Étape 2

## Format de sortie

<!-- Définir le format attendu -->

## Références workspace

- [Instructions globales](../copilot-instructions.md)
- [Index des fichiers](../../COPILOT-FILES-INDEX.md)
```
