require "test_helper"

class MembershipsControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "create invites a new user by email" do
    assert_difference "Membership.count" do
      post wine_club_memberships_url(wine_clubs(:book_club)),
           params: { email_address: "newperson@example.com" }
    end
    assert_redirected_to wine_club_url(wine_clubs(:book_club))

    membership = Membership.last
    assert_equal "invited", membership.status
    assert_equal "regular", membership.role
  end

  test "create sends invitation email" do
    assert_enqueued_emails 1 do
      post wine_club_memberships_url(wine_clubs(:book_club)),
           params: { email_address: "newperson@example.com" }
    end
  end

  test "create re-sends for existing invited member" do
    invited_user = User.create!(email_address: "invited@example.com")
    Membership.create!(wine_club: wine_clubs(:book_club),
      user: invited_user, role: "regular", status: "invited")

    assert_no_difference "Membership.count" do
      post wine_club_memberships_url(wine_clubs(:book_club)),
           params: { email_address: "invited@example.com" }
    end
    assert_redirected_to wine_club_url(wine_clubs(:book_club))
  end

  test "create rejects already accepted member" do
    post wine_club_memberships_url(wine_clubs(:book_club)),
         params: { email_address: users(:two).email_address }
    assert_redirected_to wine_club_url(wine_clubs(:book_club))
    assert_equal "#{users(:two).email_address} is already a member.", flash[:alert]
  end

  test "create denied for non-admin" do
    reset!
    sign_in users(:two)
    post wine_club_memberships_url(wine_clubs(:book_club)),
         params: { email_address: "someone@example.com" }
    assert_redirected_to wine_clubs_path
  end

  test "destroy removes a member" do
    membership = memberships(:two_regular_book_club)
    assert_difference "Membership.count", -1 do
      delete wine_club_membership_url(wine_clubs(:book_club), membership)
    end
    assert_redirected_to wine_club_url(wine_clubs(:book_club))
  end

  test "destroy prevents self-removal" do
    membership = memberships(:one_admin_book_club)
    assert_no_difference "Membership.count" do
      delete wine_club_membership_url(wine_clubs(:book_club), membership)
    end
    assert_redirected_to wine_club_url(wine_clubs(:book_club))
  end
end
