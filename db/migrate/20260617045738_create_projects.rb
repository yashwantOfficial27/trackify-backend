class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, limit: 50, null: false
      t.text :description
      t.string :trans_flag, limit: 1

      t.timestamps
    end
  end
end
