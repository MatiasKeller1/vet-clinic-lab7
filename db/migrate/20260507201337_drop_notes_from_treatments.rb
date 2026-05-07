class DropNotesFromTreatments < ActiveRecord::Migration[8.1]
  def change
    # The plain-text notes column is being replaced by Action Text's
    # rich text attribute :clinical_notes, which lives in the
    # action_text_rich_texts table. The column is no longer needed.
    remove_column :treatments, :notes, :text
  end
end
