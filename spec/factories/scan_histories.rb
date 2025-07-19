FactoryBot.define do
  factory :scan_history do
    product { nil }
    scanned_at { "2025-07-19 11:02:24" }
    user_ip { "MyString" }
    user_agent { "MyText" }
  end
end
