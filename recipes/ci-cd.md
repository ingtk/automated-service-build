# CI/CD レシピ

## なぜ必要か

CI/CD を導入することで、PR 作成時に lint・型チェック・E2E テストを自動実行し、品質を担保する。手動チェックの漏れを防ぎ、main ブランチの品質を維持する。

## 何をするか

- GitHub Actions ワークフローの作成
- lint、typecheck、E2E テストの自動実行
- PR トリガーと main ブランチトリガーの設定

## 手順

### 1. ワークフローファイルの作成

`.github/workflows/ci.yml` を作成する：

```yaml
name: CI

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  lint-and-typecheck:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: pnpm
      - run: pnpm install --frozen-lockfile
      - run: pnpm run format:check
      - run: pnpm run lint
      - run: pnpm run typecheck

  e2e:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: pnpm/action-setup@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: pnpm
      - run: pnpm install --frozen-lockfile
      - run: pnpm exec playwright install --with-deps chromium
      - run: pnpm run e2e
```

### 2. Playwright の CI 向け設定

`playwright.config.ts` には既に CI 向けの設定が含まれている：

- `forbidOnly: !!process.env.CI` — CI では `.only` 付きテストを禁止
- `retries: process.env.CI ? 2 : 0` — CI ではリトライ 2 回
- `workers: process.env.CI ? 1 : undefined` — CI ではワーカー 1（安定性重視）

## CLAUDE.md への追記事項

特になし。CI は CLAUDE.md の完了前チェックと同じ内容を自動実行するため。
