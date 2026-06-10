class AddHiddenToEvents < ActiveRecord::Migration[8.1]
  def change
    add_column :events, :hidden, :boolean, null: false, default: false
  end
end
