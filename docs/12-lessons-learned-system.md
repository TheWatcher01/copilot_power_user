# 12 — Systeme Lessons-Learned et memoire persistante

> **Resume** : Mettre en place une memoire inter-sessions pour que Copilot
> apprenne de chaque session et ameliore ses reponses au fil du temps.
> **Prerequis** : [11 — Agent Critique](11-agent-critique-feedback.md)
> **Fichiers de reference** : [lessons/](../lessons/)

---

## Concepts cles

La memoire persistante permet a Copilot de beneficier des apprentissages
des sessions precedentes. Le mecanisme est simple :

1. Les fichiers `lessons/` sont references dans `copilot-instructions.md`
2. Copilot les lit au debut de chaque session (via le chargement always-on)
3. L'agent critique ecrit dedans apres chaque session validee
4. L'humain valide chaque entree avant ecriture

### Pourquoi c'est necessaire

Sans memoire persistante, chaque session Copilot repart de zero. Les memes
erreurs sont repetees, les memes decisions doivent etre re-expliquees.
Le systeme lessons-learned resout ce probleme.

## Architecture

```
copilot-instructions.md
    │
    ├──→ lessons/lessons-learned.md   (lecons generiques)
    ├──→ lessons/development-guide.md (patterns du projet)
    ├──→ lessons/error-playbook.md    (erreurs + resolutions)
    └──→ lessons/session-log.md       (journal factuel)
```

### Flux de donnees

```
Session N :
  Agent critique → PASS → propose lecon → humain valide → ecrit dans lessons/

Session N+1 :
  Copilot demarre → lit copilot-instructions.md → suit liens → lit lessons/
  → applique les regles apprises
```

## Les 4 fichiers de memoire

| Fichier                                                 | Contenu                          | Quand ecrire                   |
| ------------------------------------------------------- | -------------------------------- | ------------------------------ |
| [lessons-learned.md](../lessons/lessons-learned.md)     | Lecons generiques chronologiques | Apres chaque PASS du Critic    |
| [development-guide.md](../lessons/development-guide.md) | Patterns et conventions evoluant | Quand un pattern est stabilise |
| [error-playbook.md](../lessons/error-playbook.md)       | Erreurs + resolutions            | Quand une erreur est resolue   |
| [session-log.md](../lessons/session-log.md)             | Journal factuel des sessions     | A chaque fin de session        |

## Format d'une lecon

```markdown
## [YYYY-MM-DD] — Titre court et descriptif

- **Contexte** : Ce qui etait demande
- **Probleme** : Ce qui n'a pas fonctionne (ou a bien fonctionne)
- **Solution** : L'approche corrigee/validee
- **Regle** : La regle generalisable pour le futur
```

### Criteres de qualite

Une bonne lecon est :

- **Factuelle** : basee sur des observations
- **Actionnable** : la regle peut etre appliquee
- **Generalisable** : utile au-dela du cas specifique
- **Non-dupliquee** : pas deja capturee
- **Concise** : un apprentissage par entree

## Mecanisme de chargement

Le lien se fait dans `.github/copilot-instructions.md` :

```markdown
## Memoire persistante (lessons-learned)

Avant de commencer toute tache, lire les fichiers de memoire :

- [lessons-learned.md](../lessons/lessons-learned.md)
- [development-guide.md](../lessons/development-guide.md)
- [error-playbook.md](../lessons/error-playbook.md)
```

Copilot suit les liens Markdown et charge le contenu reference.
Le setting `chat.includeReferencedInstructions` doit etre active.

## Workflow complet

1. **Session de travail** : l'utilisateur travaille avec les agents
2. **Fin de session** : invoquer `/learn` ou laisser le Critic evaluer
3. **Proposition** : l'agent propose des lecons formatees
4. **Validation** : l'humain lit, corrige si necessaire, et approuve
5. **Ecriture** : la lecon est ajoutee dans le fichier appropriate
6. **Commit** : `git commit -m "docs: add lesson — [titre]"`
7. **Session suivante** : Copilot charge les nouvelles lecons automatiquement

## Integration avec le Critic

L'agent critique est le principal producteur de lecons. Apres un verdict
PASS, il :

1. Identifie ce qui a bien fonctionne ou ce qui a pose probleme
2. Formule la lecon au format standard
3. Verifie qu'elle n'existe pas deja dans les fichiers `lessons/`
4. La propose a l'humain
5. Attend la validation avant toute ecriture

## Outils associes

- **Prompt `/learn`** : [learn.prompt.md](../.github/prompts/learn.prompt.md) —
  extraction manuelle de lecons
- **Skill `lesson-extractor`** : [SKILL.md](../.github/skills/lesson-extractor/SKILL.md) —
  processus et formats

## Pieges courants

| Piege               | Symptome                   | Solution                                            |
| ------------------- | -------------------------- | --------------------------------------------------- |
| Lecons jamais lues  | Copilot repete les erreurs | Verifier les liens dans copilot-instructions.md     |
| Trop de lecons      | Surcharge du contexte      | Archiver les anciennes, garder les plus impactantes |
| Lecons non validees | Hallucinations persistees  | Toujours valider avant ecriture                     |
| Fichier trop long   | Chargement lent            | Limiter a ~100 entries par fichier                  |

## References

- [copilot-instructions.md](../.github/copilot-instructions.md)
- [critic.agent.md](../.github/agents/critic.agent.md)
- [lesson-extractor SKILL.md](../.github/skills/lesson-extractor/SKILL.md)
- [learn.prompt.md](../.github/prompts/learn.prompt.md)
