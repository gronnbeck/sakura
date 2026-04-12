require "test_helper"

class AttendanceTest < ActiveSupport::TestCase
  test "validates status inclusion" do
    attendance = Attendance.new(status: "maybe",
      meetup: meetups(:upcoming_tasting), user: users(:two))
    assert_not attendance.valid?
  end

  test "validates uniqueness per meetup" do
    duplicate = Attendance.new(status: "going",
      meetup: meetups(:upcoming_tasting), user: users(:one))
    assert_not duplicate.valid?
  end

  test "going scope" do
    assert_includes meetups(:upcoming_tasting).attendances.going, attendances(:one_going)
  end
end
