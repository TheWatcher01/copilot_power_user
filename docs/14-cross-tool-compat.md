# 14 — Compatibilite cross-outils agentic

> **Resume** : Table de compatibilite entre GitHub Copilot, Cursor, Claude Code
> et Windsurf. Guide de migration et portabilite des configurations.
> **Prerequis** : [00 — Vue d'ensemble](00-overview.md)
> **Skill de reference** : [cross-tool-porter](../.github/skills/cross-tool-porter/SKILL.md)

---

## Table de compatibilite complete

| Concept                      | Copilot (VS Code)                    | Cursor                | Claude Code                 | Windsurf            |
| ---------------------------- | ------------------------------------ | --------------------- | --------------------------- | ------------------- |
| Instructions globales        | `.github/copilot-instructions.md`    | `.cursor/rules/*.mdc` | `CLAUDE.md`                 | `.windsurfrules`    |
| Instructions cross-agent     | `AGENTS.md`                          | —                     | `CLAUDE.md`                 | —                   |
| Instructions conditionnelles | `*.instructions.md` (`applyTo`)      | `*.mdc` (`globs`)     | —                           | —                   |
| Custom agents                | `.github/agents/*.agent.md`          | —                     | —                           | —                   |
| Prompt files                 | `.github/prompts/*.prompt.md`        | —                     | `/commands/*.md`            | —                   |
| Agent Skills                 | `.github/skills/*/SKILL.md`          | —                     | `.claude/skills/*/SKILL.md` | —                   |
| MCP Servers                  | `.vscode/mcp.json`                   | `.cursor/mcp.json`    | `.mcp.json`                 | `.codeium/mcp.json` |
| Tool Sets                    | `toolsets.jsonc` (via commande)      | —                     | —                           | —                   |
| Memoire/Lecons               | `lessons/` (custom) + Copilot Memory | —                     | `~/.claude/memory.json`     | —                   |

## Ce qui est portable

### Standards ouverts (portabilite native)

1. **MCP Servers** : Le standard MCP est ouvert. La configuration serveur est
   identique, seul l'emplacement du fichier JSON change.

2. **Agent Skills** : Le standard [agentskills.io](https://agentskills.io/) est
   ouvert. Les skills fonctionnent sur Copilot et Claude Code. Copilot detecte
   aussi `.claude/skills/` pour la retro-compatibilite.

3. **Contenu Markdown** : Toutes les instructions sont du Markdown standard.
   Le contenu est portable, seul le conteneur change.

### Specifique a un outil

1. **Custom Agents** : Exclusifs a VS Code Copilot (frontmatter `handoffs`,
   `agents`, etc.)
2. **Prompt Files** : Format specifique a Copilot (frontmatter `agent`, `tools`)
3. **Tool Sets** : Exclusifs a VS Code Copilot

## Guide de migration

### Copilot → Cursor

| Etape                    | Source                                  | Destination                                    |
| ------------------------ | --------------------------------------- | ---------------------------------------------- |
| Instructions globales    | `.github/copilot-instructions.md`       | `.cursor/rules/global.mdc`                     |
| Instructions par fichier | `*.instructions.md` (`applyTo: "*.py"`) | `.cursor/rules/python.mdc` (`globs: ["*.py"]`) |
| MCP Servers              | `.vscode/mcp.json`                      | `.cursor/mcp.json` (copier tel quel)           |

**Format `.mdc` de Cursor** :

```markdown
---
description: "Regles Python"
globs: ["**/*.py"]
---

# Instructions Python

[contenu identique au .instructions.md]
```

### Copilot → Claude Code

| Etape                 | Source                                  | Destination                  |
| --------------------- | --------------------------------------- | ---------------------------- |
| Instructions globales | `copilot-instructions.md` + `AGENTS.md` | `CLAUDE.md` (fusionner)      |
| Skills                | `.github/skills/`                       | `.claude/skills/` (copier)   |
| MCP Servers           | `.vscode/mcp.json`                      | `.mcp.json` (adapter format) |

### Copilot → Windsurf

| Etape                 | Source                    | Destination                     |
| --------------------- | ------------------------- | ------------------------------- |
| Instructions globales | `copilot-instructions.md` | `.windsurfrules` (texte simple) |
| MCP Servers           | `.vscode/mcp.json`        | `.codeium/mcp.json` (adapter)   |

## Support multi-outils simultane

Il est possible de maintenir des configs pour plusieurs outils dans le meme
repo. Les fichiers ne se genent pas :

```
my-project/
├── .github/
│   ├── copilot-instructions.md    # Copilot
│   ├── agents/                    # Copilot
│   ├── prompts/                   # Copilot
│   └── skills/                    # Copilot + Claude Code
├── .cursor/
│   ├── rules/                     # Cursor
│   └── mcp.json                   # Cursor
├── .vscode/
│   └── mcp.json                   # Copilot
├── AGENTS.md                      # Copilot + cross-tool
├── CLAUDE.md                      # Claude Code
├── .windsurfrules                 # Windsurf
└── .mcp.json                      # Claude Code
```

Chaque outil ignore les fichiers des autres.

## Exemple de migration

Voir [examples/cross-tool-migration/](../examples/cross-tool-migration/) pour
un exemple complet de migration d'une config Copilot vers Cursor et Claude Code.

## References

- [COPILOT-FILES-INDEX.md — Section 7](../COPILOT-FILES-INDEX.md)
- [cross-tool-porter SKILL.md](../.github/skills/cross-tool-porter/SKILL.md)
- [agentskills.io](https://agentskills.io/)
- [MCP Specification](https://spec.modelcontextprotocol.io/)
