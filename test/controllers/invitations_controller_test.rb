require "test_helper"

class InvitationsControllerTest < ActionDispatch::IntegrationTest
  test "valid token accepts membership and signs in" do
    invited_user = User.create!(email_address: "invitee@example.com")
    membership = Membership.create!(wine_club: wine_clubs(:book_club),
      user: invited_user, role: "regular", status: "invited")
    token = membership.generate_token_for(:invitation)

    get invitation_url(token: token)

    assert_equal "accepted", membership.reload.status
    assert_redirected_to wine_club_path(wine_clubs(:book_club))
  end

  test "invalid token redirects with error" do
    get invitation_url(token: "bogus")
    assert_redirected_to new_session_path
  end

  test "already authenticated user accepts without re-login" do
    sign_in users(:two)

    membership = Membership.create!(wine_club: wine_clubs(:tasters),
      user: users(:two), role: "regular", status: "invited")
    token = membership.generate_token_for(:invitation)

    get invitation_url(token: token)

    assert_equal "accepted", membership.reload.status
    assert_redirected_to wine_club_path(wine_clubs(:tasters))
  end
end
