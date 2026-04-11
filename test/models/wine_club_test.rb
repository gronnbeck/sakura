require "test_helper"

class WineClubTest < ActiveSupport::TestCase
  test "validates name presence" do
    wine_club = WineClub.new(name: "")
    assert_not wine_club.valid?
    assert_includes wine_club.errors[:name], "can't be blank"
  end

  test "admin? returns true for admin members" do
    assert wine_clubs(:book_club).admin?(users(:one))
  end

  test "admin? returns false for regular members" do
    assert_not wine_clubs(:book_club).admin?(users(:two))
  end

  test "member? returns true for accepted members" do
    assert wine_clubs(:book_club).member?(users(:one))
    assert wine_clubs(:book_club).member?(users(:two))
  end

  test "member? returns false for non-members" do
    assert_not wine_clubs(:tasters).member?(users(:two))
  end
end
