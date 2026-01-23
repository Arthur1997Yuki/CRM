module Agents
  # このクラスは「DomainオブジェクトとActiveRecordの相互変換」を担当します。
  # Domainはビジネスロジック寄り、ActiveRecordはDB永続化寄りなので、
  # ここで両者の責務を分けるのが目的です。
  class AgentMapper
    # ActiveRecord(Agent) -> Domain(Agents::Agent) への変換
    def self.to_domain(record)
      company = CompanyInfo.new(
        record.company_name,
        record.company_address,
        record.company_phone_number
      )

      contact = ContactPerson.new(
        record.contact_first_name,
        record.contact_last_name,
        record.contact_email,
        record.contact_phone_number
      )

      status = Status.new(record.status)
      rank = Rank.new(record.rank)

      Agent.new(record.name, company, contact, status, rank)
    end

    # Domain(Agents::Agent) -> ActiveRecord(Agent) への変換
    def self.to_record(domain)
      # ActiveRecordのクラスはトップレベルの Agent なので ::Agent で明示します。
      ::Agent.new(
        name: domain.name,
        company_name: domain.company_info.name,
        company_address: domain.company_info.address,
        company_phone_number: domain.company_info.phone_number,
        contact_first_name: domain.contact_person.first_name,
        contact_last_name: domain.contact_person.last_name,
        contact_email: domain.contact_person.email,
        contact_phone_number: domain.contact_person.phone_number,
        status: domain.status.status,
        rank: domain.rank.tier
      )
    end
  end
end
