# このファイルは「Agent」という1件のデータを表すモデルを定義します。
# モデルはDBのテーブル(agents)と対応し、読み書きの窓口になります。
class Agent < ApplicationRecord
  # バリデーションは「保存してよいデータか」をチェックする仕組みです。
  # ここではサンプルとして、最低限の必須項目だけ設定しています。
  validates :name, presence: true
  validates :company_name, presence: true
  validates :contact_email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  # ステータスやランクは後で要件が固まったら、選択肢を整理して厳密化します。
  validates :status, inclusion: { in: %w[active inactive pending] }, allow_blank: true
  validates :rank, inclusion: { in: %w[A B C] }, allow_blank: true

  # Domainオブジェクトへ変換して、ビジネスロジック側で扱いやすくします。
  def to_domain
    Agents::AgentMapper.to_domain(self)
  end

  # DomainオブジェクトからActiveRecordのインスタンスを作成します。
  def self.from_domain(domain)
    Agents::AgentMapper.to_record(domain)
  end
end
