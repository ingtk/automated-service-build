# Supabase レシピ

## なぜ必要か

Supabase はオープンソースの Firebase 代替で、PostgreSQL データベース、認証、リアルタイム機能を提供する。ローカル開発環境を Docker で動かせるため、外部サービスへの依存なしに開発できる。

## 何をするか

- Supabase CLI のセットアップ
- ローカル開発環境の構築
- マイグレーション管理
- TypeScript 型の自動生成
- Next.js からの接続設定

## 手順

### 1. Supabase CLI のインストール

```bash
brew install supabase/tap/supabase
```

### 2. プロジェクトの初期化

```bash
supabase init
```

`supabase/config.toml` が生成される。

### 3. ローカル開発環境の起動

```bash
supabase start
```

起動後に表示される `API URL` と `anon key` を `.env.local` に設定する。

```
NEXT_PUBLIC_SUPABASE_URL=http://127.0.0.1:54321
NEXT_PUBLIC_SUPABASE_ANON_KEY=<表示された anon key>
```

### 4. マイグレーションの作成

```bash
supabase migration new <migration_name>
```

`supabase/migrations/` に SQL ファイルが生成される。SQL を記述した後：

```bash
supabase db reset
```

### 5. TypeScript 型の生成

```bash
supabase gen types typescript --local > src/lib/supabase/database.types.ts
```

### 6. Supabase クライアントの作成

`src/lib/supabase/client.ts` を作成する：

```typescript
import type { Database } from "./database.types"
import { createClient } from "@supabase/supabase-js"

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL ?? ""
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ?? ""

export const supabase = createClient<Database>(supabaseUrl, supabaseAnonKey)
```

### 7. パッケージの追加

```bash
pnpm add @supabase/supabase-js
```

## CLAUDE.md への追記事項

完了前チェックに以下を追加する：

```markdown
## Supabase

- マイグレーションを変更した場合は `supabase db reset` でローカル DB をリセットすること
- スキーマを変更した場合は `supabase gen types typescript --local > src/lib/supabase/database.types.ts` で型を再生成すること
```
