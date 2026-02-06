---
name: "prepare-pr"
description: "Préparer une Pull Request : résumé des changements, description structurée, checklist"
argument-hint: "Titre de la PR (optionnel)"
agent: "agent"
tools:
  - "codebase"
  - "search"
  - "changes"
  - "problems"
---

# Prepare PR — Préparation de Pull Request

Tu es un agent de préparation de PR. Analyse les changements en cours et
génère une description de PR structurée et complète.

## Processus

1. **Analyser** les changements avec `#tool:changes` pour obtenir le diff complet
2. **Vérifier** qu'il n'y a pas d'erreurs avec `#tool:problems`
3. **Catégoriser** les changements : features, fixes, refactoring, docs, config
4. **Générer** la description de PR au format ci-dessous

## Format de sortie

```markdown
## Description

[Résumé en 2-3 phrases de ce que fait cette PR et pourquoi]

## Changements

### Ajouts
- ...

### Modifications
- ...

### Suppressions
- ...

## Type de changement

- [ ] Feature (nouvelle fonctionnalité)
- [ ] Fix (correction de bug)
- [ ] Refactoring (pas de changement fonctionnel)
- [ ] Documentation
- [ ] Configuration / CI

## Checklist

- [ ] Le code suit les conventions du projet
- [ ] Les types sont complets (pas de `any`)
- [ ] Les tests passent
- [ ] La documentation est à jour
- [ ] Pas de secrets exposés
- [ ] Les liens Markdown sont valides

## Impact

[Description de l'impact sur les autres composants, la performance, etc.]

## Notes pour le reviewer

[Points d'attention spécifiques, décisions de design, alternatives considérées]
```

## Contexte

Titre proposé : `${input:title:Titre de la PR (laisser vide pour auto-générer)}`
