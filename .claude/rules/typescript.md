# TypeScript Coding Guidelines

TypeScriptコード固有のガイドライン。一般ルール（`coding-guideline.md`）と併せて適用すること。

## 1. Development Process (TypeScript固有)

- **Define First**: 関数のシグネチャと型定義（`type`/`interface`）を先に作成する。
- **Document Intent**: エクスポートされる関数・型にはTSDoc（JSDoc）を作成する。関数の目的、引数、戻り値、例外処理（`@throws`）を明記すること。

## 2. Type Safety & Definitions

- **No Inline Types**: インラインでの型定義（例: `function(a: { x: number })`）は禁止。必ず名前付きの `type` または `interface` を定義し、それを参照すること。
- **Explicit Typing**: 主要な境界（関数の引数、戻り値）では型を明示する。
- **No `any`**: `any` の使用は原則禁止。型が不定な箇所では `unknown` を使用し、即座に型ガードやバリデーションで具体型に絞り込むこと。
- **No Type Assertions (`as`)**: 型アサーション（`as`）は原則禁止。型ガード関数や `satisfies` 演算子で代替すること。`as const` は許容する。
- **No `enum`**: `enum` の使用は禁止。ユニオン型（例: `type Status = "active" | "inactive"`）で表現すること。

## 3. Null Handling (TypeScript固有)

- **`undefined` に統一**: 値の不在は `undefined` で表現し、`null` は原則使用しない。外部API等で `null` が返される場合は、境界で `undefined` に変換すること。
- **Optional Chaining & Nullish Coalescing**: プロパティアクセスには `?.` を、デフォルト値には `??` を使用する。`||` によるデフォルト値設定は `0` や `""` を falsy として扱うため禁止。

## 4. Immutability & State (TypeScript固有)

- 変数はすべて `const` を使用する。`let` の使用は原則禁止とし、`const` と関数型アプローチ（`map`, `filter`, `reduce` 等）で表現すること。`const` では実現不可能な場合に限り、理由をコメントで明記した上で `let` を許容する。`var` は全面禁止。
- **Deep Immutability**: `const` は再代入を防ぐだけでプロパティの変更は防げない。オブジェクト・配列の不変性を保証するために `Readonly<T>`、`ReadonlyArray<T>`、`as const` を活用すること。

## 5. Imports (TypeScript固有)

- **Named Imports**: デフォルト import よりも名前付き import を優先する。
- **`import type`**: 型のみを参照する場合は `import type` を使用し、ランタイムバンドルに型情報が含まれないようにすること。
