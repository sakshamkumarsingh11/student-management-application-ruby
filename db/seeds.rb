# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

student = Student.create(
    first_name: "John",
    last_name: "Doe",
    email: "john.doe@example.com"

)


20.times do |i|
    puts "Creating student #{i + 1}"
    Student.create(
        first_name: "Student#{i + 1}",
        last_name: "LastName#{i + 1}",
        email: "student#{i +1}@example.com"
        
    )
end
