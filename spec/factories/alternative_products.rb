FactoryBot.define do
  factory :alternative_product do
    original_product { nil }
    name { "MyString" }
    category { "MyString" }
    description { "MyText" }
    co2_emissions_kg { "9.99" }
    improvement_percentage { "9.99" }
    image_url { "MyString" }
  end
end
