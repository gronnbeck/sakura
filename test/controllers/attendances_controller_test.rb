require "test_helper"

class AttendancesControllerTest < ActionDispatch::IntegrationTest
  test "create marks user as going" do
    sign_in users(:two)
    meetup = meetups(:upcoming_tasting)
    assert_difference "Attendance.count" do
      post wine_club_meetup_attendance_url(wine_clubs(:book_club), meetup),
           params: { status: "going" }
    end
    assert_redirected_to wine_club_meetup_path(wine_clubs(:book_club), meetup)
  end

  test "create marks user as not going" do
    sign_in users(:two)
    meetup = meetups(:upcoming_tasting)
    post wine_club_meetup_attendance_url(wine_clubs(:book_club), meetup),
         params: { status: "not_going" }

    attendance = Attendance.find_by(meetup: meetup, user: users(:two))
    assert_equal "not_going", attendance.status
  end

  test "create updates existing attendance" do
    sign_in users(:one)
    meetup = meetups(:upcoming_tasting)
    assert_no_difference "Attendance.count" do
      post wine_club_meetup_attendance_url(wine_clubs(:book_club), meetup),
           params: { status: "not_going" }
    end
    assert_equal "not_going", attendances(:one_going).reload.status
  end

  test "destroy removes attendance" do
    sign_in users(:one)
    meetup = meetups(:upcoming_tasting)
    assert_difference "Attendance.count", -1 do
      delete wine_club_meetup_attendance_url(wine_clubs(:book_club), meetup)
    end
  end

  test "create blocked for past meetup" do
    sign_in users(:one)
    meetup = meetups(:past_dinner)
    assert_no_difference "Attendance.count" do
      post wine_club_meetup_attendance_url(wine_clubs(:book_club), meetup),
           params: { status: "going" }
    end
    assert_redirected_to wine_club_meetup_path(wine_clubs(:book_club), meetup)
  end
end
