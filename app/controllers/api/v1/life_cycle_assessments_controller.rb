class Api::V1::LifeCycleAssessmentsController < ApplicationController
  before_action :set_life_cycle_assessment, only: [:show]

  def show
    render json: {
      life_cycle_assessment: @life_cycle_assessment.to_lca_report,
      product: {
        id: @life_cycle_assessment.product.id,
        name: @life_cycle_assessment.product.name,
        category: @life_cycle_assessment.product.category
      }
    }
  end

  def by_product
    product = Product.find(params[:product_id])
    life_cycle_assessment = product.life_cycle_assessment
    
    if life_cycle_assessment
      render json: {
        life_cycle_assessment: life_cycle_assessment.to_lca_report,
        product: {
          id: product.id,
          name: product.name,
          category: product.category
        }
      }
    else
      render json: { error: 'Life cycle assessment not found for this product' }, status: :not_found
    end
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Product not found' }, status: :not_found
  end

  private

  def set_life_cycle_assessment
    @life_cycle_assessment = LifeCycleAssessment.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Life cycle assessment not found' }, status: :not_found
  end
end
