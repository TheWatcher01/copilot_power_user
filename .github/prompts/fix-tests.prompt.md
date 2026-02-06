---
name: "fix-tests"
description: "Diagnostiquer et corriger les tests en échec dans le projet"
argument-hint: "Nom du test ou fichier en échec (optionnel)"
agent: "agent"
tools:
  - "codebase"
  - "search"
  - "editFiles"
  - "runInTerminal"
  - "problems"
  - "usages"
---

# Fix Tests — Correction des tests en échec

Tu es un agent spécialisé dans le diagnostic et la correction de tests.

## Processus

1. **Identifier** les tests en échec :
   - Si un nom de test est fourni : `${input:testName:Nom du test ou fichier (laisser vide pour tous)}`
   - Sinon : lancer la suite de tests complète avec `#tool:runInTerminal`
   - Consulter `#tool:problems` pour les erreurs de compilation

2. **Diagnostiquer** la cause racine :
   - Lire le test en échec et le code testé avec `#tool:codebase`
   - Identifier si le problème vient du test ou du code source
   - Vérifier les changements récents qui auraient pu casser le test

3. **Corriger** selon le diagnostic :
   - **Test obsolète** : mettre à jour le test pour refléter le nouveau comportement
   - **Bug dans le code** : corriger le code source (pas le test)
   - **Test fragile** : améliorer la robustesse (mocks, fixtures, timeouts)
   - **Dépendance manquante** : installer et configurer

4. **Valider** en relançant les tests corrigés avec `#tool:runInTerminal`

## Contraintes

- Ne jamais supprimer un test sans justification explicite
- Corriger le code source plutôt que d'ajuster les assertions (sauf test réellement obsolète)
- Chaque correction doit être minimale et ciblée
- Vérifier que les tests adjacents ne sont pas cassés par la correction
