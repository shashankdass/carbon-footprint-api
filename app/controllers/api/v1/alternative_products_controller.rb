class Api::V1::AlternativeProductsController < ApplicationController
  def index
    product_id = params[:product_id]
    
    if product_id
      product = Product.find(product_id)
      @alternatives = product.alternative_products.by_improvement
    else
      @alternatives = AlternativeProduct.includes(:product).by_improvement
    end
    
    render json: {
      alternatives: @alternatives.map { |alt| alternative_response(alt) }
    }
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Product not found' }, status: :not_found
  end

  def by_category
    category = params[:category]
    @alternatives = AlternativeProduct.includes(:product)
                                     .where(category: category)
                                     .significant_improvement
                                     .by_improvement
                                     .limit(10)
    
    render json: {
      alternatives: @alternatives.map { |alt| alternative_response(alt) }
    }
  end

  def best_alternatives
    limit = params[:limit] || 5
    @alternatives = AlternativeProduct.includes(:product)
                                     .significant_improvement
                                     .by_improvement
                                     .limit(limit)
    
    render json: {
      best_alternatives: @alternatives.map { |alt| alternative_response(alt) }
    }
  end

  private

  def alternative_response(alternative)
    {
      id: alternative.id,
      name: alternative.name,
      category: alternative.category,
      description: alternative.description,
      co2_emissions_kg: alternative.co2_emissions_kg,
      improvement_percentage: alternative.improvement_percentage,
      carbon_savings: alternative.carbon_savings,
      carbon_savings_percentage: alternative.carbon_savings_percentage,
      image_url: alternative.image_url,
      original_product: {
        id: alternative.product.id,
        name: alternative.product.name,
        category: alternative.product.category,
        carbon_footprint: alternative.product.carbon_footprint
      },
      created_at: alternative.created_at
    }
  end
end
