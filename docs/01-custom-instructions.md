# 01 — Custom Instructions

> **Resume** : Configurer des instructions permanentes pour guider le comportement
> de Copilot dans votre workspace. La couche la plus fondamentale.
> **Prerequis** : Aucun
> **Fichiers de reference** :
> [copilot-instructions.md](../.github/copilot-instructions.md),
> [AGENTS.md](../AGENTS.md),
> [instructions/](../.github/instructions/)

---

## Concepts cles

Les Custom Instructions sont des fichiers Markdown charges automatiquement par
Copilot a chaque requete chat. Elles definissent le "comment" : conventions,
styles, regles, preferences que Copilot doit toujours respecter.

Il existe 3 types :

| Type            | Fichier                                  | Portee               | Chargement    |
| --------------- | ---------------------------------------- | -------------------- | ------------- |
| Globales        | `.github/copilot-instructions.md`        | Tout le workspace    | Always-on     |
| Conditionnelles | `.github/instructions/*.instructions.md` | Selon glob `applyTo` | Auto si match |
| Cross-agent     | `AGENTS.md` (racine)                     | Tout le workspace    | Always-on     |

## Configuration

### Instructions globales

Creer `.github/copilot-instructions.md` en racine du workspace :

```markdown
# Nom du projet — Instructions globales

## Conventions

- Langue : Francais pour la doc, Anglais pour le code
- Style : PEP 8 pour Python, ESLint pour TypeScript

## Securite

- Ne jamais exposer de secrets
- Sanitiser les entrees utilisateur
```

Ce fichier est charge **a chaque requete** sans condition.

### Instructions conditionnelles

Creer des fichiers `*.instructions.md` dans `.github/instructions/` avec
un frontmatter `applyTo` :

```yaml
---
name: "Python conventions"
description: "Regles specifiques au code Python"
applyTo: "**/*.py"
---
# Instructions Python
- Typing complet obligatoire
- Docstrings PEP 257
```

Le glob `applyTo` determine quand l'instruction est chargee :

- `**/*.py` : quand un fichier Python est dans le contexte
- `src/**` : quand un fichier du dossier `src/` est dans le contexte
- `**` : toujours applique (equivalent always-on)

### AGENTS.md

Creer `AGENTS.md` en racine. Ce fichier est reconnu par VS Code Copilot et
d'autres outils (Claude Code le traite comme equivalent a `CLAUDE.md`).

## Exemples operationnels

Ce workspace utilise les 3 types d'instructions :

- **Globales** : [copilot-instructions.md](../.github/copilot-instructions.md)
  — conventions du projet, references aux lessons-learned
- **Python** : [python.instructions.md](../.github/instructions/python.instructions.md)
  — typing, docstrings, PEP 8, pytest
- **TypeScript** : [typescript.instructions.md](../.github/instructions/typescript.instructions.md)
  — strict mode, interfaces, JSDoc
- **Markdown** : [markdown.instructions.md](../.github/instructions/markdown.instructions.md)
  — structure, TOC, liens croises
- **Securite** : [security.instructions.md](../.github/instructions/security.instructions.md)
  — `applyTo: "**"`, regles transversales
- **Cross-agent** : [AGENTS.md](../AGENTS.md) — conventions pour tous les agents

## Bonnes pratiques

1. **Court et specifique** : eviter les instructions vagues ("ecris du bon code")
2. **Un fichier par domaine** : ne pas tout mettre dans un seul fichier
3. **DRY** : referencer d'autres fichiers via liens Markdown plutot que dupliquer
4. **Tester** : verifier via Diagnostics (clic droit Chat) que les instructions
   sont chargees

## Pieges courants

| Piege                | Symptome                                 | Solution                                               |
| -------------------- | ---------------------------------------- | ------------------------------------------------------ |
| Fichier pas charge   | Instructions ignorees                    | Verifier le chemin et le setting `useInstructionFiles` |
| `applyTo` trop large | Pollution des requetes non pertinentes   | Affiner le glob pattern                                |
| Duplication          | Contradictions entre fichiers            | Utiliser des liens Markdown pour referencer            |
| Trop long            | Copilot ignore les instructions tardives | Garder < 200 lignes par fichier                        |

## Settings associes

```jsonc
{
  "github.copilot.chat.codeGeneration.useInstructionFiles": true,
  "chat.useAgentsMdFile": true,
  "chat.includeApplyingInstructions": true,
  "chat.includeReferencedInstructions": true,
  "chat.instructionsFilesLocations": [], // dossiers additionnels
}
```

## References

- [Doc officielle : Custom Instructions](https://code.visualstudio.com/docs/copilot/customization/custom-instructions)
- [COPILOT-FILES-INDEX.md — Section 1](../COPILOT-FILES-INDEX.md)
