class AddSessionIdToAdmins < ActiveRecord::Migration[7.2]
  def change
    add_column :admins, :sessionId, :string
  end
end
