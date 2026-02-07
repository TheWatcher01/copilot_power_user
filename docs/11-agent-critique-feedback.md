# 11 — Agent Critique et boucle de feedback

> **Resume** : Mettre en place un agent critique qui evalue la qualite du
> travail via la boucle OODA et alimente le systeme de lecons apprises.
> **Prerequis** : [03 — Custom Agents](03-custom-agents.md),
> [07 — Workflows](07-workflows-orchestration.md)
> **Fichier de reference** : [critic.agent.md](../.github/agents/critic.agent.md)

---

## Concepts cles

L'agent critique est un agent specialise dans l'evaluation du travail
des autres agents. Il ne produit pas de code — il juge la qualite du
code produit et prend une decision : PASS ou IMPROVE.

### La boucle OODA

OODA (Observe, Orient, Decide, Act) est un framework de decision militaire
adapte au contexte du code review automatise :

```
┌───────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│  OBSERVE  │───→│  ORIENT  │───→│  DECIDE  │───→│   ACT    │
│           │    │          │    │          │    │          │
│ Collecter │    │ Evaluer  │    │ PASS ou  │    │ Lecons   │
│ les faits │    │ 5 axes   │    │ IMPROVE  │    │ ou       │
│           │    │          │    │          │    │ Feedback │
└───────────┘    └──────────┘    └──────────┘    └──────────┘
```

### Les 5 dimensions d'evaluation

| Dimension    | Question                               | Poids     |
| ------------ | -------------------------------------- | --------- |
| Correctness  | Le code fait-il ce qui etait demande ? | Critique  |
| Completeness | Tout le scope est-il couvert ?         | Critique  |
| Idiomatic    | Le code suit-il les conventions ?      | Important |
| Security     | Pas de vulnerabilites introduites ?    | Critique  |
| Teachable    | Y a-t-il des lecons a extraire ?       | Bonus     |

## Implementation

### Frontmatter de l'agent critique

```yaml
---
name: "Critic"
description: "Evalue le travail via OODA, extrait les lecons"
tools:
  - "codebase"
  - "search"
  - "changes"
  - "problems"
  - "editFiles"
  - "agent"
agents:
  - "Implementer"
handoffs:
  - label: "IMPROVE — retour Implementer"
    agent: "Implementer"
    prompt: "Corrige les problemes identifies."
    send: false
---
```

### Format d'evaluation

```markdown
## Evaluation Critic

### Verdict : PASS | IMPROVE

### Scores

| Dimension    | Score | Commentaire       |
| ------------ | ----- | ----------------- |
| Correctness  | 4/5   | ...               |
| Completeness | 5/5   | ...               |
| Idiomatic    | 3/5   | Imports non tries |
| Security     | 5/5   | ...               |

### Feedback (si IMPROVE)

| Priorite | Probleme | Action requise |
| -------- | -------- | -------------- |
| P0       | ...      | ...            |

### Lecons apprises (si PASS)

## [DATE] — Titre

- Contexte : ...
- Probleme : ...
- Solution : ...
- Regle : ...
```

## Workflow complet

```
1. L'Implementer termine son travail
2. Le Reviewer fait une revue
3. Handoff vers le Critic
4. Le Critic execute OODA :
   a. OBSERVE : lit les changements et la revue
   b. ORIENT : evalue les 5 dimensions
   c. DECIDE : PASS ou IMPROVE
   d. ACT :
      - IMPROVE → handoff retour vers Implementer avec feedback
      - PASS → propose des lecons (validation humaine requise)
5. L'humain valide les lecons proposees
6. Les lecons sont ecrites dans lessons/
```

## Protection anti-hallucination

Le systeme inclut des garde-fous contre les fausses lecons :

1. **Factuel** : les lecons doivent etre basees sur des observations, pas des
   suppositions
2. **Validation humaine** : aucune lecon n'est ecrite sans approbation explicite
3. **Non-duplication** : verifier que la lecon n'existe pas deja dans `lessons/`
4. **Generalisation** : la lecon doit etre utile au-dela du cas specifique

## Exemple operationnel

Voir [critic.agent.md](../.github/agents/critic.agent.md) pour l'implementation
complete de l'agent critique dans ce workspace.

Le flux :

- `@Planner` analyse une tache → produit un plan
- `@Implementer` code → produit des fichiers
- `@Reviewer` valide → produit un rapport
- `@Critic` evalue → PASS avec lecon :

```markdown
## [2026-02-06] — Pipeline multi-agents stable

- Contexte : Implementation du pipeline Planner → Implementer → Reviewer → Critic
- Probleme : Les handoffs sans send:false creent un risque de boucle infinie
- Solution : Tous les handoffs utilisent send:false pour validation humaine
- Regle : Toujours utiliser send:false sur les handoffs sauf automatisation explicite
```

## References

- [Agent critique](../.github/agents/critic.agent.md)
- [Skill lesson-extractor](../.github/skills/lesson-extractor/SKILL.md)
- [Guide lessons-learned](12-lessons-learned-system.md)
- [OODA Loop (Wikipedia)](https://en.wikipedia.org/wiki/OODA_loop)
