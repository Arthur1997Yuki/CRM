module Agents
  class Agent
    attr_accessor :name, :company_info, :contact_person, :status, :rank

    def initialize(name, company_info, contact_person, status, rank)
      @name = name
      @company_info = company_info
      @contact_person = contact_person
      @status = status
      @rank = rank
    end
  end
end
