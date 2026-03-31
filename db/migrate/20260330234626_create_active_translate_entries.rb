class CreateActiveTranslateEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :active_translate_entries do |t|
      t.string :key, null: false           # SHA1 hash of original text
      t.string :locale, null: false        # e.g., "es"
      t.text :original_text, null: false   # Source English
      t.text :translated_text              # AI/Human result
      t.string :context_path               # View file origin
      
      t.boolean :verified, default: false  # Human approval
      t.boolean :ignored, default: false   # False positive flag
      
      t.timestamps
    end

    add_index :active_translate_entries, [:key, :locale], unique: true
    add_index :active_translate_entries, :ignored
  end
end
