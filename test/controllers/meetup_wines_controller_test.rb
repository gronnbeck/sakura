require "test_helper"

class MeetupWinesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "create adds a wine to the meetup" do
    meetup = meetups(:upcoming_tasting)
    assert_difference "MeetupWine.count" do
      post wine_club_meetup_meetup_wines_url(wine_clubs(:book_club), meetup),
           params: { wine_name: "Opus One" }
    end
    assert_redirected_to wine_club_meetup_path(wine_clubs(:book_club), meetup)
  end

  test "create reuses existing wine" do
    meetup = meetups(:upcoming_tasting)
    meetup.meetup_wines.where(user: users(:one), wine: wines(:margaux)).destroy_all

    assert_no_difference "Wine.count" do
      post wine_club_meetup_meetup_wines_url(wine_clubs(:book_club), meetup),
           params: { wine_name: "Chateau Margaux" }
    end
  end

  test "destroy removes own wine" do
    mw = meetup_wines(:one_brings_margaux)
    assert_difference "MeetupWine.count", -1 do
      delete wine_club_meetup_meetup_wine_url(wine_clubs(:book_club), meetups(:upcoming_tasting), mw)
    end
  end

  test "destroy blocked for other user wine" do
    mw = meetup_wines(:one_brings_margaux)
    reset!
    sign_in users(:two)
    assert_no_difference "MeetupWine.count" do
      delete wine_club_meetup_meetup_wine_url(wine_clubs(:book_club), meetups(:upcoming_tasting), mw)
    end
  end

  test "create blocked for past meetup" do
    meetup = meetups(:past_dinner)
    assert_no_difference "MeetupWine.count" do
      post wine_club_meetup_meetup_wines_url(wine_clubs(:book_club), meetup),
           params: { wine_name: "Old Wine" }
    end
    assert_redirected_to wine_club_meetup_path(wine_clubs(:book_club), meetup)
  end
end
