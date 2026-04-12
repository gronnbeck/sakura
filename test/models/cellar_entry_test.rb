require "test_helper"

class CellarEntryTest < ActiveSupport::TestCase
  test "validates quantity greater than zero" do
    entry = CellarEntry.new(quantity: 0, wine_club: wine_clubs(:book_club),
      wine: wines(:margaux), holder: users(:one))
    assert_not entry.valid?
  end
end
