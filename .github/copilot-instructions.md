# Copilot Power User — Instructions globales

> Ce fichier est chargé automatiquement (always-on) par GitHub Copilot dans VS Code
> pour toutes les requêtes chat de ce workspace.

---

## Projet

Ce workspace est l'**encyclopédie Copilot Power User** — une université de
l'agentic coding documentant les 8 couches de personnalisation de GitHub Copilot
dans VS Code. Il sert à la fois de documentation de référence et de showcase
fonctionnel (ses propres fichiers de configuration sont des exemples vivants).

## Conventions générales

- **Langue** : Français pour la documentation narrative. Anglais pour le code,
  les configurations, les frontmatter YAML et les noms de fichiers.
- **Format Markdown** : TOC en début de document, liens croisés entre sections,
  exemples en blocs de code fencés. Pas d'emojis sauf dans `README.md`.
- **DRY** : Ne jamais dupliquer d'instructions. Référencer via liens Markdown
  relatifs : `[fichier](./chemin/relatif.md)`.
- **Anti-hallucination** : Toute leçon extraite par l'agent critique doit être
  vérifiée par un humain avant d'être promue en instruction permanente.

## Structure du workspace

Consulter [COPILOT-FILES-INDEX.md](../COPILOT-FILES-INDEX.md) pour l'index
complet des fichiers, formats et emplacements officiels VS Code.

## Mémoire persistante (lessons-learned)

Avant de commencer toute tâche, lire les fichiers de mémoire pour bénéficier
des apprentissages des sessions précédentes :

- [lessons/lessons-learned.md](../lessons/lessons-learned.md) — Registre
  chronologique des leçons apprises
- [lessons/development-guide.md](../lessons/development-guide.md) — Patterns
  évolutifs du projet
- [lessons/error-playbook.md](../lessons/error-playbook.md) — Erreurs connues
  et résolutions validées

Appliquer les règles et patterns documentés dans ces fichiers à chaque
intervention sur le code ou la documentation.

## Qualité du code

- Tout code Python : typing complet, docstrings PEP 257, PEP 8
- Tout code TypeScript : `strict: true`, interfaces explicites, JSDoc
- Tout fichier Markdown : structure hiérarchique, liens vérifiés
- Sécurité : sanitiser les entrées, ne jamais exposer de secrets, vérifier les
  dépendances

## Références utiles

- [Custom Instructions](https://code.visualstudio.com/docs/copilot/customization/custom-instructions)
- [Prompt Files](https://code.visualstudio.com/docs/copilot/customization/prompt-files)
- [Custom Agents](https://code.visualstudio.com/docs/copilot/customization/custom-agents)
- [Agent Skills](https://code.visualstudio.com/docs/copilot/customization/agent-skills)
- [agentskills.io](https://agentskills.io/)
