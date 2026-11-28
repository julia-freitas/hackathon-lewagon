require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  test "exige login" do
    get profile_path
    assert_redirected_to new_user_session_path
  end

  test "mostra os dados da pessoa e o botão de notificações" do
    sign_in users(:beatriz)
    get profile_path

    assert_response :success
    assert_select "button[data-action='push#subscribe']"
    assert_select "a[href='#{edit_user_registration_path}']"
    assert_select "a[href='#{admin_alerts_path}']", count: 0
  end

  test "administrador vê os atalhos de administração" do
    sign_in users(:admin_user)
    get profile_path

    assert_select "a[href='#{admin_alerts_path}']"
    assert_select "form[action='#{demo_storm_path}']"
  end
end
