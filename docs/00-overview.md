# 00 — Vue d'ensemble de l'encyclopedie Copilot Power User

> **Resume** : Carte de reference rapide des 8 couches de personnalisation de
> GitHub Copilot dans VS Code v1.109+. Point d'entree vers tous les guides.

---

## Les 8 couches de personnalisation

| #   | Couche              | Quoi                                          | Fichiers cles                                                       | Guide                                  |
| --- | ------------------- | --------------------------------------------- | ------------------------------------------------------------------- | -------------------------------------- |
| 1   | Custom Instructions | Dire a Copilot comment travailler (always-on) | `.github/copilot-instructions.md`, `*.instructions.md`, `AGENTS.md` | [Guide](01-custom-instructions.md)     |
| 2   | Prompt Files        | Creer des slash commands reutilisables        | `.github/prompts/*.prompt.md`                                       | [Guide](02-prompt-files.md)            |
| 3   | Custom Agents       | Definir des personas specialises              | `.github/agents/*.agent.md`                                         | [Guide](03-custom-agents.md)           |
| 4   | Agent Skills        | Packages de connaissances reutilisables       | `.github/skills/*/SKILL.md`                                         | [Guide](04-agent-skills.md)            |
| 5   | MCP & Tool Sets     | Connecter des outils externes                 | `.vscode/mcp.json`                                                  | [Guide](05-mcp-tools-toolsets.md)      |
| 6   | Language Models     | Strategies multi-modeles                      | Frontmatter `model:`                                                | [Guide](06-language-models.md)         |
| 7   | Agent Critique      | Boucle de feedback automatisee (OODA)         | `critic.agent.md`                                                   | [Guide](11-agent-critique-feedback.md) |
| 8   | Lessons-Learned     | Memoire persistante entre sessions            | `lessons/`                                                          | [Guide](12-lessons-learned-system.md)  |

## Arbre de decision : quel mecanisme utiliser ?

```
Je veux que Copilot...
│
├─ ...suive toujours certaines regles
│  └─ Couche 1 : Custom Instructions
│     ├─ Pour tout le projet → .github/copilot-instructions.md
│     ├─ Pour un langage/domaine → .github/instructions/*.instructions.md
│     └─ Pour tous les outils → AGENTS.md
│
├─ ...execute une tache recurrente via /slash-command
│  └─ Couche 2 : Prompt Files (.github/prompts/*.prompt.md)
│
├─ ...se comporte comme un expert specifique
│  └─ Couche 3 : Custom Agents (.github/agents/*.agent.md)
│
├─ ...ait acces a des connaissances packagées
│  └─ Couche 4 : Agent Skills (.github/skills/*/SKILL.md)
│
├─ ...utilise un outil ou service externe
│  └─ Couche 5 : MCP Servers (.vscode/mcp.json)
│
├─ ...utilise un modele specifique pour une tache
│  └─ Couche 6 : Language Models (frontmatter model:)
│
├─ ...evalue la qualite de son propre travail
│  └─ Couche 7 : Agent Critique (critic.agent.md + boucle OODA)
│
└─ ...se souvienne d'une session a l'autre
   └─ Couche 8 : Lessons-Learned (lessons/)
```

## Guides complementaires

| Guide                                                            | Sujet                              |
| ---------------------------------------------------------------- | ---------------------------------- |
| [07 — Workflows et orchestration](07-workflows-orchestration.md) | Patterns multi-agents              |
| [08 — Prompt engineering SOTA](08-prompt-engineering-sota.md)    | Techniques avancees                |
| [09 — Tips power user](09-tips-power-user.md)                    | Raccourcis et astuces              |
| [10 — Awesome Copilot catalog](10-awesome-copilot-catalog.md)    | Ressources communautaires          |
| [13 — Securite et approbations](13-security-approvals.md)        | Tools/terminal/URL approval        |
| [14 — Compatibilite cross-outils](14-cross-tool-compat.md)       | Portabilite Cursor/Claude/Windsurf |

## Quick start (5 minutes)

1. Cloner ce repo dans un workspace VS Code
2. Les fichiers `.github/copilot-instructions.md` et `AGENTS.md` sont charges
   automatiquement
3. Ouvrir le Chat Copilot → les agents apparaissent dans le dropdown
4. Taper `/scaffold`, `/review`, `/learn` pour utiliser les prompt files
5. Verifier via Diagnostics (clic droit Chat) que tout est charge

## References

- [COPILOT-FILES-INDEX.md](../COPILOT-FILES-INDEX.md) — Index technique complet
- [Documentation officielle VS Code](https://code.visualstudio.com/docs/copilot/customization/overview)
- [agentskills.io](https://agentskills.io/)
- [awesome-copilot](https://github.com/github/awesome-copilot)
