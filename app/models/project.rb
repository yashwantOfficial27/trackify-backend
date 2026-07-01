class Project < ApplicationRecord
    validates :name, presence: true, uniqueness: { case_sensitive: false }, on: :create
    validates :description, length: { maximum: 500 }

    has_many :tasks

    scope :active, -> { where(trans_flag: "A") }
end
