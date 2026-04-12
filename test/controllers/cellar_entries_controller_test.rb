require "test_helper"

class CellarEntriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    sign_in users(:one)
  end

  test "index shows cellar" do
    get wine_club_cellar_entries_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "new renders form" do
    get new_wine_club_cellar_entry_url(wine_clubs(:book_club))
    assert_response :success
  end

  test "create adds wine to cellar" do
    assert_difference "CellarEntry.count" do
      post wine_club_cellar_entries_url(wine_clubs(:book_club)), params: {
        wine_name: "Opus One", wine_vintage: "2019",
        holder_id: users(:one).id, quantity: 1
      }
    end
    assert_redirected_to wine_club_cellar_entries_path(wine_clubs(:book_club))
  end

  test "create reuses existing wine" do
    assert_no_difference "Wine.count" do
      post wine_club_cellar_entries_url(wine_clubs(:book_club)), params: {
        wine_name: "Chateau Margaux", holder_id: users(:one).id, quantity: 1
      }
    end
  end

  test "destroy removes entry" do
    assert_difference "CellarEntry.count", -1 do
      delete wine_club_cellar_entry_url(wine_clubs(:book_club), cellar_entries(:margaux_in_book_club))
    end
    assert_redirected_to wine_club_cellar_entries_path(wine_clubs(:book_club))
  end

  test "index denied for non-members" do
    reset!
    sign_in users(:two)
    get wine_club_cellar_entries_url(wine_clubs(:tasters))
    assert_redirected_to wine_clubs_path
  end
end
