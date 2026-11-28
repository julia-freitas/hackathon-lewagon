require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "does not show forecasts or alerts for another neighborhood" do
    users(:beatriz).update!(neighborhood: nil)

    get root_path

    assert_response :success
    assert_select ".tm-local", text: "Bairro não selecionado"
    assert_select ".tm-hoje, .tm-alerta", count: 0
  end

  test "renders today's neighborhood forecast and scope links" do
    get root_path

    assert_response :success
    assert_select "a[href='#{checklist_path}']"
    assert_select "a[href='#{new_help_request_path}']"
    assert_select "a[href='#{help_requests_path}']"
    assert_select ".tm-alerta" # card de alerta (ou "nenhum alerta") no visual em cards
  end
end
