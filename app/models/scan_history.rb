class ScanHistory < ApplicationRecord
  belongs_to :product

  validates :user_ip, presence: true

  scope :recent, -> { order(scanned_at: :desc) }
  scope :by_date, ->(date) { where(scanned_at: date.beginning_of_day..date.end_of_day) }
  scope :by_product, ->(product_id) { where(product_id: product_id) }

  before_create :set_scanned_at

  private

  def set_scanned_at
    self.scanned_at ||= Time.current
  end
end
