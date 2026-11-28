# Ponto de encontro entre o escopo 1 (alertas) e o escopo 6 (notificações).
# O escopo 1 chama AlertNotifier.call(alert) sempre que cria um alerta.
# O escopo 6 preenche este método para enviar o Web Push.
class AlertNotifier
  def self.call(alert)
  end
end
