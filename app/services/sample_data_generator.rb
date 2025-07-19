class SampleDataGenerator
  def self.generate
    new.generate
  end

  def generate
    create_products_with_lca
    create_alternative_products
    puts "Sample data generated successfully!"
  end

  private

  def create_products_with_lca
    products_data = [
      {
        name: "Bamboo Toothbrush",
        category: "Personal Care",
        barcode: "1234567890123",
        description: "Eco-friendly bamboo toothbrush with nylon bristles",
        image_url: "https://images.unsplash.com/photo-1559591935-c7cc5c7f1b8a?w=400",
        lca_data: bamboo_toothbrush_lca
      },
      {
        name: "Plastic Water Bottle",
        category: "Beverages",
        barcode: "1234567890124",
        description: "Single-use plastic water bottle, 500ml",
        image_url: "https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400",
        lca_data: plastic_bottle_lca
      },
      {
        name: "Organic Cotton T-Shirt",
        category: "Clothing",
        barcode: "1234567890125",
        description: "100% organic cotton t-shirt, made in India",
        image_url: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400",
        lca_data: cotton_tshirt_lca
      },
      {
        name: "Aluminum Coffee Cup",
        category: "Food & Beverage",
        barcode: "1234567890126",
        description: "Reusable aluminum coffee cup with lid",
        image_url: "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400",
        lca_data: aluminum_cup_lca
      },
      {
        name: "LED Light Bulb",
        category: "Electronics",
        barcode: "1234567890127",
        description: "Energy-efficient LED light bulb, 9W equivalent to 60W",
        image_url: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400",
        lca_data: led_bulb_lca
      }
    ]

    products_data.each do |product_data|
      product = Product.create!(
        name: product_data[:name],
        category: product_data[:category],
        barcode: product_data[:barcode],
        description: product_data[:description],
        image_url: product_data[:image_url]
      )

      LifeCycleAssessment.create!(
        product: product,
        co2_emissions_kg: product_data[:lca_data][:co2_emissions_kg],
        water_use_liters: product_data[:lca_data][:water_use_liters],
        land_use_m2: product_data[:lca_data][:land_use_m2],
        waste_generated_kg: product_data[:lca_data][:waste_generated_kg],
        global_warming_potential: product_data[:lca_data][:global_warming_potential],
        eutrophication_potential: product_data[:lca_data][:eutrophication_potential],
        acidification_potential: product_data[:lca_data][:acidification_potential],
        human_toxicity_index: product_data[:lca_data][:human_toxicity_index],
        raw_material_data: product_data[:lca_data][:raw_material_data],
        manufacturing_data: product_data[:lca_data][:manufacturing_data],
        distribution_data: product_data[:lca_data][:distribution_data],
        use_phase_data: product_data[:lca_data][:use_phase_data],
        end_of_life_data: product_data[:lca_data][:end_of_life_data],
        assumptions: product_data[:lca_data][:assumptions],
        conclusion: product_data[:lca_data][:conclusion]
      )
    end
  end

  def create_alternative_products
    # Bamboo toothbrush alternatives
    bamboo_brush = Product.find_by(name: "Bamboo Toothbrush")
    AlternativeProduct.create!(
      product: bamboo_brush,
      name: "Bamboo Toothbrush with Bio-based Bristles",
      category: "Personal Care",
      description: "Bamboo toothbrush with plant-based bristles, fully compostable",
      co2_emissions_kg: 1.2,
      improvement_percentage: 25.5,
      image_url: "https://images.unsplash.com/photo-1559591935-c7cc5c7f1b8a?w=400"
    )

    # Plastic bottle alternatives
    plastic_bottle = Product.find_by(name: "Plastic Water Bottle")
    AlternativeProduct.create!(
      product: plastic_bottle,
      name: "Stainless Steel Water Bottle",
      category: "Beverages",
      description: "Reusable stainless steel water bottle, 500ml capacity",
      co2_emissions_kg: 0.8,
      improvement_percentage: 60.0,
      image_url: "https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400"
    )

    AlternativeProduct.create!(
      product: plastic_bottle,
      name: "Glass Water Bottle",
      category: "Beverages",
      description: "Reusable glass water bottle with protective sleeve",
      co2_emissions_kg: 1.1,
      improvement_percentage: 45.0,
      image_url: "https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400"
    )

    # Cotton t-shirt alternatives
    cotton_tshirt = Product.find_by(name: "Organic Cotton T-Shirt")
    AlternativeProduct.create!(
      product: cotton_tshirt,
      name: "Hemp T-Shirt",
      category: "Clothing",
      description: "100% hemp fabric t-shirt, requires less water and pesticides",
      co2_emissions_kg: 2.1,
      improvement_percentage: 30.0,
      image_url: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400"
    )

    # Coffee cup alternatives
    aluminum_cup = Product.find_by(name: "Aluminum Coffee Cup")
    AlternativeProduct.create!(
      product: aluminum_cup,
      name: "Ceramic Coffee Mug",
      category: "Food & Beverage",
      description: "Traditional ceramic coffee mug, locally made",
      co2_emissions_kg: 0.4,
      improvement_percentage: 33.3,
      image_url: "https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=400"
    )
  end

  def bamboo_toothbrush_lca
    {
      co2_emissions_kg: 1.61,
      water_use_liters: 96.5,
      land_use_m2: 0.02,
      waste_generated_kg: 0.02,
      global_warming_potential: 1.61,
      eutrophication_potential: 0.002,
      acidification_potential: 0.004,
      human_toxicity_index: 0.05,
      raw_material_data: {
        description: "Harvesting bamboo and extracting bristles (usually nylon).",
        materials: [
          { name: "Bamboo", quantity: "50 g", source: "Sustainably harvested, China" },
          { name: "Nylon-6", quantity: "5 g", source: "Petrochemical-based, Germany" }
        ],
        impacts: {
          CO2_emissions_kg: 0.3,
          water_use_liters: 5.0,
          land_use_m2: 0.02
        }
      },
      manufacturing_data: {
        description: "Shaping bamboo handle, attaching bristles, packaging.",
        location: "China",
        energy_use_kWh: 0.2,
        impacts: {
          CO2_emissions_kg: 0.15,
          water_use_liters: 1.5,
          waste_kg: 0.02
        }
      },
      distribution_data: {
        description: "Shipping from China to international markets (air & sea freight).",
        average_distance_km: 12000,
        transport_modes: ["Sea (80%)", "Air (20%)"],
        impacts: {
          CO2_emissions_kg: 1.1,
          fuel_use_liters: 0.3
        }
      },
      use_phase_data: {
        description: "Used twice daily with water over 3 months.",
        user_location: "US",
        impacts: {
          water_use_liters: 90.0,
          CO2_emissions_kg: 0.05
        }
      },
      end_of_life_data: {
        description: "Handle composted, bristles removed and landfilled.",
        disposal_methods: {
          handle: "Composting",
          bristles: "Landfill"
        },
        impacts: {
          CO2_emissions_kg: 0.01,
          methane_emissions_kg: 0.002
        }
      },
      assumptions: {
        data_quality: "Medium",
        allocation_method: "Mass-based",
        limitations: [
          "Use phase water usage is estimated",
          "No secondary packaging considered",
          "Transport distances are averaged"
        ]
      },
      conclusion: {
        summary: "The bamboo toothbrush has a relatively low carbon footprint compared to plastic alternatives. Distribution and user water use are the highest contributors.",
        recommendations: [
          "Encourage sea freight over air",
          "Educate users on water conservation during brushing",
          "Explore bio-based or recyclable bristles"
        ]
      }
    }
  end

  def plastic_bottle_lca
    {
      co2_emissions_kg: 2.0,
      water_use_liters: 150.0,
      land_use_m2: 0.01,
      waste_generated_kg: 0.025,
      global_warming_potential: 2.0,
      eutrophication_potential: 0.003,
      acidification_potential: 0.006,
      human_toxicity_index: 0.08,
      raw_material_data: {
        description: "Extraction and processing of petroleum for PET plastic.",
        materials: [
          { name: "PET Plastic", quantity: "25 g", source: "Petroleum-based, Global" }
        ],
        impacts: {
          CO2_emissions_kg: 0.8,
          water_use_liters: 50.0,
          land_use_m2: 0.01
        }
      },
      manufacturing_data: {
        description: "Injection molding and bottle formation.",
        location: "Global",
        energy_use_kWh: 0.5,
        impacts: {
          CO2_emissions_kg: 0.4,
          water_use_liters: 20.0,
          waste_kg: 0.025
        }
      },
      distribution_data: {
        description: "Local and regional distribution by truck.",
        average_distance_km: 500,
        transport_modes: ["Truck (100%)"],
        impacts: {
          CO2_emissions_kg: 0.3,
          fuel_use_liters: 0.1
        }
      },
      use_phase_data: {
        description: "Single use, then disposal.",
        user_location: "Global",
        impacts: {
          water_use_liters: 0.5,
          CO2_emissions_kg: 0.0
        }
      },
      end_of_life_data: {
        description: "Mostly landfilled, some recycling.",
        disposal_methods: {
          primary: "Landfill (70%)",
          secondary: "Recycling (30%)"
        },
        impacts: {
          CO2_emissions_kg: 0.5,
          methane_emissions_kg: 0.01
        }
      },
      assumptions: {
        data_quality: "High",
        allocation_method: "Mass-based",
        limitations: [
          "Recycling rates vary by region",
          "Transport distances are averaged"
        ]
      },
      conclusion: {
        summary: "Single-use plastic bottles have significant environmental impact, primarily from production and disposal.",
        recommendations: [
          "Use reusable bottles",
          "Improve recycling infrastructure",
          "Consider bio-based plastics"
        ]
      }
    }
  end

  def cotton_tshirt_lca
    {
      co2_emissions_kg: 3.0,
      water_use_liters: 2500.0,
      land_use_m2: 0.5,
      waste_generated_kg: 0.1,
      global_warming_potential: 3.0,
      eutrophication_potential: 0.005,
      acidification_potential: 0.008,
      human_toxicity_index: 0.12,
      raw_material_data: {
        description: "Organic cotton farming and harvesting.",
        materials: [
          { name: "Organic Cotton", quantity: "200 g", source: "Organic farms, India" }
        ],
        impacts: {
          CO2_emissions_kg: 1.2,
          water_use_liters: 2000.0,
          land_use_m2: 0.5
        }
      },
      manufacturing_data: {
        description: "Spinning, weaving, dyeing, and sewing.",
        location: "India",
        energy_use_kWh: 2.0,
        impacts: {
          CO2_emissions_kg: 0.8,
          water_use_liters: 300.0,
          waste_kg: 0.1
        }
      },
      distribution_data: {
        description: "Shipping from India to global markets.",
        average_distance_km: 8000,
        transport_modes: ["Sea (90%)", "Truck (10%)"],
        impacts: {
          CO2_emissions_kg: 0.5,
          fuel_use_liters: 0.2
        }
      },
      use_phase_data: {
        description: "Washing and drying over 2 years.",
        user_location: "Global",
        impacts: {
          water_use_liters: 200.0,
          CO2_emissions_kg: 0.5
        }
      },
      end_of_life_data: {
        description: "Textile recycling or landfill.",
        disposal_methods: {
          primary: "Landfill (80%)",
          secondary: "Recycling (20%)"
        },
        impacts: {
          CO2_emissions_kg: 0.0,
          methane_emissions_kg: 0.02
        }
      },
      assumptions: {
        data_quality: "Medium",
        allocation_method: "Mass-based",
        limitations: [
          "Use phase varies by washing habits",
          "Organic certification reduces some impacts"
        ]
      },
      conclusion: {
        summary: "Organic cotton reduces pesticide use but still requires significant water and land resources.",
        recommendations: [
          "Extend product lifetime",
          "Use cold water washing",
          "Consider hemp or recycled materials"
        ]
      }
    }
  end

  def aluminum_cup_lca
    {
      co2_emissions_kg: 0.6,
      water_use_liters: 50.0,
      land_use_m2: 0.01,
      waste_generated_kg: 0.005,
      global_warming_potential: 0.6,
      eutrophication_potential: 0.001,
      acidification_potential: 0.002,
      human_toxicity_index: 0.03,
      raw_material_data: {
        description: "Aluminum mining and primary production.",
        materials: [
          { name: "Aluminum", quantity: "100 g", source: "Bauxite mining, Global" }
        ],
        impacts: {
          CO2_emissions_kg: 0.3,
          water_use_liters: 30.0,
          land_use_m2: 0.01
        }
      },
      manufacturing_data: {
        description: "Cup forming and finishing.",
        location: "Global",
        energy_use_kWh: 0.3,
        impacts: {
          CO2_emissions_kg: 0.2,
          water_use_liters: 15.0,
          waste_kg: 0.005
        }
      },
      distribution_data: {
        description: "Regional distribution.",
        average_distance_km: 1000,
        transport_modes: ["Truck (100%)"],
        impacts: {
          CO2_emissions_kg: 0.1,
          fuel_use_liters: 0.05
        }
      },
      use_phase_data: {
        description: "Reusable over 5 years.",
        user_location: "Global",
        impacts: {
          water_use_liters: 5.0,
          CO2_emissions_kg: 0.0
        }
      },
      end_of_life_data: {
        description: "Highly recyclable aluminum.",
        disposal_methods: {
          primary: "Recycling (95%)",
          secondary: "Landfill (5%)"
        },
        impacts: {
          CO2_emissions_kg: 0.0,
          methane_emissions_kg: 0.0
        }
      },
      assumptions: {
        data_quality: "High",
        allocation_method: "Mass-based",
        limitations: [
          "Recycling rates vary by region",
          "Use phase assumes proper care"
        ]
      },
      conclusion: {
        summary: "Aluminum cups have low environmental impact due to high recyclability and long lifespan.",
        recommendations: [
          "Ensure proper recycling",
          "Extend use phase",
          "Consider local production"
        ]
      }
    }
  end

  def led_bulb_lca
    {
      co2_emissions_kg: 0.8,
      water_use_liters: 30.0,
      land_use_m2: 0.005,
      waste_generated_kg: 0.01,
      global_warming_potential: 0.8,
      eutrophication_potential: 0.001,
      acidification_potential: 0.002,
      human_toxicity_index: 0.04,
      raw_material_data: {
        description: "Rare earth elements and semiconductor materials.",
        materials: [
          { name: "Rare Earth Elements", quantity: "5 g", source: "Mining, China" },
          { name: "Semiconductors", quantity: "10 g", source: "Manufacturing, Global" }
        ],
        impacts: {
          CO2_emissions_kg: 0.4,
          water_use_liters: 20.0,
          land_use_m2: 0.005
        }
      },
      manufacturing_data: {
        description: "LED chip manufacturing and assembly.",
        location: "Global",
        energy_use_kWh: 0.4,
        impacts: {
          CO2_emissions_kg: 0.3,
          water_use_liters: 8.0,
          waste_kg: 0.01
        }
      },
      distribution_data: {
        description: "Global distribution network.",
        average_distance_km: 5000,
        transport_modes: ["Sea (70%)", "Truck (30%)"],
        impacts: {
          CO2_emissions_kg: 0.1,
          fuel_use_liters: 0.03
        }
      },
      use_phase_data: {
        description: "Energy-efficient operation over 25,000 hours.",
        user_location: "Global",
        impacts: {
          water_use_liters: 2.0,
          CO2_emissions_kg: 0.0
        }
      },
      end_of_life_data: {
        description: "Electronic waste recycling.",
        disposal_methods: {
          primary: "E-waste recycling (80%)",
          secondary: "Landfill (20%)"
        },
        impacts: {
          CO2_emissions_kg: 0.0,
          methane_emissions_kg: 0.001
        }
      },
      assumptions: {
        data_quality: "Medium",
        allocation_method: "Mass-based",
        limitations: [
          "E-waste recycling rates vary",
          "Energy savings not included in production impact"
        ]
      },
      conclusion: {
        summary: "LED bulbs have low production impact and significant energy savings during use.",
        recommendations: [
          "Improve e-waste collection",
          "Extend product lifetime",
          "Use renewable energy in manufacturing"
        ]
      }
    }
  end
end 