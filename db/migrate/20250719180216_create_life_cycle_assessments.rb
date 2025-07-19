class CreateLifeCycleAssessments < ActiveRecord::Migration[8.0]
  def change
    create_table :life_cycle_assessments do |t|
      t.references :product, null: false, foreign_key: true
      t.decimal :co2_emissions_kg
      t.decimal :water_use_liters
      t.decimal :land_use_m2
      t.decimal :waste_generated_kg
      t.decimal :global_warming_potential
      t.decimal :eutrophication_potential
      t.decimal :acidification_potential
      t.decimal :human_toxicity_index
      t.jsonb :raw_material_data
      t.jsonb :manufacturing_data
      t.jsonb :distribution_data
      t.jsonb :use_phase_data
      t.jsonb :end_of_life_data
      t.jsonb :assumptions
      t.jsonb :conclusion

      t.timestamps
    end
  end
end
