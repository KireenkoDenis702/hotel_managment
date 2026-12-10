require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "главная страница и навигация" do
    get root_path
    assert_response :success
    assert_select "h1", "Добро пожаловать в систему управления отелем"
    assert_select "time", 1
    assert_select "nav a[href=?]", about_path
    assert_select "nav a[href=?]", contact_path
    assert_select "footer", /#{Date.current.year}/
    get home_path
    assert_response :success
  end

  test "страница об отеле" do
    get about_path
    assert_response :success
    assert_select "h1", "Об отеле"
  end

  test "контактная страница" do
    get contact_path
    assert_response :success
    assert_select "a[href=?]", "mailto:hotel@example.com"
  end
end
