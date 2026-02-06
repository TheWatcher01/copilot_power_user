# Development Guide — Patterns évolutifs du projet

> Ce fichier documente les patterns, conventions et décisions de design
> qui évoluent avec le projet. Il sert de référence pour maintenir la
> cohérence au fil des sessions.

---

## Table des matières

---

## Structure du workspace

Le projet suit une structure à 4 niveaux :

| Niveau | Dossier | Contenu |
|--------|---------|---------|
| Config | `.github/` | Fichiers chargés par Copilot (instructions, prompts, agents, skills) |
| Infra | `.vscode/` | Configuration VS Code (MCP, settings) |
| Mémoire | `lessons/` | Leçons apprises et journal des sessions |
| Docs | `docs/` + `examples/` | Documentation et exemples pour les humains |

Référence complète : [COPILOT-FILES-INDEX.md](../COPILOT-FILES-INDEX.md)

## Conventions de nommage

| Type | Convention | Exemple |
|------|------------|---------|
| Instructions | `<domaine>.instructions.md` | `python.instructions.md` |
| Prompts | `<action>.prompt.md` | `scaffold.prompt.md` |
| Agents | `<rôle>.agent.md` | `planner.agent.md` |
| Skills | `<nom-skill>/SKILL.md` | `lesson-extractor/SKILL.md` |
| Docs | `<NN>-<sujet>.md` | `01-custom-instructions.md` |

Le `name` dans le frontmatter SKILL.md doit matcher le nom du dossier parent.

## Workflow multi-agents

Pipeline standard :

```
Planner → Implementer → Reviewer → Critic → (IMPROVE → Implementer | PASS → Lessons)
```

- Chaque handoff utilise `send: false` (validation humaine)
- Le Critic utilise la boucle OODA (Observe, Orient, Decide, Act)
- Les leçons extraites par le Critic nécessitent une validation humaine

## Redaction de documentation

- Français pour le narratif, anglais pour le code/configs
- Structure standard : TOC, concepts, configuration, exemples, pièges, références
- Max 500 lignes par fichier de doc
- Exemples tirés du workspace lui-même (showcase fonctionnel)
- Liens croisés entre guides via chemins relatifs

## Gestion des fichiers de config

- Chaque fichier `.agent.md`, `.prompt.md`, `.instructions.md`, `SKILL.md` doit
  être syntaxiquement valide
- Validation via la vue Diagnostics de VS Code (clic droit Chat)
- Le frontmatter YAML doit respecter exactement les champs documentés dans
  [COPILOT-FILES-INDEX.md](../COPILOT-FILES-INDEX.md)
- Pas de champs inconnus ou inventés
