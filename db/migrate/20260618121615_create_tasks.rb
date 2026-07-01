class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :name, limit: 50, null: false
      t.text :description, limit: 500
      t.string :trans_flag, limit:1, default: 'Y'
      t.string :status, default: 'Pending'
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end

    add_index :tasks, :name
  end
end
