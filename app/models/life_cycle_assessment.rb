class LifeCycleAssessment < ApplicationRecord
  belongs_to :product

  validates :co2_emissions_kg, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :water_use_liters, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :land_use_m2, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :waste_generated_kg, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def total_environmental_impacts
    {
      co2_emissions_kg: co2_emissions_kg,
      water_use_liters: water_use_liters || 0,
      land_use_m2: land_use_m2 || 0,
      waste_generated_kg: waste_generated_kg || 0
    }
  end

  def impact_categories
    {
      global_warming_potential_kg_CO2_eq: global_warming_potential || co2_emissions_kg,
      eutrophication_potential_kg_PO4_eq: eutrophication_potential || 0,
      acidification_potential_kg_SO2_eq: acidification_potential || 0,
      human_toxicity_index: human_toxicity_index || 0
    }
  end

  def lifecycle_stages
    {
      raw_material_acquisition: raw_material_data || {},
      manufacturing: manufacturing_data || {},
      distribution: distribution_data || {},
      use_phase: use_phase_data || {},
      end_of_life: end_of_life_data || {}
    }
  end

  def to_lca_report
    {
      product: {
        name: product.name,
        category: product.category,
        functional_unit: raw_material_data&.dig('functional_unit') || 'One unit',
        region: raw_material_data&.dig('region') || 'Global'
      },
      lifecycle_stages: lifecycle_stages,
      total_environmental_impacts: total_environmental_impacts,
      impact_categories: impact_categories,
      assumptions_and_limitations: assumptions || {},
      conclusion: conclusion || {}
    }
  end
end
