# Mockup visual do Alerta Clima: tela única em cards, com dados de exemplo.
# Não usa banco nem login. Serve só para o time ter uma noção do design.
class MockupController < ApplicationController
  skip_before_action :authenticate_user!
  layout false

  def show
    @local = "Rocinha, Rio de Janeiro"
    @atualizado = "hoje às 7h"

    @hoje = {
      nivel: "laranja",
      icone: :storm,
      frase: "Chuva forte à tarde",
      chance: 90,
      chuva_mm: 45,
      minima: 21,
      maxima: 27,
      vento: 55
    }

    @alerta_oficial = {
      orgao: "INMET",
      titulo: "Tempestade",
      nivel: "laranja",
      quando: "Hoje, das 14h às 23h",
      area: "Rio de Janeiro e Niterói"
    }

    @o_que_fazer = [
      { icone: :flashlight, texto: "Separe lanterna, pilhas e vela." },
      { icone: :document, texto: "Guarde documentos e remédios em saco plástico, em lugar alto." },
      { icone: :exit, texto: "Se a parede rachar ou a água subir, saia de casa." }
    ]

    @semana = [
      { dia: "Hoje", icone: :storm, nivel: "laranja", frase: "Chuva forte", max: 27 },
      { dia: "Dom", icone: :rain, nivel: "vermelho", frase: "Temporal", max: 24 },
      { dia: "Seg", icone: :rain, nivel: "amarelo", frase: "Chuva fraca", max: 28 },
      { dia: "Ter", icone: :cloud, nivel: "verde", frase: "Nublado", max: 30 },
      { dia: "Qua", icone: :sun, nivel: "verde", frase: "Sol", max: 33 },
      { dia: "Qui", icone: :heat, nivel: "laranja", frase: "Calor forte", max: 38 },
      { dia: "Sex", icone: :sun, nivel: "amarelo", frase: "Muito quente", max: 36 }
    ]

    @telefones = [
      { numero: "199", nome: "Defesa Civil", icone: :sos },
      { numero: "193", nome: "Bombeiros", icone: :car },
      { numero: "192", nome: "SAMU", icone: :health }
    ]

    @mural = [
      { icone: :water, texto: "Rua alagada perto da creche", quando: "há 20 min", confirmado: true },
      { icone: :tree, texto: "Árvore caída na Estrada da Gávea", quando: "há 1 hora", confirmado: false }
    ]

    @servicos = [
      { icone: :shelter, nome: "Abrigo: Escola Municipal", distancia: "350 m" },
      { icone: :health, nome: "Posto de saúde", distancia: "600 m" },
      { icone: :car, nome: "Bombeiros", distancia: "1,2 km" }
    ]

    @pedidos_perto = 2
  end
end
