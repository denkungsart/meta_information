module MetaInformation
  class Content < ActiveRecord::Base
    self.inheritance_column = nil
    self.table_name = "meta_informations"

    unless connection.native_database_types.include?(:json) || connection.native_database_types.include?(:jsonb)
      serialize(:data, JSON)
    end

    belongs_to :owner, polymorphic: true, inverse_of: :meta_informations
  end
end
