# 08 — Prompt Engineering SOTA

> **Resume** : Techniques avancees de prompt engineering appliquees aux fichiers
> de personnalisation Copilot. Chain-of-Thought, structured reasoning, GOLDE.
> **Prerequis** : [02 — Prompt Files](02-prompt-files.md),
> [03 — Custom Agents](03-custom-agents.md)

---

## Pourquoi le prompt engineering compte

Les fichiers `.agent.md`, `.prompt.md` et `.instructions.md` sont eux-memes
des prompts. Leur qualite determine directement la qualite des reponses de
Copilot. Les techniques SOTA de prompt engineering s'appliquent directement
a ces artefacts.

## Technique 1 : Structured Output

Definir explicitement le format de sortie attendu dans le prompt.

### Avant (non structure)

```markdown
Fais une revue de code et dis-moi ce que tu penses.
```

### Apres (structure)

```markdown
## Format de sortie

| Severite | Fichier | Ligne | Description | Suggestion |
|----------|---------|-------|-------------|------------|
| ...      | ...     | ...   | ...         | ...        |

### Verdict : APPROVE | REQUEST_CHANGES
```

Applique dans : [review.prompt.md](../.github/prompts/review.prompt.md),
[critic.agent.md](../.github/agents/critic.agent.md)

## Technique 2 : Chain-of-Thought (CoT)

Decomposer le raisonnement en etapes explicites.

### Application dans un agent

```markdown
## Processus

1. **Analyser** la demande : identifier le type, le scope, les contraintes
2. **Explorer** le code existant avec #tool:codebase
3. **Planifier** les modifications (lister avant de coder)
4. **Implementer** etape par etape
5. **Valider** avec #tool:problems apres chaque modification
```

Applique dans : [planner.agent.md](../.github/agents/planner.agent.md),
[implementer.agent.md](../.github/agents/implementer.agent.md)

## Technique 3 : Role Prompting

Donner un role clair et specifique a l'agent.

### Avant (generique)

```markdown
Tu es un assistant IA.
```

### Apres (specifique)

```markdown
Tu es un auditeur de securite expert specialise dans les applications web.
Tu connais OWASP Top 10, les patterns d'injection, et les bonnes pratiques
de securisation des APIs.
```

Applique dans : [security-audit.prompt.md](../.github/prompts/security-audit.prompt.md)

## Technique 4 : Constraint-Based Prompting

Definir des contraintes claires plutot que des instructions vagues.

### Avant

```markdown
Ecris du bon code.
```

### Apres

```markdown
## Contraintes

- Chaque fichier doit compiler sans erreur
- Pas de TODO ou placeholders dans le code livre
- Typing complet (pas de `any`)
- Les imports doivent etre complets
- Le code doit etre idiomatique pour le langage cible
```

Applique dans : [implementer.agent.md](../.github/agents/implementer.agent.md)

## Technique 5 : GOLDE (Goal-Oriented Layered Design for Evaluation)

Structurer l'evaluation en dimensions independantes avec des scores.

### Application dans le Critic

```markdown
### Scores
| Dimension    | Score | Commentaire |
|-------------|-------|-------------|
| Correctness  | /5    | ...         |
| Completeness | /5    | ...         |
| Idiomatic    | /5    | ...         |
| Security     | /5    | ...         |
```

Applique dans : [critic.agent.md](../.github/agents/critic.agent.md)

## Technique 6 : Reference-Based Prompting

Pointer vers les conventions existantes plutot que les repeter.

### Avant (duplication)

```markdown
Utilise PEP 8, typing complet, docstrings PEP 257...
[200 lignes de conventions]
```

### Apres (reference)

```markdown
Consulter les conventions du langage cible :
- Python : [python.instructions.md](../instructions/python.instructions.md)
- TypeScript : [typescript.instructions.md](../instructions/typescript.instructions.md)
```

Applique partout dans ce workspace via le principe DRY.

## Technique 7 : Anti-patterns a eviter

| Anti-pattern | Pourquoi c'est un probleme | Alternative |
|-------------|---------------------------|-------------|
| Instructions vagues | Resultat imprevisible | Contraintes specifiques |
| Trop d'instructions | Surcharge du contexte | DRY + references |
| Role non defini | Agent generique | Role prompting clair |
| Pas de format de sortie | Resultats inconsistants | Templates structures |
| Instructions contradictoires | Comportement erratique | Un fichier par domaine |

## Checklist prompt engineering

Pour chaque fichier `.agent.md` ou `.prompt.md`, verifier :

- [ ] Le role est clairement defini
- [ ] Le processus est decompose en etapes (CoT)
- [ ] Le format de sortie est explicite
- [ ] Les contraintes sont specifiques et mesurables
- [ ] Les conventions sont referencees (pas dupliquees)
- [ ] Les outils a utiliser sont specifies (`#tool:...`)
- [ ] Un exemple de sortie est fourni si le format est complexe

## References

- [Anthropic Prompt Engineering Guide](https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering)
- [OpenAI Prompt Engineering](https://platform.openai.com/docs/guides/prompt-engineering)
