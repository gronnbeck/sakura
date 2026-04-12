require "test_helper"

class TastingNoteTest < ActiveSupport::TestCase
  test "validates score in 1-6 range" do
    note = TastingNote.new(score: 7, meetup_wine: meetup_wines(:one_brings_margaux), user: users(:two))
    assert_not note.valid?
  end

  test "validates score presence" do
    note = TastingNote.new(score: nil, meetup_wine: meetup_wines(:one_brings_margaux), user: users(:two))
    assert_not note.valid?
  end

  test "validates uniqueness per user per wine" do
    duplicate = TastingNote.new(score: 3,
      meetup_wine: meetup_wines(:one_brings_margaux), user: users(:one))
    assert_not duplicate.valid?
  end
end
