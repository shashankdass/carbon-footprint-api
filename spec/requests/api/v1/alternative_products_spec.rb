require 'rails_helper'

RSpec.describe "Api::V1::AlternativeProducts", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/api/v1/alternative_products/index"
      expect(response).to have_http_status(:success)
    end
  end

end
