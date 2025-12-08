class AddDetailsToAppointments < ActiveRecord::Migration[7.1]
  def change
    add_column :appointments, :description, :text
    add_column :appointments, :client_name, :string
    add_column :appointments, :client_email, :string
    add_column :appointments, :location, :string
  end
end
