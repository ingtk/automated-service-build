# プロジェクト名

## 概要

（プロジェクトの概要をここに記載する）

## セットアップ

### 前提条件

- Node.js 22+
- pnpm
- Claude Code CLI

### 手順

```bash
pnpm install
bash skills.sh
pnpm dev
```

## 開発ワークフロー

新しい機能や POC に取り組む際は、以下の順序で進める。詳細は [CLAUDE.md](CLAUDE.md) を参照。

1. **PRD（任意）** — 要件が大きい場合は `docs/` に PRD を作成
2. **ブレインストーミング（必須）** — brainstorming スキルでデザインを固める
3. **デザインドキュメント** — `plans/YYYY-MM-DD-<topic>-design.md` に保存
4. **実装計画** — writing-plans スキルで実装計画を作成
5. **実装** — 計画に従って実装

## 完了前チェック

コード変更を伴うタスクの完了時に実行する。

```bash
pnpm run format
pnpm run lint
pnpm run typecheck
```

## レシピ

プロジェクトに応じて追加できる構成要素：

- [Supabase](recipes/supabase.md) — DB・認証・型生成
- [Docker](recipes/docker.md) — コンテナ化された開発環境
- [CI/CD](recipes/ci-cd.md) — GitHub Actions による自動テスト
