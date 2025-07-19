class Product < ApplicationRecord
  has_one :life_cycle_assessment, dependent: :destroy
  has_many :alternative_products, dependent: :destroy
  has_many :scan_histories, dependent: :destroy

  validates :name, presence: true
  validates :category, presence: true
  validates :barcode, uniqueness: true, allow_blank: true

  scope :by_category, ->(category) { where(category: category) }
  scope :with_life_cycle_assessment, -> { includes(:life_cycle_assessment) }

  def carbon_footprint
    life_cycle_assessment&.co2_emissions_kg || 0
  end

  def total_environmental_impact
    return {} unless life_cycle_assessment

    {
      co2_emissions_kg: life_cycle_assessment.co2_emissions_kg,
      water_use_liters: life_cycle_assessment.water_use_liters,
      land_use_m2: life_cycle_assessment.land_use_m2,
      waste_generated_kg: life_cycle_assessment.waste_generated_kg
    }
  end

  def better_alternatives
    alternative_products.order(:improvement_percentage)
  end

  def best_alternative
    alternative_products.order(:improvement_percentage).first
  end
end
