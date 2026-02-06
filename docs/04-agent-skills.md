# 04 — Agent Skills

> **Resume** : Creer des packages de connaissances reutilisables que Copilot
> charge automatiquement quand le contexte le requiert.
> **Prerequis** : [03 — Custom Agents](03-custom-agents.md)
> **Fichiers de reference** : [.github/skills/](../.github/skills/)

---

## Concepts cles

Une skill est un dossier contenant un fichier `SKILL.md` (et optionnellement
des sous-dossiers `scripts/`, `references/`, `assets/`, `templates/`). Copilot
lit le nom et la description de toutes les skills au demarrage, puis charge
les instructions completes uniquement quand le contexte de la conversation
correspond.

### Chargement progressif (3 niveaux)

| Niveau | Quand | Quoi | Tokens |
|--------|-------|------|--------|
| Discovery | Toujours | `name` + `description` du frontmatter | ~100 |
| Instructions | Si pertinent | Body complet du SKILL.md | < 5000 |
| Resources | A la demande | Fichiers du dossier (scripts, references...) | Variable |

Ce mecanisme evite de polluer le contexte avec des skills non pertinentes.

## Configuration

### Emplacement

| Emplacement | Scope | Note |
|-------------|-------|------|
| `.github/skills/` | Workspace (recommande) | Emplacement officiel |
| `.claude/skills/` | Workspace (legacy) | Retro-compatibilite Claude |
| `~/.copilot/skills/` | User (recommande) | Cross-workspaces |
| `~/.claude/skills/` | User (legacy) | Retro-compatibilite Claude |
| Personnalise | Configurable | Via `chat.agentSkillsLocations` |

### Structure d'une skill

```
skill-name/
├── SKILL.md          # Requis : frontmatter + instructions
├── scripts/          # Optionnel : code executable
├── references/       # Optionnel : documentation additionnelle
├── templates/        # Optionnel : templates reutilisables
└── assets/           # Optionnel : images, donnees, exemples
```

### Frontmatter SKILL.md

```yaml
---
name: "skill-name"
description: >
  Description de ce que fait la skill et quand l'utiliser (max 1024 chars).
  Inclure des mots-cles specifiques pour le declenchement automatique.
---
```

### Contraintes du standard agentskills.io

| Contrainte | Valeur |
|------------|--------|
| `name` | Doit matcher le nom du dossier parent |
| `name` | Max 64 chars, lowercase, hyphens, pas de `--` |
| `description` | Max 1024 chars |
| SKILL.md | Max 500 lignes |
| Instructions | < 5000 tokens recommandes |

## Exemples operationnels

Ce workspace utilise 3 skills :

| Skill | Dossier | Fonction |
|-------|---------|----------|
| [encyclopedia-builder](../.github/skills/encyclopedia-builder/SKILL.md) | `.github/skills/encyclopedia-builder/` | Templates et processus pour les guides |
| [lesson-extractor](../.github/skills/lesson-extractor/SKILL.md) | `.github/skills/lesson-extractor/` | Extraction de lecons de session |
| [cross-tool-porter](../.github/skills/cross-tool-porter/SKILL.md) | `.github/skills/cross-tool-porter/` | Portage de config entre outils |

### Exemple : `encyclopedia-builder`

```yaml
---
name: "encyclopedia-builder"
description: >
  Construire et maintenir les guides de l'encyclopedie Copilot Power User.
  Declenche par : "creer un guide", "documenter", "ajouter une section".
---

# Encyclopedia Builder

Cette skill fournit les templates et processus pour creer des guides...
```

La skill inclut un sous-dossier `templates/` avec des modeles de guide,
agent, prompt et skill.

## Bonnes pratiques

1. **Description riche en mots-cles** : la description est le principal critere
   de declenchement automatique. Inclure les verbes et noms qui declencheront
   le chargement.
2. **Instructions concises** : le body du SKILL.md doit aller a l'essentiel.
   Mettre le contenu detaille dans `references/`.
3. **Nommage strict** : le `name` YAML doit exactement matcher le nom du dossier.
4. **Tester le declenchement** : poser une question au chat et verifier dans
   Diagnostics si la skill est chargee.

## Portabilite

Le standard [agentskills.io](https://agentskills.io/) est un standard ouvert
supporte par :
- VS Code Copilot
- Copilot CLI
- Copilot Coding Agent
- Claude Code (via `.claude/skills/`)

Les skills creees ici fonctionnent sans modification sur ces outils.

## References

- [Doc officielle : Agent Skills](https://code.visualstudio.com/docs/copilot/customization/agent-skills)
- [agentskills.io — Specification](https://agentskills.io/)
- [COPILOT-FILES-INDEX.md — Section 4](../COPILOT-FILES-INDEX.md)
