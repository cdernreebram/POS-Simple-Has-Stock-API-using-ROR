class CreateDocumentTypes < ActiveRecord::Migration[7.2]
  def change
    create_table :document_types do |t|
      t.string :name, index: true

      t.timestamps
    end
  end
end
