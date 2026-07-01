class Task < ApplicationRecord
  belongs_to :project

  validates :name, presence: true, uniqueness: { case_sensitive: true }

  scope :active, -> { where(trans_flag: "A") }
end
