class Api::V1::ProductsController < ApplicationController
  before_action :set_product, only: [:show, :scan]

  def index
    @products = Product.includes(:life_cycle_assessment, :alternative_products)
                      .page(params[:page])
                      .per(params[:per_page] || 20)
    
    render json: {
      products: @products.map { |product| product_response(product) },
      pagination: {
        current_page: @products.current_page,
        total_pages: @products.total_pages,
        total_count: @products.total_count
      }
    }
  end

  def show
    render json: {
      product: product_response(@product),
      life_cycle_assessment: @product.life_cycle_assessment&.to_lca_report,
      alternatives: @product.alternative_products.map { |alt| alternative_response(alt) }
    }
  end

  def scan
    # Record scan history
    ScanHistory.create!(
      product: @product,
      user_ip: request.remote_ip,
      user_agent: request.user_agent
    )

    render json: {
      product: product_response(@product),
      life_cycle_assessment: @product.life_cycle_assessment&.to_lca_report,
      alternatives: @product.alternative_products.map { |alt| alternative_response(alt) },
      scan_timestamp: Time.current
    }
  end

  def search
    query = params[:q]
    category = params[:category]
    
    @products = Product.includes(:life_cycle_assessment)
    
    if query.present?
      @products = @products.where("name ILIKE ? OR description ILIKE ? OR barcode ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%")
    end
    
    if category.present?
      @products = @products.by_category(category)
    end
    
    @products = @products.limit(10)
    
    render json: {
      products: @products.map { |product| product_response(product) }
    }
  end

  private

  def set_product
    @product = Product.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Product not found' }, status: :not_found
  end

  def product_response(product)
    {
      id: product.id,
      name: product.name,
      category: product.category,
      barcode: product.barcode,
      description: product.description,
      image_url: product.image_url,
      carbon_footprint: product.carbon_footprint,
      total_environmental_impact: product.total_environmental_impact,
      created_at: product.created_at,
      updated_at: product.updated_at
    }
  end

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
      created_at: alternative.created_at
    }
  end
end
