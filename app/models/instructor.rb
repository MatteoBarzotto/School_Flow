class Instructor < ApplicationRecord
  belongs_to :school
  has_many :courses, dependent: :restrict_with_error
  has_many :users, dependent: :nullify

  validates :name, :email, :specialty, presence: true
  validates :email, uniqueness: { scope: :school_id }, format: { with: URI::MailTo::EMAIL_REGEXP }
end
