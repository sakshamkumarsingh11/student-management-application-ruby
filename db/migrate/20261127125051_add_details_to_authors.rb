class AddDetailsToAuthors < ActiveRecord::Migration[8.1]
  def change
    add_column :authors, :address, :string
    add_column :authors, :contact_number, :string
    add_column :authors, :date_of_birth, :date
  end
end
