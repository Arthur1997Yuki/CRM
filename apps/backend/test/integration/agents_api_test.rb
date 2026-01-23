require "test_helper"

# このテストはAPIのレスポンス形が崩れていないかを確認する雛形です。
# 実際の要件が固まったら、必須項目やエラーハンドリングの検証を追加します。
class AgentsApiTest < ActionDispatch::IntegrationTest
  # テスト用の1件データを事前に作成します。
  def setup
    @agent = Agent.create!(
      name: "テスト代理店",
      company_name: "テスト株式会社",
      company_address: "東京都千代田区1-1",
      company_phone_number: "03-1234-5678",
      contact_first_name: "太郎",
      contact_last_name: "山田",
      contact_email: "taro@example.com",
      contact_phone_number: "090-1111-2222",
      status: "active",
      rank: "A"
    )
  end

  test "GET /agents returns domain-shaped payload" do
    # 一覧APIのレスポンスがDomain構造になっていることを確認します。
    get agents_url

    assert_response :success

    body = JSON.parse(response.body)
    assert_equal 1, body.length
    assert_equal "テスト代理店", body.first["name"]
    assert_equal "テスト株式会社", body.first["company_info"]["name"]
  end

  test "GET /agents/:id returns domain-shaped payload" do
    # 詳細APIのレスポンスがDomain構造になっていることを確認します。
    get agent_url(@agent)

    assert_response :success

    body = JSON.parse(response.body)
    assert_equal "テスト代理店", body["name"]
    assert_equal "太郎", body["contact_person"]["first_name"]
  end

  test "GET /agents/:id returns not found error when missing" do
    # 存在しないIDにアクセスしたとき、JSONのエラー形式になることを確認します。
    get agent_url(999_999)

    assert_response :not_found

    body = JSON.parse(response.body)
    assert_equal "not_found", body["error"]["code"]
  end

  test "POST /agents returns validation error for invalid payload" do
    # 必須項目が欠けている場合に422を返すことを確認します。
    post agents_url, params: { agent: { name: "" } }

    assert_response :unprocessable_entity

    body = JSON.parse(response.body)
    assert_equal "validation_error", body["error"]["code"]
    assert body["error"]["details"].key?("name")
    assert body["error"]["details"].key?("company_name")
  end
end
