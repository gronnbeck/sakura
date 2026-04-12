require "test_helper"

class TastingNotesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "show renders note form" do
    mw = meetup_wines(:one_brings_margaux)
    get wine_club_meetup_tasting_note_url(wine_clubs(:book_club), meetups(:upcoming_tasting), mw)
    assert_response :success
  end

  test "create saves a new note" do
    sign_in users(:two)
    mw = meetup_wines(:one_brings_margaux)
    assert_difference "TastingNote.count" do
      post wine_club_meetup_tasting_notes_url(wine_clubs(:book_club), meetups(:upcoming_tasting), id: mw.id),
           params: { tasting_note: { score: 4, body: "Nice tannins" } }
    end
    assert_redirected_to taste_wine_club_meetup_path(wine_clubs(:book_club), meetups(:upcoming_tasting))
  end

  test "update changes existing note" do
    mw = meetup_wines(:one_brings_margaux)
    patch wine_club_meetup_tasting_note_url(wine_clubs(:book_club), meetups(:upcoming_tasting), mw),
          params: { tasting_note: { score: 6, body: "Even better now" } }
    assert_redirected_to taste_wine_club_meetup_path(wine_clubs(:book_club), meetups(:upcoming_tasting))
    assert_equal 6, tasting_notes(:one_notes_margaux).reload.score
  end

  test "create rejects invalid score" do
    sign_in users(:two)
    mw = meetup_wines(:one_brings_margaux)
    assert_no_difference "TastingNote.count" do
      post wine_club_meetup_tasting_notes_url(wine_clubs(:book_club), meetups(:upcoming_tasting), id: mw.id),
           params: { tasting_note: { score: 10 } }
    end
    assert_response :unprocessable_entity
  end
end
