#!/usr/bin/env ruby

require 'net/http'
require 'json'
require 'uri'

BASE_URL = 'http://localhost:3000/api/v1'

def make_request(endpoint, method = 'GET')
  uri = URI("#{BASE_URL}#{endpoint}")
  http = Net::HTTP.new(uri.host, uri.port)
  
  case method
  when 'GET'
    request = Net::HTTP::Get.new(uri)
  end
  
  response = http.request(request)
  
  if response.code == '200'
    JSON.parse(response.body)
  else
    puts "Error: #{response.code} - #{response.body}"
    nil
  end
rescue => e
  puts "Request failed: #{e.message}"
  nil
end

puts "Testing Carbon Footprint API..."
puts "=" * 50

# Test 1: Get all products
puts "\n1. Testing GET /api/v1/products"
products = make_request('/products')
if products
  puts "✓ Found #{products['products'].length} products"
  puts "  First product: #{products['products'].first['name']}"
end

# Test 2: Search products
puts "\n2. Testing GET /api/v1/products/search?q=bamboo"
search_results = make_request('/products/search?q=bamboo')
if search_results
  puts "✓ Found #{search_results['products'].length} products matching 'bamboo'"
end

# Test 3: Get specific product
puts "\n3. Testing GET /api/v1/products/1"
product = make_request('/products/1')
if product
  puts "✓ Product details retrieved"
  puts "  Name: #{product['product']['name']}"
  puts "  Carbon footprint: #{product['product']['carbon_footprint']} kg CO₂"
  puts "  Alternatives: #{product['alternatives'].length}"
end

# Test 4: Scan product
puts "\n4. Testing GET /api/v1/products/1/scan"
scan_result = make_request('/products/1/scan')
if scan_result
  puts "✓ Product scanned successfully"
  puts "  Scan timestamp: #{scan_result['scan_timestamp']}"
end

# Test 5: Get alternatives
puts "\n5. Testing GET /api/v1/alternative_products"
alternatives = make_request('/alternative_products')
if alternatives
  puts "✓ Found #{alternatives['alternatives'].length} alternative products"
end

puts "\n" + "=" * 50
puts "API testing completed!"