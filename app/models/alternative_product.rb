class AlternativeProduct < ApplicationRecord
  belongs_to :product

  validates :name, presence: true
  validates :category, presence: true
  validates :co2_emissions_kg, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :improvement_percentage, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 100 }

  scope :by_improvement, -> { order(:improvement_percentage) }
  scope :significant_improvement, -> { where('improvement_percentage > ?', 20) }

  def carbon_savings
    original_co2 = product.life_cycle_assessment&.co2_emissions_kg || 0
    original_co2 - co2_emissions_kg
  end

  def carbon_savings_percentage
    original_co2 = product.life_cycle_assessment&.co2_emissions_kg || 0
    return 0 if original_co2.zero?
    
    ((original_co2 - co2_emissions_kg) / original_co2 * 100).round(2)
  end
end
