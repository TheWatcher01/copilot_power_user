# Exemple : TDD Red-Green-Refactor avec subagents

> Cet exemple montre comment utiliser 3 agents specialises pour le
> Test-Driven Development.

---

## Scenario

L'utilisateur veut implementer un parseur de prix en TDD. Trois agents
alternent pour ecrire le test, faire passer le test, puis refactorer.

## Architecture

```
Red (ecrire le test) → Green (faire passer) → Refactor (nettoyer)
    ↑                                              │
    └──────────── prochain test ───────────────────┘
```

## Agents

### Agent Red (ecrire les tests)

```yaml
---
name: "Red"
description: "Ecrire un test qui echoue — premiere etape du TDD"
tools:
  - "codebase"
  - "createFile"
  - "editFiles"
  - "runInTerminal"
agents: []
user-invokable: true
disable-model-invocation: false
handoffs:
  - label: "Green — faire passer"
    agent: "Green"
    prompt: "Ecris le minimum de code pour faire passer le test ci-dessus."
    send: false
---

# Red — Ecris un test qui echoue

Tu es l'agent Red du cycle TDD. Ton unique role est d'ecrire UN test qui
echoue (red), illustrant le comportement attendu de la fonctionnalite.

## Regles
- Ecrire UN SEUL test a la fois
- Le test doit echouer (pas compiler ou assertion fail)
- Le test doit etre clair sur le comportement attendu
- Nommage descriptif : `test_should_[comportement]_when_[condition]`
```

### Agent Green (faire passer)

```yaml
---
name: "Green"
description: "Ecrire le minimum de code pour faire passer le test"
tools:
  - "codebase"
  - "editFiles"
  - "runInTerminal"
  - "problems"
agents: []
user-invokable: true
disable-model-invocation: false
handoffs:
  - label: "Refactor — nettoyer"
    agent: "Refactor"
    prompt: "Refactore le code sans casser les tests."
    send: false
---

# Green — Fais passer le test

Tu es l'agent Green du cycle TDD. Ecris le MINIMUM de code necessaire
pour faire passer le test en echec. Pas d'optimisation, pas de refactoring.
```

### Agent Refactor

```yaml
---
name: "Refactor"
description: "Nettoyer le code sans casser les tests existants"
tools:
  - "codebase"
  - "editFiles"
  - "runInTerminal"
  - "problems"
agents: []
user-invokable: true
disable-model-invocation: false
handoffs:
  - label: "Red — prochain test"
    agent: "Red"
    prompt: "Ecris le prochain test pour la prochaine fonctionnalite."
    send: false
---

# Refactor — Nettoie le code

Tu es l'agent Refactor du cycle TDD. Ameliore le code (nommage, structure,
duplication) SANS casser les tests. Lance les tests avant et apres.
```

## Deroulement de l'exemple

### Cycle 1 : `parsePrice("$12.99")` → `12.99`

**Red** : Ecrit le test

```typescript
import { parsePrice } from "./price-parser";

test("should parse dollar amount", () => {
  expect(parsePrice("$12.99")).toBe(12.99);
});
```

Lancement : FAIL (module inexistant)

**Green** : Ecrit le minimum

```typescript
export function parsePrice(input: string): number {
  return parseFloat(input.replace("$", ""));
}
```

Lancement : PASS

**Refactor** : Rien a faire pour l'instant.

### Cycle 2 : `parsePrice("EUR 1.234,56")` → `1234.56`

**Red** : Ajoute le test

```typescript
test("should parse European format", () => {
  expect(parsePrice("EUR 1.234,56")).toBe(1234.56);
});
```

Lancement : FAIL (retourne NaN)

**Green** : Etend la fonction

```typescript
export function parsePrice(input: string): number {
  const cleaned = input
    .replace(/[A-Z$€£]/g, "")
    .trim();
  if (cleaned.includes(",")) {
    return parseFloat(cleaned.replace(/\./g, "").replace(",", "."));
  }
  return parseFloat(cleaned);
}
```

Lancement : PASS

**Refactor** : Extrait les patterns

```typescript
const CURRENCY_SYMBOLS = /[A-Z$€£]/g;

export function parsePrice(input: string): number {
  const cleaned = input.replace(CURRENCY_SYMBOLS, "").trim();
  const isEuropeanFormat = cleaned.includes(",");

  if (isEuropeanFormat) {
    return parseFloat(cleaned.replace(/\./g, "").replace(",", "."));
  }
  return parseFloat(cleaned);
}
```

Lancement : PASS (tous les tests passent)

## Points cles

1. **Un seul test a la fois** : Red n'ecrit jamais plusieurs tests
2. **Minimum viable** : Green ecrit le code le plus simple possible
3. **Tests comme filet** : Refactor ne casse jamais les tests existants
4. **Handoffs humain-valides** : chaque transition est approuvee

## References

- [Guide workflows](../../docs/07-workflows-orchestration.md)
- [Guide agents](../../docs/03-custom-agents.md)
