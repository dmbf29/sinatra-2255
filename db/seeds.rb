require 'faker'

puts 'Cleaning the DB...'
Restaurant.destroy_all
puts '...removed all the restaurants.'

puts 'Creating re staurants...'
30.times do
  restaurant = Restaurant.new(
    name: Faker::Restaurant.name,
    address: Faker::Address.street_address,
    rating: rand(1..5)
  )
  restaurant.save
end
puts "...created #{Restaurant.count} restaurants"
