# Docker レシピ

## なぜ必要か

Docker を使うことで、開発環境を統一し、「自分の環境では動く」問題を防ぐ。Node.js のバージョン差異やネイティブ依存のトラブルを回避できる。

## 何をするか

- `compose.yaml` による開発環境の構築
- Makefile によるコマンドの簡略化
- 環境変数の管理

## 手順

### 1. compose.yaml の作成

```yaml
services:
  app:
    build: .
    ports:
      - "3000:3000"
    volumes:
      - .:/app
      - /app/node_modules
      - /app/.next
    env_file:
      - .env.local
    environment:
      - WATCHPACK_POLLING=true
```

`Dockerfile` はボイラープレートに含まれている。

### 2. Makefile の作成

```makefile
.PHONY: build up down restart logs ps shell clean

build: ## コンテナイメージをビルド
	docker compose build

up: ## コンテナをバックグラウンドで起動
	docker compose up -d

down: ## コンテナを停止・削除
	docker compose down

restart: ## コンテナを再起動
	docker compose restart

logs: ## コンテナのログを表示（フォロー）
	docker compose logs -f

ps: ## コンテナの稼働状況を表示
	docker compose ps

shell: ## app コンテナにシェルで接続
	docker compose exec app sh

clean: ## コンテナ・ボリュームを完全削除
	docker compose down -v --rmi local

help: ## コマンド一覧を表示
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-12s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help
```

### 3. 環境変数の管理

`.env.example` を作成し、必要な環境変数のテンプレートを用意する：

```bash
cp .env.local .env.example
# .env.example から実際の値を削除し、プレースホルダに置き換える
```

`.env.example` はリポジトリにコミットする。`.env.local` は `.gitignore` で除外されている。

### 4. 起動

```bash
make build
make up
make logs  # ログを確認
```

## CLAUDE.md への追記事項

```markdown
## Docker

- `make help` でコマンド一覧を確認できる
- 開発は `make up` でコンテナを起動し、`make logs` でログを確認する
```
