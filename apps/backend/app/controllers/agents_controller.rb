# このファイルは「HTTPリクエストを受け取り、処理してレスポンスを返す」コントローラです。
# ここでは Agents に関する REST API の窓口をまとめています。
class AgentsController < ApplicationController
  # show/update/destroy ではURLにIDが来るため、事前に対象を取得します。
  before_action :set_agent, only: %i[show update destroy]

  def index
    # 全件取得するエンドポイントです。
    # 本番ではページングや検索条件を追加することが多いです。
    agents = Agent.all
    # Domainオブジェクトに変換してから、API向けのJSON構造に整形します。
    render json: agents.map { |record| domain_payload(record.to_domain) }
  end

  def show
    # 1件取得。before_action で読み込んだ @agent をそのまま返します。
    render json: domain_payload(@agent.to_domain)
  end

  def create
    # 強いパラメータ(Strong Parameters)で安全に受け取った値だけを許可します。
    agent = Agent.new(agent_params)

    if agent.save
      # 作成成功時は201 Createdを返します。
      render json: domain_payload(agent.to_domain), status: :created
    else
      # バリデーションエラーは422で返し、内容を詳細に渡します。
      render_error(
        "validation_error",
        "invalid request parameters",
        status: :unprocessable_entity,
        details: agent.errors.to_hash(true)
      )
    end
  end

  def update
    # update はバリデーション→保存までを1回で行います。
    if @agent.update(agent_params)
      render json: domain_payload(@agent.to_domain)
    else
      render_error(
        "validation_error",
        "invalid request parameters",
        status: :unprocessable_entity,
        details: @agent.errors.to_hash(true)
      )
    end
  end

  def destroy
    # destroy はDBから1件を削除します。
    @agent.destroy
    head :no_content
  end

  private

  def set_agent
    # findは見つからない場合に例外を投げ、Railsが404として返します。
    @agent = Agent.find(params[:id])
  end

  def agent_params
    # require(:agent) は "agent" キーが無いリクエストを弾きます。
    # permitで許可した項目だけがモデルに渡されます。
    params.require(:agent).permit(
      :name,
      :company_name,
      :company_address,
      :company_phone_number,
      :contact_first_name,
      :contact_last_name,
      :contact_email,
      :contact_phone_number,
      :status,
      :rank
    )
  end

  def domain_payload(domain)
    # Domainオブジェクトの構造を、APIレスポンス向けのHashに変換します。
    {
      name: domain.name,
      company_info: {
        name: domain.company_info.name,
        address: domain.company_info.address,
        phone_number: domain.company_info.phone_number
      },
      contact_person: {
        first_name: domain.contact_person.first_name,
        last_name: domain.contact_person.last_name,
        email: domain.contact_person.email,
        phone_number: domain.contact_person.phone_number
      },
      status: domain.status.status,
      rank: domain.rank.tier
    }
  end
end
