class CreateCalls < ActiveRecord::Migration[6.1]
  def change
    create_table :calls do |t|
      t.string :to_number
      t.string :sid
      t.string :status

      t.timestamps
    end
  end
end
