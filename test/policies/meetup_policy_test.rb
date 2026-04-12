require "test_helper"

class MeetupPolicyTest < ActiveSupport::TestCase
  test "host can update" do
    meetup = meetups(:upcoming_tasting)
    # user one is a host via fixture
    policy = MeetupPolicy.new(users(:one), meetup)
    assert policy.update?
  end

  test "club admin can update even if not host" do
    meetup = meetups(:upcoming_tasting)
    meetup.meetup_hosts.destroy_all
    # user one is still admin of book_club
    policy = MeetupPolicy.new(users(:one), meetup)
    assert policy.update?
  end

  test "regular member cannot update" do
    meetup = meetups(:upcoming_tasting)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert_not policy.update?
  end

  test "added host can update" do
    meetup = meetups(:upcoming_tasting)
    meetup.meetup_hosts.create!(user: users(:two))
    policy = MeetupPolicy.new(users(:two), meetup)
    assert policy.update?
  end

  test "member can show" do
    meetup = meetups(:upcoming_tasting)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert policy.show?
  end

  test "non-member cannot show" do
    meetup = Meetup.create!(wine_club: wine_clubs(:tasters), creator: users(:one),
      title: "Test", starts_at: 1.day.from_now)
    policy = MeetupPolicy.new(users(:two), meetup)
    assert_not policy.show?
  end
end
