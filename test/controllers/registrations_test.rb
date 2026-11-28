require "test_helper"

class RegistrationsTest < ActionDispatch::IntegrationTest
  test "a tela de cadastro tem os campos do perfil" do
    get new_user_registration_path

    assert_response :success
    assert_select "input[name='user[username]']"
    assert_select "input[name='user[cep]']"
    assert_select "select[name='user[neighborhood_id]']"
  end

  test "cadastra com os campos extras do perfil" do
    assert_difference("User.count", 1) do
      post user_registration_path, params: { user: {
        email: "nova@example.com", password: "123456", password_confirmation: "123456",
        username: "nova", phone: "21999990000", cep: "22451000", street: "Estrada da Gávea",
        neighborhood_id: neighborhoods(:rocinha).id, risk_area: "morro", vulnerable_people: "1"
      } }
    end

    user = User.find_by!(email: "nova@example.com")
    assert_equal neighborhoods(:rocinha), user.neighborhood
    assert_equal "morro", user.risk_area
    assert user.vulnerable_people
    assert_redirected_to root_path
  end

  test "sem nome de usuário não cadastra" do
    assert_no_difference("User.count") do
      post user_registration_path, params: { user: {
        email: "semnome@example.com", password: "123456", password_confirmation: "123456"
      } }
    end
    assert_response :unprocessable_entity
  end

  test "edita o perfil na tela Minha conta" do
    user = users(:beatriz)
    sign_in user

    put user_registration_path, params: { user: {
      username: user.username, email: user.email, current_password: "password123",
      neighborhood_id: neighborhoods(:vidigal).id, risk_area: "rua que alaga"
    } }

    assert_redirected_to root_path
    assert_equal neighborhoods(:vidigal), user.reload.neighborhood
    assert_equal "rua que alaga", user.risk_area
  end
end
