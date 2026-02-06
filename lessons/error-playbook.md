# Error Playbook — Erreurs connues et resolutions

> Ce fichier documente les erreurs rencontrees et leurs resolutions validees.
> Quand une erreur connue se reproduit, consulter ce fichier avant de
> chercher une nouvelle solution.

---

## Comment ajouter une entree

```markdown
## [YYYY-MM-DD] — Titre de l'erreur

- **Erreur** : Message d'erreur exact ou symptome
- **Contexte** : Dans quel fichier/outil/situation l'erreur survient
- **Cause** : Origine du probleme
- **Resolution** : Solution validee (etapes precises)
- **Prevention** : Comment eviter cette erreur a l'avenir
```

---

## [2026-02-06] — Ancres Markdown avec caracteres accentues

- **Erreur** : `No header found: 'conventions-de-nommage'` dans la validation
  Markdown de VS Code
- **Contexte** : Fichiers Markdown avec TOC contenant des liens vers des
  sections dont les titres utilisent des caracteres accentues (e, a, etc.)
- **Cause** : Le validateur Markdown de VS Code genere des slugs differents
  selon la gestion des accents. Le slug attendu peut ne pas correspondre au
  slug genere par le validateur.
- **Resolution** : Eviter les caracteres accentues dans les titres de
  sections, ou supprimer la TOC avec ancres pour les petits documents.
  Alternativement, desactiver `markdown.validate.fileLinks.enabled`.
- **Prevention** : Utiliser des titres de section sans accents quand une TOC
  avec ancres est prevue. Priviligier l'anglais pour les titres de section.
