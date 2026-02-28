# Project Name

## Package Manager

本プロジェクトのパッケージマネージャーは **pnpm** を使用する。`npm` や `yarn` は使用しないこと。

- `pnpm install` で依存関係をインストール
- `pnpm run <script>` でスクリプトを実行
- `pnpm add <package>` でパッケージを追加
- `pnpm add -D <package>` で devDependencies にパッケージを追加

## 開発ワークフロー

新しい機能や POC に取り組む際は、以下の順序で進めること。

1. **PRD（任意）** — 要件が大きい・不確実性が高い場合は、先に `docs/` に PRD を作成する
2. **ブレインストーミング（必須）** — brainstorming スキルを使い、要件を整理しデザインを固める
3. **デザインドキュメント** — ブレストの成果を `plans/YYYY-MM-DD-<topic>-design.md` に保存する
4. **実装計画** — writing-plans スキルを使い、ステップバイステップの実装計画を作成する
5. **実装** — 計画に従って実装を進める
6. **完了前チェック** — 下記の「完了前チェック」を実行する

## 完了前チェック

コード変更を伴うタスクが完了したら、以下を順に実行し、エラーがあれば修正すること。

1. `pnpm run format` — フォーマット自動修正
2. `pnpm run lint` — lint チェック
3. `pnpm run typecheck` — 型チェック
