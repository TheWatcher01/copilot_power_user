# Exemple : Pipeline Planner → Implementer → Reviewer → Critic

> Cet exemple montre un workflow complet orchestre par 4 agents avec handoffs.

---

## Scenario

L'utilisateur veut ajouter une fonction utilitaire `slugify` a un projet
TypeScript. Le workflow passe par les 4 agents du pipeline.

## Etape 1 : Planner

**Invocation** : `@Planner Ajouter une fonction slugify pour les URLs`

**Sortie attendue** :

```markdown
## Plan : Fonction slugify

### Contexte
Le projet a besoin d'une fonction pour convertir des titres en slugs URL-safe.

### Fichiers impactes
| Fichier | Action | Detail |
|---------|--------|--------|
| src/utils/slugify.ts | Creer | Fonction principale |
| src/utils/slugify.test.ts | Creer | Tests unitaires |
| src/utils/index.ts | Modifier | Ajouter l'export |

### Etapes d'implementation
1. Creer `src/utils/slugify.ts` avec la fonction et les types
2. Creer `src/utils/slugify.test.ts` avec les cas de test
3. Mettre a jour `src/utils/index.ts` pour exporter la fonction

### Criteres de validation
- [ ] La fonction gere les accents, espaces, caracteres speciaux
- [ ] Les tests couvrent les cas limites (vide, emojis, unicode)
- [ ] Le typing est complet
```

**Handoff** : bouton "Lancer l'implementation" → `@Implementer`

## Etape 2 : Implementer

L'Implementer recoit le plan et produit le code :

```typescript
// src/utils/slugify.ts
/**
 * Convert a string to a URL-safe slug.
 *
 * @param input - The string to slugify.
 * @param separator - The separator to use (default: "-").
 * @returns A URL-safe slug string.
 */
export function slugify(input: string, separator = "-"): string {
  return input
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9\s-]/g, "")
    .replace(/[\s-]+/g, separator)
    .replace(new RegExp(`^${separator}|${separator}$`, "g"), "");
}
```

**Handoff** : bouton "Demander une revue" → `@Reviewer`

## Etape 3 : Reviewer

Le Reviewer evalue le code :

```markdown
## Revue de code

### Verdict : APPROVE

### Resume
Code propre, bien type, bien teste. Quelques suggestions mineures.

### Suggestions non-bloquantes
| # | Fichier | Description | Suggestion |
|---|---------|-------------|------------|
| 1 | slugify.ts | RegExp dynamique | Utiliser une constante |

### Points positifs
- Normalisation Unicode correcte
- Tests complets incluant les cas limites
- JSDoc complete
```

**Handoff** : bouton "Envoyer au Critic" → `@Critic`

## Etape 4 : Critic

Le Critic evalue via OODA :

```markdown
## Evaluation Critic

### Verdict : PASS

### Scores
| Dimension    | Score | Commentaire |
|-------------|-------|-------------|
| Correctness  | 5/5   | Logique correcte, unicode gere |
| Completeness | 5/5   | Tests + export + types |
| Idiomatic    | 4/5   | RegExp dynamique ok mais constante mieux |
| Security     | 5/5   | Pas de risque |

### Lecons apprises
## [2026-02-06] — Slugify avec normalisation Unicode

- Contexte : Creation d'une fonction slugify
- Probleme : Les caracteres accentues ne sont pas geres par un simple toLowerCase
- Solution : Utiliser normalize("NFD") puis retirer les diacritiques
- Regle : Toujours normaliser l'unicode avant la conversion en slug
```

## Fichiers de reference

- [planner.agent.md](../../.github/agents/planner.agent.md)
- [implementer.agent.md](../../.github/agents/implementer.agent.md)
- [reviewer.agent.md](../../.github/agents/reviewer.agent.md)
- [critic.agent.md](../../.github/agents/critic.agent.md)
