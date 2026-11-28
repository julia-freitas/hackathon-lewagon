require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "shows the account details and saves profile changes without changing the password" do
    user = users(:beatriz)
    sign_in user
    taquara = Neighborhood.create!(name: "Taquara", latitude: -22.92189, longitude: -43.38465)

    get profile_path
    assert_select "dd", text: user.email
    assert_select "a[href=?]", edit_user_registration_path, text: "Editar dados"
    assert_select "a[href=?]", edit_user_registration_path(anchor: "alterar-senha"), text: "Alterar senha"

    get edit_user_registration_path
    assert_response :success
    assert_select "input[name='user[cep]']"
    assert_select "select[name='user[neighborhood_id]'] option", text: "Taquara"

    put user_registration_path, params: {
      user: { username: "bia", email: "bia@example.com", cep: "22710-000",
              neighborhood_id: taquara.id, current_password: "password123" }
    }

    assert_redirected_to profile_path
    user.reload
    assert_equal [ "bia", "bia@example.com", "22710-000" ], [ user.username, user.email, user.cep ]
    assert user.valid_password?("password123")
    assert_equal taquara, user.neighborhood

    get root_path
    assert_select ".tm-local", text: "Taquara, Rio de Janeiro"
    assert_select "[role=status]", text: /Ainda não há previsão disponível para Taquara/
  end

  test "requires the current password before changing the password" do
    user = users(:beatriz)
    sign_in user
    changes = { password: "nova-senha-123", password_confirmation: "nova-senha-123" }

    put user_registration_path, params: { user: changes.merge(current_password: "incorreta") }
    assert_response :unprocessable_content
    assert user.reload.valid_password?("password123")

    put user_registration_path, params: { user: changes.merge(current_password: "password123") }
    assert_redirected_to profile_path
    assert user.reload.valid_password?("nova-senha-123")
  end

  test "creates an account with the required username" do
    assert_difference "User.count", 1 do
      post user_registration_path, params: {
        user: {
          username: "novo_vizinho",
          email: "novo_vizinho@example.com",
          cep: "22710-000",
          neighborhood_id: neighborhoods(:rocinha).id,
          password: "senha-segura-123",
          password_confirmation: "senha-segura-123"
        }
      }
    end

    assert_redirected_to root_path
    user = User.find_by!(email: "novo_vizinho@example.com")
    assert_equal "novo_vizinho", user.username
    assert_equal "22710-000", user.cep
    assert_equal neighborhoods(:rocinha), user.neighborhood
  end

  test "shows a duplicate email error in Portuguese and preserves the form" do
    existing = users(:beatriz)

    assert_no_difference "User.count" do
      post user_registration_path, params: {
        user: {
          username: "outro_vizinho",
          email: existing.email,
          password: "senha-segura-123",
          password_confirmation: "senha-segura-123"
        }
      }
    end

    assert_response :unprocessable_content
    assert_select "#error_explanation", text: /E-mail.*já está em uso/
    assert_select ".tm-auth .tm-form-card input[name='user[username]'][value='outro_vizinho']"
    assert_select "input[type='submit'][value='Criar conta']"
  end
end
