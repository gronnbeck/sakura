require "test_helper"

class InvitationMailerTest < ActionMailer::TestCase
  test "invite sends email with club name and acceptance link" do
    membership = Membership.create!(
      wine_club: wine_clubs(:book_club),
      user: User.create!(email_address: "invitee@example.com"),
      role: "regular",
      status: "invited"
    )

    email = InvitationMailer.invite(membership)

    assert_emails 1 do
      email.deliver_now
    end

    assert_equal [ "invitee@example.com" ], email.to
    assert_includes email.subject, "Book & Wine Club"
    assert_includes email.body.encoded, "Accept invitation"
  end
end
