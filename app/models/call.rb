class Call < ApplicationRecord
  validates :to_number, presence: true
end
