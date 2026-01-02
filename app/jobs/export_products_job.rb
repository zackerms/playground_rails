require "csv"

class ExportProductsJob < ApplicationJob
  queue_as :default

  def perform
    CSV.open("tmp/products", "w") do |csv|
      Product.all.each do |product|
        csv << [
          product.id,
          product.name
        ]
      end
    end
  end
end
