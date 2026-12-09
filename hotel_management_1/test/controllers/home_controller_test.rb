require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "главная страница показывает приветствие и время" do
    get root_path
    assert_response :success
    assert_select "h1", "Добро пожаловать в систему управления отелем"
    assert_select "time", 1
  end
end
