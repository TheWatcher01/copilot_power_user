# Lessons Learned — Registre chronologique

> Ce fichier contient les leçons apprises au fil des sessions de travail.
> Chaque entrée est validée par un humain avant d'être ajoutée.
> Format : chronologique inverse (plus récent en haut).

---

## Comment ajouter une leçon

Utiliser le format suivant :

```markdown
## [YYYY-MM-DD] — Titre court et descriptif

- **Contexte** : Ce qui était demandé
- **Problème** : Ce qui n'a pas fonctionné (ou a bien fonctionné)
- **Solution** : L'approche corrigée/validée
- **Règle** : La règle généralisable pour le futur
```

Processus :

1. L'agent critique (ou le prompt `/learn`) propose une leçon
2. L'humain valide le contenu
3. La leçon est ajoutée en haut de ce fichier

---

## [2026-02-06] — Construction initiale de l'encyclopédie

- **Contexte** : Création from scratch de l'encyclopédie Copilot Power User
  couvrant les 8 couches de personnalisation
- **Problème** : Le workspace était vide, nécessitant la création de ~50 fichiers
  structurés et interconnectés
- **Solution** : Approche phase par phase (5 phases), chaque phase construisant
  sur la précédente. Commit atomique par phase pour la traçabilité.
- **Règle** : Pour les projets de documentation multi-fichiers, travailler par
  couche complète (config + doc) plutôt que fichier par fichier. Commiter par
  phase pour permettre le rollback granulaire.
