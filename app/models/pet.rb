class Pet < ApplicationRecord
  belongs_to :owner
  has_many :appointments, dependent: :destroy

  has_one_attached :photo

  SPECIES = %w[dog cat rabbit bird reptile other].freeze

  before_save :capitalize_name
  validates :name, presence: true
  validates :species,
            presence: true,
            inclusion: { in: SPECIES, message: "must be one of: #{SPECIES.join(', ')}" }
  validates :date_of_birth, presence: true
  validates :weight,
            presence: true,
            numericality: { greater_than: 0 }

  validate :date_of_birth_cannot_be_in_the_future
  validate :acceptable_photo

  scope :by_species, ->(species) { where(species: species.to_s.downcase) }

  private

  def capitalize_name
    self.name = name.to_s.strip.capitalize if name.present?
  end

  def date_of_birth_cannot_be_in_the_future
    return if date_of_birth.blank?
    if date_of_birth > Date.current
      errors.add(:date_of_birth, "cannot be in the future")
    end
  end
  def acceptable_photo
    return unless photo.attached?

    acceptable_types = %w[image/jpeg image/png image/webp]
    unless acceptable_types.include?(photo.blob.content_type)
      errors.add(:photo, "must be a JPEG, PNG, or WebP image")
    end

    if photo.blob.byte_size > 5.megabytes
      errors.add(:photo, "is too large (max 5 MB)")
    end
  end
end
