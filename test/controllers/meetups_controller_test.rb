require "test_helper"

class MeetupsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "index shows upcoming meetups" do
    get wine_club_meetups_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "index with past filter shows past meetups" do
    get wine_club_meetups_url(wine_clubs(:book_club), filter: "past")
    assert_response :success
  end

  test "index denied for non-members" do
    reset!
    sign_in users(:two)
    get wine_club_meetups_url(wine_clubs(:tasters))
    assert_redirected_to wine_clubs_path
  end

  test "show displays meetup with RSVP" do
    get wine_club_meetup_url(wine_clubs(:book_club), meetups(:upcoming_tasting))
    assert_response :success
  end

  test "new renders form" do
    get new_wine_club_meetup_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "create makes a meetup" do
    assert_difference "Meetup.count" do
      post wine_club_meetups_url(wine_clubs(:book_club)), params: {
        meetup: { title: "Tasting Night", starts_at: 3.days.from_now, location: "My place" }
      }
    end
    assert_redirected_to wine_club_meetups_url(wine_clubs(:book_club))

    meetup = Meetup.last
    assert_equal "Tasting Night", meetup.title
    assert_equal users(:one), meetup.creator
  end

  test "edit renders form for creator" do
    get edit_wine_club_meetup_url(wine_clubs(:book_club), meetups(:upcoming_tasting))
    assert_response :success
  end

  test "edit denied for non-creator regular member" do
    reset!
    sign_in users(:two)
    get edit_wine_club_meetup_url(wine_clubs(:book_club), meetups(:upcoming_tasting))
    assert_response :forbidden
  end

  test "update changes meetup" do
    patch wine_club_meetup_url(wine_clubs(:book_club), meetups(:upcoming_tasting)),
          params: { meetup: { title: "Updated Title" } }
    assert_redirected_to wine_club_meetup_path(wine_clubs(:book_club), meetups(:upcoming_tasting))
    assert_equal "Updated Title", meetups(:upcoming_tasting).reload.title
  end

  test "create rejects blank title" do
    assert_no_difference "Meetup.count" do
      post wine_club_meetups_url(wine_clubs(:book_club)), params: {
        meetup: { title: "", starts_at: 3.days.from_now }
      }
    end
    assert_response :unprocessable_entity
  end
end
