# 03 — Custom Agents

> **Resume** : Definir des personas specialises avec des outils, des modeles et
> des workflows de handoff pour orchestrer des taches complexes.
> **Prerequis** : [01 — Custom Instructions](01-custom-instructions.md),
> [02 — Prompt Files](02-prompt-files.md)
> **Fichiers de reference** : [.github/agents/](../.github/agents/)

---

## Concepts cles

Un custom agent est un fichier `.agent.md` definissant un persona specialise
avec son propre jeu d'outils, son modele prefere, et ses transitions vers
d'autres agents (handoffs). Les agents apparaissent dans le dropdown du chat
et peuvent etre invoques par d'autres agents comme subagents.

### Agents vs Prompt Files

| Aspect | Prompt File | Custom Agent |
|--------|-------------|--------------|
| Invocation | `/command` | Dropdown ou subagent |
| Persistance | Un seul echange | Session complete |
| Outils | Specifies par prompt | Specifies par agent |
| Handoffs | Non | Oui |
| Subagents | Non | Oui |

## Configuration

### Emplacement

Les agents sont detectes dans `.github/agents/` (tout fichier `.md`).

### Frontmatter complet

```yaml
---
name: "AgentName"
description: "Role de l'agent"
argument-hint: "Guide utilisateur"
tools:
  - "codebase"
  - "search"
  - "agent"                        # Necessaire pour les subagents
  - "myMcpServer/*"
agents:                            # Subagents autorises
  - "Red"
  - "Green"
  # ou '*' pour tous, ou [] pour aucun
model:                             # Modele unique ou fallback
  - "Claude Opus 4.6"
  - "Claude Sonnet 4.5"
user-invokable: true               # Visible dans le dropdown
disable-model-invocation: false    # Peut etre invoque comme subagent
handoffs:
  - label: "Texte du bouton"
    agent: "target-agent"
    prompt: "Instructions pour l'agent cible."
    send: false                    # false = pre-remplit, true = auto-submit
    model: "Claude Sonnet 4.5"     # Modele pour le handoff
---
```

### Proprietes de controle des subagents

| Propriete | Effet |
|-----------|-------|
| `user-invokable: false` | Agent invisible dans le dropdown (subagent only) |
| `disable-model-invocation: true` | Ne peut PAS etre invoque comme subagent |
| `agents: ['A', 'B']` | Seuls A et B sont autorisees comme subagents |
| `agents: '*'` | Tous les agents autorises (defaut) |
| `agents: []` | Aucun subagent autorise |

## Handoffs : transitions entre agents

Les handoffs permettent de creer des pipelines d'agents. Quand un agent
termine son travail, il propose un bouton pour transmettre le contexte a
un autre agent.

```yaml
handoffs:
  - label: "Demander une revue"
    agent: "Reviewer"
    prompt: "Revois les changements ci-dessus."
    send: false
```

- `send: false` : le message est pre-rempli, l'humain doit valider
- `send: true` : le message est envoye automatiquement (risque)

### Pipeline exemple

```
Planner → Implementer → Reviewer → Critic
   ↑                                   │
   └──── IMPROVE ──────────────────────┘
```

## Exemples operationnels

Ce workspace utilise 6 agents orchestres :

| Agent | Role | Handoffs |
|-------|------|----------|
| [Planner](../.github/agents/planner.agent.md) | Planification et recherche | → Implementer |
| [Implementer](../.github/agents/implementer.agent.md) | Ecriture de code | → Reviewer |
| [Reviewer](../.github/agents/reviewer.agent.md) | Revue de code | → Critic ou → Implementer |
| [Critic](../.github/agents/critic.agent.md) | Evaluation OODA | → Implementer (IMPROVE) |
| [Encyclopedist](../.github/agents/encyclopedist.agent.md) | Maintenance docs | Tous |
| [Teacher](../.github/agents/teacher.agent.md) | Pedagogie | Aucun |

## Pieges courants

| Piege | Symptome | Solution |
|-------|----------|----------|
| `agent` pas dans `tools` | Subagents inaccessibles | Ajouter `"agent"` dans la liste `tools` |
| `send: true` sur handoff | Boucle infinie | Toujours `send: false` sauf cas controle |
| Agent non nomme | Nom par defaut = filename | Specifier `name:` dans le frontmatter |
| `infer` dans frontmatter | Deprece | Utiliser `user-invokable` et `disable-model-invocation` |

## References

- [Doc officielle : Custom Agents](https://code.visualstudio.com/docs/copilot/customization/custom-agents)
- [Doc officielle : Subagents](https://code.visualstudio.com/docs/copilot/agents/subagents)
- [COPILOT-FILES-INDEX.md — Section 3](../COPILOT-FILES-INDEX.md)
