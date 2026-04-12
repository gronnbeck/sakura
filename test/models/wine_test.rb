require "test_helper"

class WineTest < ActiveSupport::TestCase
  test "validates name presence" do
    wine = Wine.new(name: "")
    assert_not wine.valid?
  end
end
