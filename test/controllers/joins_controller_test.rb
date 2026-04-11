require "test_helper"

class JoinsControllerTest < ActionDispatch::IntegrationTest
  test "new shows join form" do
    get new_join_url(invite_code: wine_clubs(:book_club).invite_code)
    assert_response :success
  end

  test "create joins existing user" do
    assert_difference "Membership.count" do
      post join_url(invite_code: wine_clubs(:tasters).invite_code),
           params: { email_address: users(:two).email_address }
    end

    membership = Membership.last
    assert_equal "accepted", membership.status
    assert_equal "regular", membership.role
  end

  test "create shows name form for new user" do
    assert_no_difference "User.count" do
      post join_url(invite_code: wine_clubs(:book_club).invite_code),
           params: { email_address: "newbie@example.com" }
    end
    assert_response :success
  end

  test "create with name creates user and joins" do
    assert_difference [ "User.count", "Membership.count" ] do
      post join_url(invite_code: wine_clubs(:tasters).invite_code),
           params: { email_address: "newbie@example.com", name: "New Person" }
    end

    user = User.find_by(email_address: "newbie@example.com")
    assert_equal "New Person", user.name
    assert wine_clubs(:tasters).member?(user)
  end

  test "create accepts pending invitation" do
    invited_user = User.create!(email_address: "pending@example.com")
    Membership.create!(wine_club: wine_clubs(:tasters), user: invited_user,
      role: "regular", status: "invited")

    assert_no_difference "Membership.count" do
      post join_url(invite_code: wine_clubs(:tasters).invite_code),
           params: { email_address: "pending@example.com" }
    end

    assert wine_clubs(:tasters).member?(invited_user)
  end

  test "create is idempotent for existing members" do
    assert_no_difference "Membership.count" do
      post join_url(invite_code: wine_clubs(:book_club).invite_code),
           params: { email_address: users(:one).email_address }
    end
    assert_response :success
  end

  test "invalid invite code returns 404" do
    get new_join_url(invite_code: "bogus")
    assert_response :not_found
  end
end
