require "test_helper"

class MeetupTest < ActiveSupport::TestCase
  test "validates title presence" do
    meetup = Meetup.new(title: "", starts_at: 1.day.from_now,
      wine_club: wine_clubs(:book_club), creator: users(:one))
    assert_not meetup.valid?
    assert_includes meetup.errors[:title], "can't be blank"
  end

  test "validates starts_at presence" do
    meetup = Meetup.new(title: "Test", starts_at: nil,
      wine_club: wine_clubs(:book_club), creator: users(:one))
    assert_not meetup.valid?
    assert_includes meetup.errors[:starts_at], "can't be blank"
  end

  test "upcoming scope returns future meetups" do
    upcoming = wine_clubs(:book_club).meetups.upcoming
    assert_includes upcoming, meetups(:upcoming_tasting)
    assert_not_includes upcoming, meetups(:past_dinner)
  end

  test "past scope returns past meetups" do
    past = wine_clubs(:book_club).meetups.past
    assert_includes past, meetups(:past_dinner)
    assert_not_includes past, meetups(:upcoming_tasting)
  end
end
