class Pet < ApplicationRecord
  belongs_to :owner
  has_many :appointments

  SPECIES = %w[dog cat rabbit bird reptile other].freeze

  # Validations
  validates :name, presence: true
  validates :species, presence: true, inclusion: { in: SPECIES }
  validates :date_of_birth, presence: true
  validates :weight, presence: true, numericality: { greater_than: 0 }
  validate :date_of_birth_cannot_be_in_the_future

  # Scopes
  scope :by_species, ->(species) { where(species: species.downcase) }

  # Callbacks
  before_save :capitalize_name

  private

  def capitalize_name
    self.name = name.capitalize if name.present?
  end

  def date_of_birth_cannot_be_in_the_future
    if date_of_birth.present? && date_of_birth > Date.today
      errors.add(:date_of_birth, "cannot be in the future")
    end
  end
end