include CompanyInfo, ContactPerson, Status, Rank

class Agent
    attr_accessor :name, :company_info, :contact_person, :status, :rank

    def initialize(name : String, company_info : CompanyInfo, contact_person : ContactPerson, status : Status, rank : Rank)
        @name = name
        @company_info = company_info
        @contact_person = contact_person
        @status = status
        @rank = rank
    end
end