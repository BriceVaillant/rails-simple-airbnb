
puts "Cleaning database..."
Flat.destroy_all


puts "Creating flats..."
10.times do

  p Flat.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    description: Faker::Markdown.emphasis,
    price_per_night: Faker::Number.within(range: 20..200),
    number_of_guests: Faker::Number.within(range: 1..7)
  )

end

# 3. Display a message 🎉
puts "Finished! Created #{Flat.count} flats."
