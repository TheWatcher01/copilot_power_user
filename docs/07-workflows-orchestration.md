# 07 — Workflows et orchestration multi-agents

> **Resume** : Patterns d'orchestration pour combiner plusieurs agents en
> pipelines productifs. Du simple handoff au TDD automatise.
> **Prerequis** : [03 — Custom Agents](03-custom-agents.md)
> **Fichiers de reference** : [.github/agents/](../.github/agents/)

---

## Concepts cles

L'orchestration multi-agents permet de decomposer des taches complexes en
etapes specialisees, chaque etape etant geree par un agent dedie. Les agents
communiquent via les handoffs et les subagents.

### Subagents vs Handoffs

| Mecanisme | Contexte | Controle | Usage |
|-----------|----------|----------|-------|
| Handoff | Continue (meme conversation) | Humain valide | Pipeline sequentiel |
| Subagent | Isole (nouveau contexte) | Automatique | Recherche, exploration |

## Pattern 1 : Pipeline sequentiel

Le pattern le plus courant. Chaque agent a une responsabilite et transmet
au suivant.

```
Planner → Implementer → Reviewer → Critic
```

### Implementation dans ce workspace

```yaml
# planner.agent.md
handoffs:
  - label: "Lancer l'implementation"
    agent: "Implementer"
    prompt: "Implemente le plan ci-dessus."
    send: false

# implementer.agent.md
handoffs:
  - label: "Demander une revue"
    agent: "Reviewer"
    prompt: "Revois les changements."
    send: false

# reviewer.agent.md
handoffs:
  - label: "Envoyer au Critic"
    agent: "Critic"
    prompt: "Evalue les changements et la revue."
    send: false
```

### Flux de donnees

1. **Planner** : produit un plan structure (fichiers, etapes, criteres)
2. **Implementer** : ecrit le code selon le plan, valide avec `#tool:problems`
3. **Reviewer** : evalue qualite, securite, conventions (APPROVE/REQUEST_CHANGES)
4. **Critic** : evaluation finale OODA (PASS/IMPROVE)

## Pattern 2 : Boucle de feedback

Le Critic peut renvoyer au Implementer pour des corrections, creant une
boucle de raffinement.

```
          ┌─── IMPROVE ───┐
          ↓                │
Planner → Implementer → Reviewer → Critic ──→ PASS → Lessons
```

### Implementation

```yaml
# critic.agent.md
handoffs:
  - label: "IMPROVE — retour Implementer"
    agent: "Implementer"
    prompt: "Corrige les problemes identifies."
    send: false
```

L'humain valide chaque transition (`send: false`) pour eviter les boucles
infinies.

## Pattern 3 : TDD Red-Green-Refactor

Trois agents specialises pour le Test-Driven Development :

```
Red (ecrire le test) → Green (faire passer) → Refactor (nettoyer)
    ↑                                              │
    └──────────── prochain test ───────────────────┘
```

### Agents necessaires

| Agent | Role | Outils |
|-------|------|--------|
| Red | Ecrire un test qui echoue | `codebase`, `createFile`, `runInTerminal` |
| Green | Ecrire le minimum de code pour passer | `editFiles`, `runInTerminal`, `problems` |
| Refactor | Nettoyer sans casser les tests | `editFiles`, `runInTerminal`, `codebase` |

Voir l'exemple complet dans [examples/tdd-red-green-refactor/](../examples/tdd-red-green-refactor/).

## Pattern 4 : Recherche parallele avec subagents

Un agent maitre delegue des recherches a plusieurs subagents qui travaillent
dans des contextes isoles.

```
Planner ─┬─ Subagent A (recherche API docs)
         ├─ Subagent B (analyse codebase)
         └─ Subagent C (benchmark alternatives)
         │
         └→ Synthese et plan
```

Les subagents evitent de polluer le contexte principal et peuvent s'executer
en parallele.

## Bonnes pratiques d'orchestration

1. **send: false partout** : toujours laisser l'humain valider les transitions
2. **Un agent = une responsabilite** : eviter les agents "couteau suisse"
3. **Outils minimaux** : chaque agent n'a que les outils dont il a besoin
4. **Feedback structure** : le Critic et le Reviewer produisent des rapports
   formates, pas du texte libre
5. **Limiter la profondeur** : max 4-5 agents dans une chaine, au-dela le
   contexte se dilue

## Diagramme du workflow complet

```
                                    ┌──────────┐
                                    │  Humain  │
                                    │ (valide) │
                                    └────┬─────┘
                                         │
┌──────────┐    ┌──────────────┐    ┌────┴─────┐    ┌─────────┐
│ Planner  │───→│ Implementer  │───→│ Reviewer │───→│ Critic  │
│          │    │              │←───│          │    │  (OODA) │
│ Recherche│    │ Code         │    │ Qualite  │    │         │
│ Plan     │    │ Tests        │    │ Securite │    │ PASS →  │
└──────────┘    └──────────────┘    └──────────┘    │ Lessons │
                       ↑                            │         │
                       └────── IMPROVE ─────────────│ IMPROVE │
                                                    └─────────┘
```

## References

- [Doc officielle : Subagents](https://code.visualstudio.com/docs/copilot/agents/subagents)
- [Doc officielle : Custom Agents](https://code.visualstudio.com/docs/copilot/customization/custom-agents)
- [Exemple pipeline](../examples/pipeline-planner-impl-review/)
- [Exemple TDD](../examples/tdd-red-green-refactor/)
