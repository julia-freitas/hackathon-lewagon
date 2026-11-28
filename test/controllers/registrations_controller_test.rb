require "test_helper"

class RegistrationsControllerTest < ActionDispatch::IntegrationTest
  test "creates an account with the required username" do
    assert_difference "User.count", 1 do
      post user_registration_path, params: {
        user: {
          username: "novo_vizinho",
          email: "novo_vizinho@example.com",
          password: "senha-segura-123",
          password_confirmation: "senha-segura-123"
        }
      }
    end

    assert_redirected_to root_path
    assert_equal "novo_vizinho", User.find_by!(email: "novo_vizinho@example.com").username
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
