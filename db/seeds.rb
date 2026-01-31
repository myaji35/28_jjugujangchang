# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Starting seed data..."

# Users
puts "Creating users..."
user1 = User.find_or_create_by!(email: "test@example.com") do |u|
  u.name = "테스트 유저"
  u.password = "password123"
  u.phone = "010-1234-5678"
  u.address = "서울특별시 강남구 테헤란로 123"
  u.point = 1000
end

user2 = User.find_or_create_by!(email: "admin@jjugujangchang.com") do |u|
  u.name = "관리자"
  u.password = "admin123"
  u.phone = "010-9999-9999"
  u.address = "서울특별시 종로구 세종대로 1"
  u.point = 10000
end

puts "✅ Created #{User.count} users"

# Products
puts "Creating products..."
product1 = Product.find_or_create_by!(slug: "jjukumi-300g-mild") do |p|
  p.name = "주구장창 쭈꾸미 300g (순한맛)"
  p.description = "1인 가구를 위한 딱 맞는 300g 쭈꾸미! 중독성 있는 맛으로 주구장창 생각납니다."
  p.price = 12000
  p.weight = 300
  p.stock_quantity = 100
  p.spicy_level = "mild"
end

product2 = Product.find_or_create_by!(slug: "jjukumi-300g-medium") do |p|
  p.name = "주구장창 쭈꾸미 300g (중간맛)"
  p.description = "적당한 매콤함이 일품! 혼술족을 위한 최고의 안주입니다."
  p.price = 12000
  p.weight = 300
  p.stock_quantity = 100
  p.spicy_level = "medium"
end

product3 = Product.find_or_create_by!(slug: "jjukumi-300g-hot") do |p|
  p.name = "주구장창 쭈꾸미 300g (매운맛)"
  p.description = "매운맛 좋아하는 분들을 위한 불닭 쭈꾸미! 중독성 MAX!"
  p.price = 12000
  p.weight = 300
  p.stock_quantity = 100
  p.spicy_level = "hot"
end

puts "✅ Created #{Product.count} products"

# Subscriptions
puts "Creating subscriptions..."
Subscription.find_or_create_by!(user: user1, product: product2) do |s|
  s.interval = 2
  s.next_billing_date = 2.weeks.from_now.to_date
  s.active = true
end

puts "✅ Created #{Subscription.count} subscriptions"

# Stores
puts "Creating stores..."
store1 = Store.find_or_create_by!(name: "주구장창 강남본점") do |s|
  s.address = "서울특별시 강남구 강남대로 123"
  s.latitude = 37.4979
  s.longitude = 127.0276
  s.phone = "02-1234-5678"
  s.menu_info = "쭈꾸미볶음, 낙지볶음, 해물파전"
  s.rating = 4.5
  s.review_count = 128
  s.business_hours = "매일 11:00-22:00"
  s.reservation_available = true
end

store2 = Store.find_or_create_by!(name: "맛있는 쭈꾸미 신촌점") do |s|
  s.address = "서울특별시 서대문구 신촌로 456"
  s.latitude = 37.5563
  s.longitude = 126.9356
  s.phone = "02-9876-5432"
  s.menu_info = "쭈꾸미볶음, 쭈삼겹, 쭈꾸미전골"
  s.rating = 4.3
  s.review_count = 89
  s.business_hours = "월-토 12:00-23:00, 일요일 휴무"
  s.reservation_available = true
end

store3 = Store.find_or_create_by!(name: "쭈꾸미 명가 홍대점") do |s|
  s.address = "서울특별시 마포구 홍익로 789"
  s.latitude = 37.5511
  s.longitude = 126.9227
  s.phone = "02-5555-6666"
  s.menu_info = "쭈꾸미볶음, 낙곱새, 쭈꾸미주먹밥"
  s.rating = 4.7
  s.review_count = 256
  s.business_hours = "매일 16:00-02:00"
  s.reservation_available = true
end

puts "✅ Created #{Store.count} stores"

# Reservations
puts "Creating reservations..."
Reservation.find_or_create_by!(user: user1, store: store1, reserved_at: 1.day.from_now.change(hour: 19)) do |r|
  r.party_size = 2
  r.status = :pending
  r.special_request = "창가 자리로 부탁드립니다"
end

puts "✅ Created #{Reservation.count} reservations"

# Reviews
puts "Creating reviews..."
Review.find_or_create_by!(user: user1, product: product2) do |r|
  r.rating = 5
  r.content = "너무 맛있어요! 매운맛이 딱 적당하고 양도 1인 기준으로 딱 맞습니다. 정기구독 신청했어요!"
  r.verified_purchase = true
end

Review.find_or_create_by!(user: user2, product: product1) do |r|
  r.rating = 4
  r.content = "순한맛이라고 해서 걱정했는데 맛이 괜찮네요. 다음엔 중간맛 도전!"
  r.verified_purchase = true
end

puts "✅ Created #{Review.count} reviews"

# Orders
puts "Creating orders..."
order1 = Order.find_or_create_by!(user: user1, total_price: 24000) do |o|
  o.status = :delivered
  o.payment_method = "card"
  o.tracking_number = "CJ123456789"
  o.shipped_at = 3.days.ago
  o.delivered_at = 1.day.ago
end

OrderItem.find_or_create_by!(order: order1, product: product2) do |oi|
  oi.quantity = 2
  oi.unit_price = product2.price
end

puts "✅ Created #{Order.count} orders with #{OrderItem.count} order items"

puts "🎉 Seed data completed successfully!"
puts "📊 Summary:"
puts "  - Users: #{User.count}"
puts "  - Products: #{Product.count}"
puts "  - Subscriptions: #{Subscription.count}"
puts "  - Stores: #{Store.count}"
puts "  - Reservations: #{Reservation.count}"
puts "  - Reviews: #{Review.count}"
puts "  - Orders: #{Order.count}"
puts "  - OrderItems: #{OrderItem.count}"
