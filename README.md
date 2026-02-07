# 🎓 Copilot Power User — L'Universite de l'Agentic Coding

> **Documentation de reference** et **showcase fonctionnel** pour la
> personnalisation avancee de GitHub Copilot dans VS Code.

[![VS Code](https://img.shields.io/badge/VS_Code-v1.109%2B-007ACC?logo=visual-studio-code)](https://code.visualstudio.com/)
[![Copilot](https://img.shields.io/badge/GitHub_Copilot-Agentic-000?logo=github)](https://github.com/features/copilot)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 🚀 Quick Start (5 minutes)

```bash
# 1. Cloner le repo
git clone https://github.com/your-user/copilot_power_user.git
cd copilot_power_user

# 2. Ouvrir dans VS Code
code .
```

3. Les instructions et agents sont charges **automatiquement**
4. Ouvrir le Chat Copilot → les agents apparaissent dans le dropdown
5. Taper `/scaffold`, `/review`, `/learn` pour utiliser les prompt files
6. Verifier via **Diagnostics** (clic droit Chat) que tout est charge

---

## 📚 Les 8 couches de personnalisation

| #   | Couche                  | Description                                           | Guide                                       |
| --- | ----------------------- | ----------------------------------------------------- | ------------------------------------------- |
| 1   | **Custom Instructions** | Regles always-on pour tout le workspace               | [Guide](docs/01-custom-instructions.md)     |
| 2   | **Prompt Files**        | Slash commands reutilisables (`/scaffold`, `/review`) | [Guide](docs/02-prompt-files.md)            |
| 3   | **Custom Agents**       | Personas specialises avec handoffs                    | [Guide](docs/03-custom-agents.md)           |
| 4   | **Agent Skills**        | Packages de connaissances (standard agentskills.io)   | [Guide](docs/04-agent-skills.md)            |
| 5   | **MCP & Tool Sets**     | Outils externes via Model Context Protocol            | [Guide](docs/05-mcp-tools-toolsets.md)      |
| 6   | **Language Models**     | Strategies multi-modeles et fallback                  | [Guide](docs/06-language-models.md)         |
| 7   | **Agent Critique**      | Boucle de feedback OODA automatisee                   | [Guide](docs/11-agent-critique-feedback.md) |
| 8   | **Lessons-Learned**     | Memoire persistante entre sessions                    | [Guide](docs/12-lessons-learned-system.md)  |

📖 **Vue d'ensemble** : [docs/00-overview.md](docs/00-overview.md)

---

## 🏗️ Arborescence du projet

```
copilot_power_user/
├── .github/
│   ├── copilot-instructions.md          # Instructions globales (always-on)
│   ├── instructions/
│   │   ├── python.instructions.md       # Conventions Python
│   │   ├── typescript.instructions.md   # Conventions TypeScript
│   │   ├── markdown.instructions.md     # Conventions Markdown
│   │   └── security.instructions.md     # Regles securite (all files)
│   ├── prompts/
│   │   ├── scaffold.prompt.md           # /scaffold — generer un composant
│   │   ├── review.prompt.md             # /review — revue de code
│   │   ├── fix-tests.prompt.md          # /fix-tests — corriger les tests
│   │   ├── prepare-pr.prompt.md         # /prepare-pr — description de PR
│   │   ├── learn.prompt.md              # /learn — extraire les lecons
│   │   └── security-audit.prompt.md     # /security-audit — audit securite
│   ├── agents/
│   │   ├── planner.agent.md             # @Planner — planification
│   │   ├── implementer.agent.md         # @Implementer — code
│   │   ├── reviewer.agent.md            # @Reviewer — revue
│   │   ├── critic.agent.md              # @Critic — evaluation OODA
│   │   ├── encyclopedist.agent.md       # @Encyclopedist — maintenance docs
│   │   └── teacher.agent.md             # @Teacher — pedagogie
│   └── skills/
│       ├── encyclopedia-builder/        # Templates pour les guides
│       ├── lesson-extractor/            # Extraction de lecons
│       └── cross-tool-porter/           # Migration Copilot/Cursor/Claude
├── lessons/
│   ├── lessons-learned.md               # Lecons chronologiques
│   ├── development-guide.md             # Patterns du projet
│   ├── error-playbook.md                # Erreurs + resolutions
│   └── session-log.md                   # Journal des sessions
├── docs/                                # 15 guides detailles
├── examples/
│   ├── pipeline-planner-impl-review/    # Workflow orchestre complet
│   ├── tdd-red-green-refactor/          # TDD avec 3 agents
│   ├── cross-tool-migration/            # Migration entre outils
│   └── vscode-config/                   # Settings & MCP recommandes
│       ├── settings.json
│       └── mcp.json
├── .gitignore                           # Exclut .vscode/, .env, etc.
├── AGENTS.md                            # Instructions cross-agent
├── COPILOT-FILES-INDEX.md               # Index technique de reference
└── README.md                            # Ce fichier
```

---

## 🔄 Workflow multi-agents

Le pipeline principal orchestre 4 agents avec des handoffs :

```
Planner → Implementer → Reviewer → Critic
   ↑                                   │
   └──── IMPROVE ──────────────────────┘
                                        │
                                   PASS → Lessons
```

Chaque transition est validee par l'humain (`send: false`).
Voir [docs/07-workflows-orchestration.md](docs/07-workflows-orchestration.md).

---

## 🧠 Memoire persistante

Le systeme lessons-learned permet a Copilot d'apprendre entre les sessions :

1. L'agent critique evalue le travail (boucle OODA)
2. Si PASS → extrait des lecons au format standardise
3. L'humain valide les lecons proposees
4. Les lecons sont persistees dans `lessons/`
5. A la session suivante, Copilot les lit automatiquement

Voir [docs/12-lessons-learned-system.md](docs/12-lessons-learned-system.md).

---

## 🔀 Compatibilite cross-outils

| Concept      | Copilot                           | Cursor                | Claude Code                 | Windsurf            |
| ------------ | --------------------------------- | --------------------- | --------------------------- | ------------------- |
| Instructions | `.github/copilot-instructions.md` | `.cursor/rules/*.mdc` | `CLAUDE.md`                 | `.windsurfrules`    |
| Skills       | `.github/skills/*/SKILL.md`       | —                     | `.claude/skills/*/SKILL.md` | —                   |
| MCP          | `.vscode/mcp.json`                | `.cursor/mcp.json`    | `.mcp.json`                 | `.codeium/mcp.json` |

Voir [docs/14-cross-tool-compat.md](docs/14-cross-tool-compat.md).

---

## 📖 Guides complementaires

| Guide                                                              | Sujet                            |
| ------------------------------------------------------------------ | -------------------------------- |
| [08 — Prompt Engineering SOTA](docs/08-prompt-engineering-sota.md) | CoT, structured output, GOLDE    |
| [09 — Tips Power User](docs/09-tips-power-user.md)                 | Raccourcis, diagnostics, astuces |
| [10 — Awesome Copilot](docs/10-awesome-copilot-catalog.md)         | Ressources communautaires        |
| [13 — Securite](docs/13-security-approvals.md)                     | Approbations tools/terminal/URL  |

---

## 📚 References

- [VS Code Copilot Customization](https://code.visualstudio.com/docs/copilot/customization/overview)
- [agentskills.io](https://agentskills.io/)
- [Model Context Protocol](https://modelcontextprotocol.io/)
- [awesome-copilot](https://github.com/github/awesome-copilot)

---

## 📝 Licence

MIT
