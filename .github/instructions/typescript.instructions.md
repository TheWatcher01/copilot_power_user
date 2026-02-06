---
name: "TypeScript conventions"
description: "Conventions TypeScript : strict mode, interfaces, JSDoc, ESM"
applyTo: "**/*.ts"
---

# Instructions TypeScript

## Configuration

- `strict: true` obligatoire dans `tsconfig.json`
- Target : `ES2022` minimum
- Module : `ESNext` avec `moduleResolution: "bundler"` ou `"nodenext"`
- Activer `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`

## Style

- Utiliser des interfaces (`interface`) plutôt que des types (`type`) pour les
  objets et contrats publics
- Réserver `type` pour les unions, intersections et types utilitaires
- Nommage : `PascalCase` pour les types/interfaces, `camelCase` pour les
  variables/fonctions, `UPPER_SNAKE_CASE` pour les constantes
- Préférer `const` à `let`, jamais `var`
- Utiliser les optional chaining (`?.`) et nullish coalescing (`??`)

## Types

- **Pas de `any`** — utiliser `unknown` et affiner avec des type guards
- Exporter les types publics depuis un fichier `types.ts` ou un barrel
- Utiliser les types utilitaires : `Partial<T>`, `Required<T>`, `Pick<T, K>`,
  `Omit<T, K>`, `Record<K, V>`
- Discriminated unions pour les types d'état :

```typescript
interface LoadingState {
  status: "loading";
}

interface SuccessState<T> {
  status: "success";
  data: T;
}

interface ErrorState {
  status: "error";
  error: Error;
}

type AsyncState<T> = LoadingState | SuccessState<T> | ErrorState;
```

## Documentation

- JSDoc sur toutes les fonctions et classes exportées
- Inclure `@param`, `@returns`, `@throws`, `@example` quand pertinent
- Les types parlent d'eux-mêmes — documenter le "pourquoi", pas le "quoi"

## Error Handling

- Créer des classes d'erreur dédiées étendant `Error`
- Toujours typer les erreurs caught : `catch (error: unknown)`
- Utiliser le pattern Result (`{ ok: true, data } | { ok: false, error }`)
  pour les erreurs attendues

## Imports

- Imports ES modules uniquement (`import` / `export`)
- Trier : built-in Node, packages tiers, modules locaux
- Utiliser les imports de type : `import type { MyType } from "./types"`

## Tests

- Framework : Vitest (préféré) ou Jest
- Fichiers : `*.test.ts` ou `*.spec.ts` colocalisés avec le code source
- Couverture : fonctions exportées, cas nominaux et limites
