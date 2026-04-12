require "test_helper"

class MeetupPolicyTest < ActiveSupport::TestCase
  test "creator can update" do
    meetup = meetups(:upcoming_tasting)
    policy = MeetupPolicy.new(users(:one), meetup)
    assert policy.update?
  end

  test "club admin can update" do
    meetup = meetups(:upcoming_tasting)
    # user one is admin of book_club
    policy = MeetupPolicy.new(users(:one), meetup)
    assert policy.update?
  end

  test "regular member cannot update" do
    meetup = meetups(:upcoming_tasting)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert_not policy.update?
  end

  test "member can show" do
    meetup = meetups(:upcoming_tasting)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert policy.show?
  end

  test "non-member cannot show" do
    # user two is not a member of tasters
    meetup = Meetup.create!(wine_club: wine_clubs(:tasters), creator: users(:one),
      title: "Test", starts_at: 1.day.from_now)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert_not policy.show?
  end
end
