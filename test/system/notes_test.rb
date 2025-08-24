test "edit then update inline" do
  note = Note.create!(content: "old", mood: "hungry")
  visit edit_note_path(note)
  fill_in "take short note", with: "new content"
  click_on "save"
  assert_text "updated!"
  visit notes_path
  assert_text "new content"
end
