require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "renders today's neighborhood forecast and scope links" do
    get root_path

    assert_response :success
    assert_select "a[href='#{checklist_path}']"
    assert_select "a[href='#{new_help_request_path}']"
    assert_select "a[href='#{help_requests_path}']"
    assert_select ".tm-alerta" # card de alerta (ou "nenhum alerta") no visual em cards
  end
end
