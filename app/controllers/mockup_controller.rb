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
      icone: "⛈️",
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
      { icone: "🔦", texto: "Separe lanterna, pilhas e vela." },
      { icone: "📄", texto: "Guarde documentos e remédios em saco plástico, em lugar alto." },
      { icone: "🏃", texto: "Se a parede rachar ou a água subir, saia de casa." }
    ]

    @semana = [
      { dia: "Hoje", icone: "⛈️", nivel: "laranja", frase: "Chuva forte", max: 27 },
      { dia: "Dom", icone: "🌧️", nivel: "vermelho", frase: "Temporal", max: 24 },
      { dia: "Seg", icone: "🌦️", nivel: "amarelo", frase: "Chuva fraca", max: 28 },
      { dia: "Ter", icone: "⛅", nivel: "verde", frase: "Nublado", max: 30 },
      { dia: "Qua", icone: "☀️", nivel: "verde", frase: "Sol", max: 33 },
      { dia: "Qui", icone: "🥵", nivel: "laranja", frase: "Calor forte", max: 38 },
      { dia: "Sex", icone: "☀️", nivel: "amarelo", frase: "Muito quente", max: 36 }
    ]

    @telefones = [
      { numero: "199", nome: "Defesa Civil", icone: "🛟" },
      { numero: "193", nome: "Bombeiros", icone: "🚒" },
      { numero: "192", nome: "SAMU", icone: "🚑" }
    ]

    @mural = [
      { icone: "🌊", texto: "Rua alagada perto da creche", quando: "há 20 min", confirmado: true },
      { icone: "🌳", texto: "Árvore caída na Estrada da Gávea", quando: "há 1 hora", confirmado: false }
    ]

    @servicos = [
      { icone: "🏫", nome: "Abrigo: Escola Municipal", distancia: "350 m" },
      { icone: "🏥", nome: "Posto de saúde", distancia: "600 m" },
      { icone: "🚒", nome: "Bombeiros", distancia: "1,2 km" }
    ]

    @pedidos_perto = 2
  end
end
