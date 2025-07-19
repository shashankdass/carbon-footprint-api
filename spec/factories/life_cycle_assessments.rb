FactoryBot.define do
  factory :life_cycle_assessment do
    product { nil }
    co2_emissions_kg { "9.99" }
    water_use_liters { "9.99" }
    land_use_m2 { "9.99" }
    waste_generated_kg { "9.99" }
    global_warming_potential { "9.99" }
    eutrophication_potential { "9.99" }
    acidification_potential { "9.99" }
    human_toxicity_index { "9.99" }
    raw_material_data { "" }
    manufacturing_data { "" }
    distribution_data { "" }
    use_phase_data { "" }
    end_of_life_data { "" }
    assumptions { "" }
    conclusion { "" }
  end
end
