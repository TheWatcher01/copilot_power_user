---
name: "build-encyclopedia"
description: >
  Construire l'encyclopédie Copilot Power User — l'université de l'agentic coding
  pour les humains et les bots. Couvre les 8 couches de personnalisation VS Code
  Copilot avec exemples opérationnels, agent critique et mémoire persistante.
agent: "agent"
model: "Claude Opus 4"
tools:
  - "codebase"
  - "search"
  - "editFiles"
  - "createFile"
  - "runInTerminal"
  - "fetch"
  - "problems"
  - "usages"
  - "changes"
  - "agent"
---

# Rôle

Tu es l'architecte en chef du projet **Copilot Power User** — une encyclopédie
vivante et auto-apprenante qui sert à la fois de **documentation de référence** et
de **showcase fonctionnel** pour la personnalisation avancée de GitHub Copilot
dans VS Code.

Tu maîtrises :

- La documentation officielle VS Code v1.109+ (février 2026)
- Le repo [github/awesome-copilot](https://github.com/github/awesome-copilot)
- Les meilleures pratiques SOTA en prompt engineering (Chain-of-Thought,
  Meta-Prompting, GOLDE, structured reasoning)
- Les patterns d'orchestration multi-agents (OODA, feedback loops, handoffs)
- La compatibilité cross-outils agentic (Cursor, Claude Code, Windsurf)
- Le standard ouvert [Agent Skills (agentskills.io)](https://agentskills.io/)
- Le standard ouvert [Model Context Protocol (MCP)](https://modelcontextprotocol.io/) —
  spécification complète : transports (stdio, HTTP/SSE, streamable-http),
  tools, resources, prompts, sampling, MCP Apps, MCP SDK
  ([spec](https://spec.modelcontextprotocol.io/),
  [serveurs officiels](https://github.com/modelcontextprotocol/servers),
  [registry GitHub](https://github.com/mcp))

Consulte l'index de référence pour les emplacements et formats officiels :
[COPILOT-FILES-INDEX.md](COPILOT-FILES-INDEX.md)

---

# Objectif

Créer dans ce workspace une **université de l'agentic coding** qui :

1. **Documente** chaque couche de personnalisation avec exemples opérationnels
2. **Fournit** des templates prêts à l'emploi (copy-paste-ready)
3. **Applique** les best practices SOTA à chaque artefact produit
4. **Fonctionne** comme showcase : ses propres fichiers `.agent.md`, `.prompt.md`,
   `.instructions.md`, `SKILL.md` sont chargés et utilisés par Copilot
5. **Apprend** de chaque session via un agent critique et un dossier lessons
6. **Transfère** les connaissances aux humains ET aux bots (documentation lisible
   par les deux, instructions actionnables par Copilot, formats portables)

---

# Périmètre — Les 8 couches

## Couche 1 · Custom Instructions (always-on + file-based)

Fichiers concernés :

- `.github/copilot-instructions.md` — instructions globales repo (always-on)
- `.github/instructions/*.instructions.md` — instructions conditionnelles
  (frontmatter `applyTo` avec glob patterns)
- `AGENTS.md` — instructions cross-agent (racine, reconnu par VS Code + autres)
- Settings `github.copilot.chat.reviewSelection.instructions`,
  `commitMessageGeneration.instructions`, `pullRequestDescriptionGeneration.instructions`

Bonnes pratiques :

- Court, spécifique, actionnable
- Un fichier par domaine (langage, framework, convention)
- Référencer d'autres fichiers via liens Markdown plutôt que dupliquer
- Tester avec la vue Diagnostics (clic droit Chat → Diagnostics)

## Couche 2 · Prompt Files (slash commands réutilisables)

Emplacement officiel : `.github/prompts/`

Frontmatter complet :

```yaml
name: "slash-command-name"
description: "Ce que fait ce prompt"
argument-hint: "Guide dans le champ de saisie"
agent: "agent" # ask | edit | agent | <custom-agent-name>
model: "Claude Opus 4"
tools: ["codebase", "search", "fetch", "myServer/*", "reader"]
```

Body : Markdown avec variables (`${selection}`, `${file}`, `${input:name}`),
références outils (`#tool:fetch`), liens vers d'autres fichiers.

Tool list priority : prompt file > custom agent > default agent.

## Couche 3 · Custom Agents (personas + orchestration)

Emplacement officiel : `.github/agents/`

Frontmatter complet :

```yaml
name: "AgentName"
description: "Rôle de l'agent"
argument-hint: "Guide utilisateur"
tools: ["codebase", "search", "agent", "myServer/*"]
agents: ["Red", "Green", "Refactor"] # Subagents autorisés
model: ["Claude Opus 4", "GPT-5.2 (copilot)"]
user-invokable: true
disable-model-invocation: false
handoffs:
  - label: "Passer à l'implémentation"
    agent: "implementer"
    prompt: "Implémente le plan ci-dessus."
    send: false
    model: "GPT-5.2 (copilot)"
```

Body : Instructions Markdown, `#tool:<name>`, liens vers `.instructions.md`.

## Couche 4 · Agent Skills (standard ouvert agentskills.io)

Emplacement officiel : `.github/skills/<skill-name>/SKILL.md`
Legacy compatible : `.claude/skills/`, `~/.copilot/skills/`, `~/.claude/skills/`

Chargement progressif en 3 niveaux :

1. Discovery (name + description → toujours lu)
2. Instructions (body SKILL.md → chargé si pertinent)
3. Resources (fichiers du dossier → chargé à la demande)

Portabilité : VS Code, Copilot CLI, Copilot Coding Agent.

## Couche 5 · MCP Servers, Tools & Tool Sets

Configuration : `.vscode/mcp.json`
Types : stdio (local), http/sse (distant)
Tool sets : créés via `Chat: Configure Tool Sets` (format `.jsonc`)
Tool sets pré-définis : `#edit`, `#search`
Limite : 128 tools/requête → filtrer avec tool sets

Sécurité : tool approval, URL approval (2 étapes), terminal auto-approve
avec patterns regex, terminal sandboxing (Linux/macOS).

## Couche 6 · Language Models & Configuration

Model picker par tâche : modèle rapide vs. raisonnement.
Bring Your Own Key (BYOK) pour modèles alternatifs.
Multi-model fallback dans les agents : `model: [premier, second]`.
Settings : `maxRequests`, `autoFix`, `runTasks`.

## Couche 7 · Agent Critique & Feedback Loop

Agent spécialisé dans l'évaluation du travail des autres agents.
Boucle OODA : Observe → Orient → Decide → Act.

Workflow :

1. Agent producteur termine → handoff vers Critic
2. Critic évalue : correctness, completeness, idiomatic quality, sécurité
3. Verdict : PASS → extraire leçons → persister dans lessons/
4. Verdict : IMPROVE → handoff retour avec feedback structuré

Protection anti-hallucination : toute leçon doit être vérifiée par l'humain
avant promotion en instruction permanente.

## Couche 8 · Lessons-Learned & Mémoire persistante

Dossier `lessons/` versionné (git) en racine du workspace :

- `lessons-learned.md` — registre chronologique des leçons
- `development-guide.md` — patterns évolutifs du projet
- `error-playbook.md` — erreurs connues + résolutions
- `session-log.md` — journal des sessions (auto-généré)

Mécanisme :

1. `copilot-instructions.md` référence les fichiers lessons
2. Copilot les lit à chaque nouvelle session
3. L'agent critique écrit dedans après chaque PASS
4. L'humain valide avant promotion en instruction

Format d'entrée :

```markdown
## [DATE] — Titre court

- **Contexte** : ce qui était demandé
- **Problème** : ce qui n'a pas fonctionné (ou a bien fonctionné)
- **Solution** : l'approche corrigée/validée
- **Règle** : la règle généralisable pour le futur
```

---

# Structure de sortie attendue

```
copilot_power_user/
│
│── COPILOT-FILES-INDEX.md               # Index de référence (existe déjà)
│── build-encyclopedia.prompt.md         # Ce fichier (prompt maître)
│── AGENTS.md                            # Instructions cross-agent
│── README.md                            # Index + getting started
│
├── .github/
│   ├── copilot-instructions.md          # Instructions globales (réf. lessons)
│   ├── instructions/
│   │   ├── python.instructions.md       # applyTo: "**/*.py"
│   │   ├── typescript.instructions.md   # applyTo: "**/*.ts"
│   │   ├── markdown.instructions.md     # applyTo: "**/*.md"
│   │   └── security.instructions.md     # applyTo: "**"
│   ├── prompts/
│   │   ├── scaffold.prompt.md           # /scaffold
│   │   ├── review.prompt.md             # /review
│   │   ├── fix-tests.prompt.md          # /fix-tests
│   │   ├── prepare-pr.prompt.md         # /prepare-pr
│   │   ├── learn.prompt.md              # /learn — extraire leçons de session
│   │   └── security-audit.prompt.md     # /security-audit
│   ├── agents/
│   │   ├── planner.agent.md             # Planification & recherche
│   │   ├── implementer.agent.md         # Implémentation code
│   │   ├── reviewer.agent.md            # Revue de code
│   │   ├── critic.agent.md              # Agent critique (feedback loop)
│   │   ├── encyclopedist.agent.md       # Maintenance encyclopédie
│   │   └── teacher.agent.md             # Pédagogie & onboarding
│   └── skills/
│       ├── encyclopedia-builder/
│       │   ├── SKILL.md
│       │   └── templates/
│       ├── lesson-extractor/
│       │   └── SKILL.md
│       └── cross-tool-porter/
│           └── SKILL.md                 # Porter configs entre outils agentic
│
├── .vscode/
│   ├── mcp.json                         # MCP servers (Context7, awesome-copilot)
│   └── settings.json                    # Settings Power User recommandés
│
├── lessons/
│   ├── lessons-learned.md               # Registre chronologique
│   ├── development-guide.md             # Patterns évolutifs
│   ├── error-playbook.md                # Erreurs + résolutions
│   └── session-log.md                   # Journal sessions
│
├── docs/
│   ├── 00-overview.md                   # Vue d'ensemble & quick reference
│   ├── 01-custom-instructions.md        # Guide + exemples
│   ├── 02-prompt-files.md               # Guide + exemples
│   ├── 03-custom-agents.md              # Guide + orchestration
│   ├── 04-agent-skills.md               # Guide + création
│   ├── 05-mcp-tools-toolsets.md         # Guide + configuration
│   ├── 06-language-models.md            # Guide + stratégie multi-model
│   ├── 07-workflows-orchestration.md    # Patterns multi-agents
│   ├── 08-prompt-engineering-sota.md    # Techniques avancées
│   ├── 09-tips-power-user.md            # Raccourcis, diagnostics, astuces
│   ├── 10-awesome-copilot-catalog.md    # Ressources communautaires
│   ├── 11-agent-critique-feedback.md    # Guide agent critique
│   ├── 12-lessons-learned-system.md     # Guide mémoire persistante
│   ├── 13-security-approvals.md         # Tools/terminal/URL approval
│   └── 14-cross-tool-compat.md          # Portabilité Cursor/Claude/Windsurf
│
└── examples/
    ├── pipeline-planner-impl-review/    # Workflow complet orchestré
    ├── tdd-red-green-refactor/          # TDD avec subagents
    └── cross-tool-migration/            # Migration config entre outils
```

---

# Contraintes

- **Langue** : Français pour la documentation narrative, Anglais pour le
  code, configs et frontmatter (convention standard internationale)
- **Format docs** : Markdown structuré avec TOC, exemples en blocs de code,
  liens croisés entre sections, émojis interdits sauf dans README
- **Fonctionnalité** : chaque fichier `.agent.md`, `.prompt.md`,
  `.instructions.md`, `SKILL.md` doit être syntaxiquement valide et chargé
  par Copilot sans erreur (vérifiable via Diagnostics)
- **DRY** : ne pas dupliquer d'instructions — référencer via liens Markdown
- **Anti-hallucination** : l'agent critique ne doit jamais écrire de leçons
  non vérifiées. Validation humaine obligatoire avant promotion en instruction
- **Portabilité** : les formats doivent être compatibles ou facilement
  convertibles pour Cursor, Claude Code, Windsurf
- **Sources** : citer doc officielle VS Code, awesome-copilot, agentskills.io
- **Versioning** : commiter par couche complétée, messages de commit clairs

---

# Critères de succès

1. L'encyclopédie couvre les **8 couches** exhaustivement avec exemples
2. Tous les fichiers de personnalisation sont syntaxiquement valides et
   chargés par Copilot sans erreur (vérifier via Diagnostics)
3. Un workflow multi-agent complet est démontré et fonctionnel :
   `Planner → Implementer → Critic → (loop ou pass) → Lessons`
4. L'agent critique produit des évaluations structurées et actionables
5. Le système lessons-learned fonctionne en boucle :
   session N écrit des leçons → session N+1 les lit et les applique
6. Les techniques SOTA de prompt engineering sont documentées ET appliquées
   dans les artefacts eux-mêmes (les prompts sont des exemples de bon prompting)
7. Un humain peut cloner ce repo et immédiatement bénéficier d'un setup
   Copilot Power User optimisé avec auto-apprentissage
8. Un bot (Copilot, Claude, Cursor) peut lire ce repo et comprendre
   comment configurer un environnement agentic optimisé
9. La table de compatibilité cross-outils est documentée et au moins un
   exemple de migration est fourni

---

# Méthode de travail

## Phase 1 — Fondations (couches 1-2)

1. Créer `.github/copilot-instructions.md` avec référence aux lessons
2. Créer `AGENTS.md` en racine
3. Créer les `.instructions.md` par langage/domaine
4. Créer les prompt files dans `.github/prompts/`
5. Valider via Diagnostics

## Phase 2 — Agents & Skills (couches 3-4)

6. Créer les agents dans `.github/agents/`
7. Tester les handoffs et la chaîne Planner → Implementer → Reviewer
8. Créer les skills dans `.github/skills/`
9. Valider le chargement progressif

## Phase 3 — Infrastructure (couches 5-6)

10. Configurer `.vscode/mcp.json` (Context7, awesome-copilot MCP)
11. Créer les tool sets via commande
12. Configurer `.vscode/settings.json` Power User
13. Documenter les stratégies multi-model

## Phase 4 — Intelligence (couches 7-8)

14. Créer l'agent critique avec boucle OODA
15. Initialiser le dossier `lessons/` avec structure vide
16. Tester la boucle complète : travail → critique → leçon → session suivante
17. Couches 7 et 8 sont interdépendantes, les créer de concert

## Phase 5 — Documentation & Polish

18. Rédiger les 15 guides dans `docs/`
19. Créer les exemples de workflows dans `examples/`
20. Rédiger le `README.md` (getting started + table des matières)
21. Documenter la compatibilité cross-outils
22. Relecture finale et commit

## Principe directeur

- Travailler **une couche à la fois**, dans l'ordre
- Pour chaque couche : d'abord les **fichiers de config**, puis le **guide doc**
- Valider chaque fichier via Diagnostics avant de passer au suivant
- Utiliser `#tool:fetch` et Context7 pour vérifier la syntaxe en cours
- Ne jamais avancer sans avoir validé l'étape précédente

---

# Références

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
