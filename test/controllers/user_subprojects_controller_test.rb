require "test_helper"

class UserSubprojectsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user_subproject = user_subprojects(:one)
  end

  test "should get index" do
    get user_subprojects_url
    assert_response :success
  end

  test "should get new" do
    get new_user_subproject_url
    assert_response :success
  end

  test "should create user_subproject" do
    assert_difference("UserSubproject.count") do
      post user_subprojects_url, params: { user_subproject: { subproject_id: @user_subproject.subproject_id, user_id: @user_subproject.user_id } }
    end

    assert_redirected_to user_subproject_url(UserSubproject.last)
  end

  test "should show user_subproject" do
    get user_subproject_url(@user_subproject)
    assert_response :success
  end

  test "should get edit" do
    get edit_user_subproject_url(@user_subproject)
    assert_response :success
  end

  test "should update user_subproject" do
    patch user_subproject_url(@user_subproject), params: { user_subproject: { subproject_id: @user_subproject.subproject_id, user_id: @user_subproject.user_id } }
    assert_redirected_to user_subproject_url(@user_subproject)
  end

  test "should destroy user_subproject" do
    assert_difference("UserSubproject.count", -1) do
      delete user_subproject_url(@user_subproject)
    end

    assert_redirected_to user_subprojects_url
  end
end
