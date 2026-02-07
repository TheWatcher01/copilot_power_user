# 06 — Language Models et configuration

> **Resume** : Configurer les modeles de langage par tache, utiliser le
> multi-model fallback, et optimiser le choix du modele selon le contexte.
> **Prerequis** : [03 — Custom Agents](03-custom-agents.md)

---

## Concepts cles

Copilot supporte plusieurs modeles de langage simultanement. Le choix du
modele influence la qualite, la vitesse et le cout des reponses.

### Strategies de choix

| Strategie | Quand | Exemple |
|-----------|-------|---------|
| Modele par defaut | Taches generales | Claude Sonnet 4.5 |
| Modele de raisonnement | Taches complexes, debug | Claude Opus 4.6 |
| Modele rapide | Generation simple, reformulation | Claude Haiku 4.5 |
| Multi-model fallback | Resilience | `["Claude Opus 4.6", "Claude Sonnet 4.5"]` |

## Configuration

### Model Picker

Dans le chat VS Code, le model picker permet de choisir le modele pour
chaque conversation. Les modeles disponibles dependent de votre abonnement
Copilot.

### Dans le frontmatter des agents et prompts

```yaml
# Modele unique
model: "Claude Opus 4.6"

# Fallback : si le premier modele est indisponible, utiliser le second
model:
  - "Claude Opus 4.6"
  - "Claude Sonnet 4.5"
```

### Dans les handoffs

```yaml
handoffs:
  - label: "Implementation rapide"
    agent: "Implementer"
    prompt: "Implemente le plan."
    model: "Claude Haiku 4.5"  # Modele specifique pour ce handoff
```

### Format du nom de modele

Le format est `Model Name` :
- `Claude Opus 4.6` — raisonnement profond Anthropic
- `Claude Sonnet 4.5` — equilibre qualite/vitesse
- `Claude Haiku 4.5` — rapide, taches simples

## Guide de choix par tache

| Tache | Modele recommande | Raison |
|-------|-------------------|--------|
| Planification, architecture | Claude Opus 4.6 | Raisonnement approfondi |
| Implementation standard | Claude Sonnet 4.5 | Bon equilibre vitesse/qualite |
| Revue de code | Claude Opus 4.6 | Analyse fine |
| Debug complexe | Claude Opus 4.6 | Raisonnement par etapes |
| Generation de doc | Claude Haiku 4.5 | Rapide, tache simple |
| Refactoring large | Claude Opus 4.6 | Comprehension du contexte |

## Exemples operationnels

Les agents de ce workspace utilisent le multi-model fallback :

```yaml
# planner.agent.md
model:
  - "Claude Opus 4.6"       # Prefere : raisonnement profond
  - "Claude Sonnet 4.5"     # Fallback : equilibre vitesse/qualite
```

L'agent Planner utilise Claude Opus 4.6 par defaut pour sa capacite de
raisonnement, avec un fallback sur Claude Sonnet 4.5 si le modele principal est
indisponible.

## Bring Your Own Key (BYOK)

VS Code supporte les modeles custom via les clefs API personnelles.
Configuration via les settings VS Code pour acceder a des modeles
heberges ou des providers alternatifs.

## Pieges courants

| Piege | Symptome | Solution |
|-------|----------|----------|
| Modele inexistant | Erreur dans Diagnostics | Verifier le nom exact du modele |
| Pas de fallback | Echec si modele indisponible | Utiliser un tableau `model:` |
| Modele trop lent | Timeout sur taches simples | Adapter le modele a la tache |
| Modele trop rapide | Qualite insuffisante | Monter en gamme pour les taches complexes |

## References

- [COPILOT-FILES-INDEX.md — Section 8](../COPILOT-FILES-INDEX.md)
- [Doc officielle : Custom Agents](https://code.visualstudio.com/docs/copilot/customization/custom-agents)
