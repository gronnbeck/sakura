require "test_helper"

class WineClubsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "index shows user wine clubs" do
    get wine_clubs_url
    assert_response :success
  end

  test "index redirects when not authenticated" do
    reset!
    get wine_clubs_url
    assert_redirected_to new_session_path
  end

  test "show displays wine club for members" do
    get wine_club_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "show denies access to non-members" do
    reset!
    sign_in users(:two)
    get wine_club_url(wine_clubs(:tasters))
    assert_redirected_to wine_clubs_path
  end

  test "new renders form" do
    get new_wine_club_url
    assert_response :success
  end

  test "create makes wine club and admin membership" do
    assert_difference [ "WineClub.count", "Membership.count" ] do
      post wine_clubs_url, params: { wine_club: { name: "New Club" } }
    end

    wine_club = WineClub.last
    assert_redirected_to wine_club_url(wine_club)
    assert wine_club.admin?(users(:one))
  end

  test "new denied for non-system-admin" do
    reset!
    sign_in users(:two)
    get new_wine_club_url
    assert_redirected_to wine_clubs_path
  end

  test "create denied for non-system-admin" do
    reset!
    sign_in users(:two)
    assert_no_difference "WineClub.count" do
      post wine_clubs_url, params: { wine_club: { name: "Nope" } }
    end
    assert_redirected_to wine_clubs_path
  end

  test "create rejects blank name" do
    assert_no_difference "WineClub.count" do
      post wine_clubs_url, params: { wine_club: { name: "" } }
    end
    assert_response :unprocessable_entity
  end

  test "edit renders form for admin" do
    get edit_wine_club_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "edit denied for non-admin" do
    reset!
    sign_in users(:two)
    get edit_wine_club_url(wine_clubs(:book_club))
    assert_redirected_to wine_clubs_path
  end

  test "update changes wine club name" do
    patch wine_club_url(wine_clubs(:book_club)), params: { wine_club: { name: "Renamed" } }
    assert_redirected_to wine_club_url(wine_clubs(:book_club))
    assert_equal "Renamed", wine_clubs(:book_club).reload.name
  end

  test "destroy removes wine club" do
    assert_difference "WineClub.count", -1 do
      delete wine_club_url(wine_clubs(:book_club))
    end
    assert_redirected_to wine_clubs_path
  end
end
