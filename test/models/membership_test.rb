require "test_helper"

class MembershipTest < ActiveSupport::TestCase
  test "validates role inclusion" do
    membership = Membership.new(role: "superadmin", status: "accepted",
      wine_club: wine_clubs(:book_club), user: users(:one))
    assert_not membership.valid?
  end

  test "validates status inclusion" do
    membership = Membership.new(role: "regular", status: "pending",
      wine_club: wine_clubs(:book_club), user: users(:one))
    assert_not membership.valid?
  end

  test "validates uniqueness of user per wine club" do
    duplicate = Membership.new(wine_club: wine_clubs(:book_club),
      user: users(:one), role: "regular", status: "invited")
    assert_not duplicate.valid?
  end

  test "accept! changes status to accepted" do
    membership = Membership.create!(wine_club: wine_clubs(:tasters),
      user: users(:two), role: "regular", status: "invited")
    membership.accept!
    assert_equal "accepted", membership.reload.status
  end

  test "generates and validates invitation token" do
    membership = memberships(:one_admin_book_club)
    token = membership.generate_token_for(:invitation)
    assert_not_nil token

    found = Membership.find_by_token_for(:invitation, token)
    assert_equal membership, found
  end
end
