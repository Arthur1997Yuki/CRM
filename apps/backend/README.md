# backend

このディレクトリはRails APIバックエンドのルートです。
Gemfileやconfigなど、アプリ全体の設定と構成がここに集まります。

## 全体像

- REST APIの入口は `app/controllers` に置く
- 永続化は `app/models` (ActiveRecord) が担当する
- ビジネスロジックや概念モデルは `app/domain` に切り出す
- DomainとActiveRecordの変換は `app/domain/**/agent_mapper.rb` のようなMapperで行う

データの流れ(例):

1. コントローラがリクエストを受け取る
2. ActiveRecordがDBから読み書きする
3. Domainに変換してビジネスロジックを適用する
4. DomainをAPI向けJSONに整形して返す

## APIレスポンス仕様(Agents)

Base URL: `/agents`

返却されるJSON構造(例):

```json
{
  "name": "テスト代理店",
  "company_info": {
    "name": "テスト株式会社",
    "address": "東京都千代田区1-1",
    "phone_number": "03-1234-5678"
  },
  "contact_person": {
    "first_name": "太郎",
    "last_name": "山田",
    "email": "taro@example.com",
    "phone_number": "090-1111-2222"
  },
  "status": "active",
  "rank": "A"
}
```

## エラーレスポンス仕様

APIのエラーは次の形に統一しています。

```json
{
  "error": {
    "code": "validation_error",
    "message": "invalid request parameters",
    "details": {
      "name": ["can't be blank"],
      "company_name": ["can't be blank"]
    }
  }
}
```

代表的なエラー:

- `not_found`: 指定したIDが存在しない
- `bad_request`: 必須パラメータが欠けている
- `validation_error`: バリデーションに失敗した

## バリデーション方針(サンプル)

- `name` と `company_name` は必須
- `contact_email` はメール形式をチェック(空は許可)
- `status` は `active/inactive/pending` のいずれか(空は許可)
- `rank` は `A/B/C` のいずれか(空は許可)

## テスト雛形

APIの形が崩れていないかを確認するための簡易テストを用意しています。
必要に応じてテストケースを増やしてください。

- `test/integration/agents_api_test.rb`

## 改修手順

1. 変更対象のファイルを特定し、影響範囲を確認する
2. 必要ならマイグレーションを作成し、`bin/rails db:migrate` を実行する
3. コントローラ/モデル/ドメインの役割が崩れていないか確認する
4. `bin/rails s` で起動し、APIの動作を手元で確認する
5. 変更内容をREADMEやコメントに反映し、意図が伝わる状態にする
