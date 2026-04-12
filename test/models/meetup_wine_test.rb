require "test_helper"

class MeetupWineTest < ActiveSupport::TestCase
  test "validates uniqueness per meetup and user" do
    duplicate = MeetupWine.new(
      meetup: meetups(:upcoming_tasting),
      user: users(:one),
      wine: wines(:margaux)
    )
    assert_not duplicate.valid?
  end
end
