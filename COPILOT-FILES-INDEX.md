# Index des fichiers et dossiers intégrés par GitHub Copilot Chat (VS Code v1.109+)

> **Source** : Documentation officielle VS Code (février 2026) + awesome-copilot  
> **Dernière mise à jour** : 2026-02-06  
> **Compatibilité cross-outils** : voir [section 7](#7--compatibilité-cross-outils-agentic)

---

## Table des matières

1. [Custom Instructions](#1--custom-instructions)
2. [Prompt Files](#2--prompt-files)
3. [Custom Agents](#3--custom-agents)
4. [Agent Skills](#4--agent-skills)
5. [MCP Servers](#5--mcp-servers)
6. [Tool Sets](#6--tool-sets)
7. [Compatibilité cross-outils agentic](#7--compatibilité-cross-outils-agentic)
8. [Settings clés](#8--settings-clés)
9. [Subagents](#9--subagents)
10. [Diagnostics & Troubleshooting](#10--diagnostics--troubleshooting)

---

## 1 — Custom Instructions

### Fichiers détectés automatiquement par Copilot

| Fichier / Dossier                 | Emplacement                | Scope                         | Détection                                    |
| --------------------------------- | -------------------------- | ----------------------------- | -------------------------------------------- |
| `.github/copilot-instructions.md` | Racine workspace           | Toutes les requêtes chat      | Auto (always-on)                             |
| `*.instructions.md`               | `.github/instructions/`    | Conditionnel (`applyTo` glob) | Auto si `applyTo` match                      |
| `*.instructions.md`               | Profil utilisateur VS Code | Cross-workspaces              | Auto si `applyTo` match                      |
| `AGENTS.md`                       | Racine workspace           | Toutes les requêtes chat      | Auto                                         |
| `AGENTS.md` (nested)              | Sous-dossiers workspace    | Sous-dossier spécifique       | Expérimental (`chat.useNestedAgentsMdFiles`) |

### Frontmatter `.instructions.md`

```yaml
---
name: "Nom affiché" # Optionnel (sinon = nom du fichier)
description: "Description courte" # Optionnel
applyTo: "**/*.py" # Glob : auto-apply aux fichiers matchés
---
```

### Body

- Markdown libre avec instructions
- `#tool:<tool-name>` pour référencer des outils
- Liens Markdown vers d'autres fichiers (chemins relatifs)

### Settings associés

| Setting                                                             | Rôle                                                     |
| ------------------------------------------------------------------- | -------------------------------------------------------- |
| `github.copilot.chat.codeGeneration.useInstructionFiles`            | Active `.github/copilot-instructions.md`                 |
| `chat.instructionsFilesLocations`                                   | Dossiers additionnels pour `*.instructions.md`           |
| `chat.useAgentsMdFile`                                              | Active `AGENTS.md`                                       |
| `chat.useNestedAgentsMdFiles`                                       | Active les `AGENTS.md` dans sous-dossiers (expérimental) |
| `chat.includeApplyingInstructions`                                  | Active l'auto-apply des instructions avec `applyTo`      |
| `chat.includeReferencedInstructions`                                | Active les instructions référencées via liens Markdown   |
| `github.copilot.chat.codeGeneration.instructions`                   | Instructions en settings (deprecated → use files)        |
| `github.copilot.chat.reviewSelection.instructions`                  | Instructions pour revue de code                          |
| `github.copilot.chat.commitMessageGeneration.instructions`          | Instructions pour messages de commit                     |
| `github.copilot.chat.pullRequestDescriptionGeneration.instructions` | Instructions pour descriptions PR                        |

---

## 2 — Prompt Files

### Fichiers détectés

| Fichier / Dossier | Emplacement                | Scope                     |
| ----------------- | -------------------------- | ------------------------- |
| `*.prompt.md`     | `.github/prompts/`         | Workspace uniquement      |
| `*.prompt.md`     | Profil utilisateur VS Code | Cross-workspaces          |
| `*.prompt.md`     | Dossiers additionnels      | Configurable via settings |

### Frontmatter complet

```yaml
---
name: "nom-slash-command" # Nom après / dans le chat (sinon = filename)
description: "Description courte" # Affiché dans le picker
argument-hint: "texte guide" # Placeholder dans l'input chat
agent: "agent" # ask | edit | agent | <custom-agent-name>
model: "Claude Opus 4.5" # Modèle forcé (optionnel)
tools: # Liste d'outils disponibles
  - "codebase"
  - "search"
  - "fetch"
  - "myMcpServer/*" # Tous les tools d'un MCP server
  - "reader" # Tool set par nom
---
```

### Variables disponibles dans le body

| Variable                            | Description                             |
| ----------------------------------- | --------------------------------------- |
| `${workspaceFolder}`                | Chemin du workspace                     |
| `${workspaceFolderBasename}`        | Nom du dossier workspace                |
| `${selection}` / `${selectedText}`  | Texte sélectionné dans l'éditeur        |
| `${file}`                           | Chemin du fichier actif                 |
| `${fileBasename}`                   | Nom du fichier actif                    |
| `${fileDirname}`                    | Dossier du fichier actif                |
| `${fileBasenameNoExtension}`        | Nom sans extension                      |
| `${input:variableName}`             | Input utilisateur demandé à l'exécution |
| `${input:variableName:placeholder}` | Input avec placeholder                  |

### Références dans le body

- `#tool:<tool-name>` — référencer un outil inline
- `[fichier](./chemin/relatif.md)` — inclure un fichier par lien Markdown

### Tool list priority order

1. Tools spécifiés dans le prompt file (si présent)
2. Tools du custom agent référencé par `agent:` (si présent)
3. Tools par défaut de l'agent sélectionné

### Invocation

- `/nom-du-prompt` dans le chat
- `Chat: Run Prompt` depuis la Command Palette
- Bouton ▶ dans l'éditeur quand le `.prompt.md` est ouvert

### Settings associés

| Setting                           | Rôle                                        |
| --------------------------------- | ------------------------------------------- |
| `chat.promptFilesLocations`       | Dossiers additionnels pour les prompt files |
| `chat.promptFilesRecommendations` | Prompts suggérés au démarrage de session    |

---

## 3 — Custom Agents

### Fichiers détectés

| Fichier / Dossier     | Emplacement                | Scope                      |
| --------------------- | -------------------------- | -------------------------- |
| `*.agent.md`          | `.github/agents/`          | Workspace                  |
| `*.md` (tout fichier) | `.github/agents/`          | Workspace (détection auto) |
| `*.agent.md`          | Profil utilisateur VS Code | Cross-workspaces           |
| `*.agent.md`          | Dossiers additionnels      | Configurable via settings  |

> **Note** : Les anciens `*.chatmode.md` doivent être renommés en `*.agent.md`.

### Frontmatter complet

```yaml
---
name: "NomAgent"                       # Nom affiché dans le dropdown
description: "Description"             # Placeholder dans le chat input
argument-hint: "Guide utilisateur"     # Hint dans le champ de saisie
tools:                                 # Outils disponibles
  - "codebase"
  - "search"
  - "agent"                            # Nécessaire pour invoquer des subagents
  - "myServer/*"                       # Tous les tools d'un MCP server
agents:                                # Subagents autorisés (expérimental)
  - "Red"                              # Noms spécifiques
  - "Green"
  # ou '*' pour tous, ou [] pour aucun
model: "Claude Opus 4.6"              # Modèle unique
# ou liste de fallback :
model:
  - "Claude Opus 4.6"
  - "Claude Sonnet 4.5"
user-invokable: true                   # Visible dans le dropdown (default: true)
disable-model-invocation: false        # Peut être invoqué comme subagent (default: false)
target: "vscode"                       # vscode | github-copilot
handoffs:                              # Transitions vers d'autres agents
  - label: "Start Implementation"
    agent: "implementation"
    prompt: "Implémente le plan ci-dessus."
    send: false                        # false = pré-remplit, true = auto-submit
    model: "Claude Haiku 4.5"          # Modèle pour le handoff (optionnel)
mcp-servers: []                        # MCP servers spécifiques (target: github-copilot)
---
```

### Body

- Instructions Markdown
- `#tool:<tool-name>` pour référencer des outils
- Liens Markdown vers d'autres fichiers (instructions, etc.)

### Settings associés

| Setting                                                | Rôle                                |
| ------------------------------------------------------ | ----------------------------------- |
| `chat.agentFilesLocations`                             | Dossiers additionnels pour agents   |
| `github.copilot.chat.organizationCustomAgents.enabled` | Agents définis au niveau org GitHub |

---

## 4 — Agent Skills

### Structure

```
.github/skills/<skill-name>/
├── SKILL.md                           # Requis : frontmatter + instructions
├── scripts/                           # Optionnel : scripts embarqués
├── templates/                         # Optionnel : templates
└── examples/                          # Optionnel : exemples
```

### Emplacements détectés

| Emplacement            | Scope                  | Note                            |
| ---------------------- | ---------------------- | ------------------------------- |
| `.github/skills/`      | Workspace (recommandé) | Emplacement officiel            |
| `.claude/skills/`      | Workspace (legacy)     | Rétro-compatibilité Claude      |
| `~/.copilot/skills/`   | User (recommandé)      | Cross-workspaces                |
| `~/.claude/skills/`    | User (legacy)          | Rétro-compatibilité Claude      |
| `~/.agents/skills/`    | User (legacy)          | Rétro-compatibilité             |
| Dossiers personnalisés | Configurable           | Via `chat.agentSkillsLocations` |

### Frontmatter SKILL.md (requis)

```yaml
---
name: "skill-name" # Identifiant unique, lowercase, hyphens
description: > # Description (max 1024 chars)
  Description de ce que fait la skill et quand l'utiliser.
  Soyez spécifique sur les capacités et cas d'usage.
---
```

### Chargement progressif (3 niveaux)

1. **Discovery** : Copilot lit `name` + `description` de toutes les skills (léger)
2. **Instructions** : Si le prompt matche, le body du `SKILL.md` est chargé
3. **Resources** : Les fichiers du dossier ne sont chargés que si utilisés

### Standard ouvert

- Spécification : [agentskills.io](https://agentskills.io/)
- Compatible : VS Code, Copilot CLI, Copilot Coding Agent
- Communauté : [github/awesome-copilot/skills](https://github.com/github/awesome-copilot/tree/main/skills)
- Référence : [anthropics/skills](https://github.com/anthropics/skills)

### Settings associés

| Setting                     | Rôle                              |
| --------------------------- | --------------------------------- |
| `chat.useAgentSkills`       | Active les agent skills           |
| `chat.agentSkillsLocations` | Dossiers additionnels pour skills |

---

## 5 — MCP Servers

### Fichiers de configuration

| Fichier                     | Emplacement             | Scope             |
| --------------------------- | ----------------------- | ----------------- |
| `.vscode/mcp.json`          | Workspace               | Projet uniquement |
| `settings.json` (user)      | Profil VS Code          | Cross-workspaces  |
| `settings.json` (workspace) | `.vscode/settings.json` | Projet uniquement |

### Structure `mcp.json`

```jsonc
{
  "servers": {
    "myServer": {
      // Type stdio (local)
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@mcp/my-server"],
      "env": {
        "API_KEY": "${input:api-key}",
      },
      "envFile": "${workspaceFolder}/.env",
    },
    "remoteServer": {
      // Type HTTP / SSE (distant)
      "type": "http", // ou "sse"
      "url": "https://api.example.com/mcp",
      "headers": {
        "Authorization": "Bearer ${input:api-token}",
      },
    },
  },
  "inputs": [
    {
      "type": "promptString",
      "id": "api-key",
      "description": "Clé API pour le serveur",
      "password": true,
    },
  ],
}
```

### Conventions de nommage serveurs

- camelCase : `"uiTesting"`, `"githubIntegration"`
- Pas d'espaces ni caractères spéciaux
- Nom unique et descriptif

### Fonctionnalités MCP supportées

- **Tools** : outils invoqués par l'agent
- **Resources** : fichiers/données accessibles (`Add Context > MCP Resources`)
- **Prompts** : prompts préconfigurés (invoqués via `/mcp.servername.promptname`)
- **MCP Apps** : UI interactives rendues dans le chat (expérimental)
- **Sampling** : le serveur peut demander au modèle de compléter

### Settings associés

| Setting                    | Rôle                                            |
| -------------------------- | ----------------------------------------------- |
| `chat.mcp.autostart`       | Auto-redémarrage des MCP servers (expérimental) |
| `chat.mcp.gallery.enabled` | Active le marketplace MCP dans Extensions       |

---

## 6 — Tool Sets

### Création

- **Commande** : `Chat: Configure Tool Sets` → `Create new tool sets file`
- **Fichier généré** : `.jsonc` (emplacement géré par VS Code, PAS dans `prompts/`)

### Structure

```jsonc
{
  "reader": {
    "tools": ["changes", "codebase", "fetch", "problems", "usages"],
    "description": "Tools for reading and gathering context",
    "icon": "book",
  },
  "writer": {
    "tools": ["editFiles", "createFile", "runInTerminal"],
    "description": "Tools for creating and modifying code",
    "icon": "edit",
  },
  "reviewer": {
    "tools": ["changes", "problems", "usages", "search", "codebase"],
    "description": "Tools for code review and analysis",
    "icon": "checklist",
  },
}
```

### Propriétés

| Champ         | Type       | Description                                                                                    |
| ------------- | ---------- | ---------------------------------------------------------------------------------------------- |
| `tools`       | `string[]` | Noms d'outils (built-in, MCP, extension)                                                       |
| `description` | `string`   | Description affichée dans le picker                                                            |
| `icon`        | `string`   | Icône ([Product Icon Reference](https://code.visualstudio.com/api/references/icons-in-labels)) |

### Utilisation

- Dans un prompt : `#reader` ou `#writer`
- Dans le champ `tools:` d'un agent/prompt file : `"reader"`, `"writer"`
- Dans le tools picker : groupes dépliables
- Tool sets pré-définis par VS Code : `#edit`, `#search`

### ⚠️ Limite importante

- **Max 128 tools par requête** → utiliser les tool sets pour filtrer
- Setting `github.copilot.chat.virtualTools.threshold` pour les grands ensembles

---

## 7 — Compatibilité cross-outils agentic

Les fichiers de personnalisation sont souvent **compatibles entre outils** moyennant un renommage :

| Concept                      | GitHub Copilot (VS Code)          | Cursor                          | Claude Code / CLI           | Windsurf            |
| ---------------------------- | --------------------------------- | ------------------------------- | --------------------------- | ------------------- |
| **Instructions globales**    | `.github/copilot-instructions.md` | `.cursor/rules/*.mdc`           | `CLAUDE.md`                 | `.windsurfrules`    |
| **Instructions cross-agent** | `AGENTS.md`                       | —                               | `CLAUDE.md`                 | —                   |
| **Custom agents**            | `*.agent.md`                      | —                               | —                           | —                   |
| **Prompt files**             | `*.prompt.md`                     | —                               | `/commands/*.md`            | —                   |
| **Skills**                   | `.github/skills/*/SKILL.md`       | —                               | `.claude/skills/*/SKILL.md` | —                   |
| **MCP Servers**              | `.vscode/mcp.json`                | `.cursor/mcp.json`              | `.mcp.json`                 | `.codeium/mcp.json` |
| **Tool sets**                | `toolsets.jsonc` (via commande)   | —                               | —                           | —                   |
| **Règles par fichier**       | `*.instructions.md` (`applyTo`)   | `.cursor/rules/*.mdc` (`globs`) | —                           | —                   |
| **Mémoire / leçons**         | Copilot Memory (cloud)            | —                               | `~/.claude/memory.json`     | —                   |

### Notes de portabilité

- **Skills** : Standard ouvert [agentskills.io](https://agentskills.io/) → fonctionne sur VS Code, Copilot CLI, Copilot Coding Agent. Copilot détecte aussi `.claude/skills/` pour la rétro-compatibilité.
- **MCP** : Standard ouvert → même config serveur, seul l'emplacement du fichier change.
- **AGENTS.md** : Reconnu par VS Code Copilot. Certains outils tiers commencent à le supporter.
- **Instructions** : Le contenu est portable (Markdown), seul le fichier/dossier change.

---

## 8 — Settings clés

### Fonctionnalités Copilot Chat

| Setting                                                  | Type   | Rôle                                      |
| -------------------------------------------------------- | ------ | ----------------------------------------- |
| `github.copilot.chat.codeGeneration.useInstructionFiles` | `bool` | Active `copilot-instructions.md`          |
| `chat.useAgentsMdFile`                                   | `bool` | Active `AGENTS.md`                        |
| `chat.useNestedAgentsMdFiles`                            | `bool` | Active les `AGENTS.md` dans sous-dossiers |
| `chat.useAgentSkills`                                    | `bool` | Active les Agent Skills                   |
| `chat.includeApplyingInstructions`                       | `bool` | Auto-apply des `.instructions.md`         |
| `chat.includeReferencedInstructions`                     | `bool` | Instructions référencées par liens MD     |

### Emplacements personnalisés

| Setting                           | Type       | Rôle                              |
| --------------------------------- | ---------- | --------------------------------- |
| `chat.instructionsFilesLocations` | `string[]` | Dossiers pour `*.instructions.md` |
| `chat.promptFilesLocations`       | `string[]` | Dossiers pour `*.prompt.md`       |
| `chat.agentFilesLocations`        | `string[]` | Dossiers pour `*.agent.md`        |
| `chat.agentSkillsLocations`       | `string[]` | Dossiers pour skills              |

### Sécurité & approbation

| Setting                                       | Type     | Rôle                                        |
| --------------------------------------------- | -------- | ------------------------------------------- |
| `chat.tools.autoApprove`                      | `bool`   | Auto-approve tous les outils (expérimental) |
| `chat.tools.eligibleForAutoApproval`          | `object` | Granulaire par outil                        |
| `chat.tools.urls.autoApprove`                 | `object` | Patterns glob pour URLs                     |
| `chat.tools.terminal.autoApprove`             | `object` | Patterns regex pour commandes terminal      |
| `chat.tools.terminal.sandbox.enabled`         | `bool`   | Sandbox terminal (Linux/macOS)              |
| `chat.tools.terminal.sandbox.linuxFileSystem` | `object` | allowWrite / denyWrite / denyRead           |
| `chat.tools.terminal.sandbox.network`         | `object` | allowedDomains                              |
| `chat.tools.global.autoApprove`               | `bool`   | ⚠️ Désactive TOUTES les approbations        |

### Synchronisation

| Setting / Commande                                      | Rôle                        |
| ------------------------------------------------------- | --------------------------- |
| `Settings Sync: Configure` → `Prompts and Instructions` | Sync prompts + instructions |
| `Settings Sync: Configure` → `MCP Servers`              | Sync config MCP servers     |

---

## 9 — Subagents

### Concept

Les subagents tournent dans un **contexte isolé** pour déléguer des tâches sans polluer le contexte principal.

### Invocation

- Tool `runSubagent` doit être activé
- Dans un prompt file : ajouter `agent` dans la liste `tools`
- Dans le chat : demander explicitement un subagent

### Propriétés de contrôle (frontmatter agent)

| Propriété                        | Effet                                            |
| -------------------------------- | ------------------------------------------------ |
| `user-invokable: false`          | Agent invisible dans le dropdown (subagent only) |
| `disable-model-invocation: true` | Ne peut PAS être invoqué comme subagent          |
| `agents: ['Red', 'Green']`       | Restreint les subagents disponibles              |
| `agents: '*'`                    | Tous les agents autorisés (default)              |
| `agents: []`                     | Aucun subagent autorisé                          |

### Avantages

- Contexte isolé → pas de pollution du chat principal
- Exécution parallèle de plusieurs subagents
- Réduction des tokens consommés
- Idéal pour recherche, exploration, analyse

---

## 10 — Diagnostics & Troubleshooting

### Vue diagnostics

- **Accès** : Clic droit dans le Chat view → `Diagnostics`
- **Affiche** : tous les agents, prompts, instructions, skills chargés + erreurs
- **Commande** : `/init` pour générer automatiquement des instructions

### Commandes utiles

| Commande                                   | Rôle                                  |
| ------------------------------------------ | ------------------------------------- |
| `Chat: Configure Instructions`             | Voir/modifier toutes les instructions |
| `Chat: Configure Prompt Files`             | Voir/modifier tous les prompts        |
| `Chat: Configure Tool Sets`                | Créer/modifier les tool sets          |
| `Chat: Reset Tool Confirmations`           | Réinitialiser les approbations        |
| `MCP: List Servers`                        | Gérer les MCP servers                 |
| `MCP: Reset Cached Tools`                  | Rafraîchir les outils MCP             |
| `MCP: Reset Trust`                         | Réinitialiser la confiance MCP        |
| `MCP: Open Workspace Folder Configuration` | Ouvrir `mcp.json`                     |

---

## Arborescence officielle complète d'un workspace optimisé

```
my-project/
├── .github/
│   ├── copilot-instructions.md        # Instructions globales always-on
│   ├── instructions/                  # Instructions conditionnelles
│   │   ├── python.instructions.md     #   applyTo: "**/*.py"
│   │   ├── typescript.instructions.md #   applyTo: "**/*.ts"
│   │   └── docs.instructions.md       #   applyTo: "docs/**"
│   ├── prompts/                       # Prompt files (slash commands)
│   │   ├── scaffold.prompt.md         #   /scaffold
│   │   ├── review.prompt.md           #   /review
│   │   └── fix-tests.prompt.md        #   /fix-tests
│   ├── agents/                        # Custom agents
│   │   ├── planner.agent.md           #   Agent Planificateur
│   │   ├── implementer.agent.md       #   Agent Implémenteur
│   │   ├── reviewer.agent.md          #   Agent Reviewer
│   │   └── critic.agent.md            #   Agent Critique
│   └── skills/                        # Agent Skills
│       ├── testing/
│       │   ├── SKILL.md
│       │   └── test-template.js
│       └── documentation/
│           └── SKILL.md
├── .vscode/
│   ├── mcp.json                       # MCP servers configuration
│   ├── settings.json                  # Settings workspace
│   └── (toolsets.jsonc)               # Créé via commande, pas manuellement
├── AGENTS.md                          # Instructions cross-agent (racine)
└── lessons/                           # Mémoire persistante (custom)
    ├── lessons-learned.md
    └── error-playbook.md
```

---

## Références

- [Customize AI in VS Code — Overview](https://code.visualstudio.com/docs/copilot/customization/overview)
- [Custom Instructions](https://code.visualstudio.com/docs/copilot/customization/custom-instructions)
- [Prompt Files](https://code.visualstudio.com/docs/copilot/customization/prompt-files)
- [Custom Agents](https://code.visualstudio.com/docs/copilot/customization/custom-agents)
- [Agent Skills](https://code.visualstudio.com/docs/copilot/customization/agent-skills)
- [MCP Servers](https://code.visualstudio.com/docs/copilot/customization/mcp-servers)
- [Tools in Chat](https://code.visualstudio.com/docs/copilot/chat/chat-tools)
- [Subagents](https://code.visualstudio.com/docs/copilot/agents/subagents)
- [agentskills.io](https://agentskills.io/)
- [github/awesome-copilot](https://github.com/github/awesome-copilot)
- [anthropics/skills](https://github.com/anthropics/skills)
