# Dados fictícios para todo o time trabalhar sem depender da API do clima.
# Rodar com: bin/rails db:seed (apaga e recria tudo)

puts "Limpando..."
Check.destroy_all
Report.destroy_all
Post.destroy_all
Alert.destroy_all
Forecast.destroy_all
User.destroy_all
Neighborhood.destroy_all
Shelter.destroy_all
PushSubscription.destroy_all

puts "Criando bairros..."
# Coordenadas aproximadas do centro de cada bairro: conferir no Google Maps.
bairros = [
  { name: "Rocinha", latitude: -22.9881, longitude: -43.2480 },
  { name: "Maré", latitude: -22.8590, longitude: -43.2430 },
  { name: "Complexo do Alemão", latitude: -22.8610, longitude: -43.2700 },
  { name: "Jacarezinho", latitude: -22.8870, longitude: -43.2580 },
  { name: "Cidade de Deus", latitude: -22.9490, longitude: -43.3630 },
  { name: "Taquara", latitude: -22.92189, longitude: -43.38465 }
].map { |attrs| Neighborhood.create!(attrs) }

puts "Criando previsões de 7 dias..."
hoje = Date.current
bairros.each do |bairro|
  7.times do |i|
    dia = hoje + i
    attrs =
      case i
      when 1 # amanhã: tempestade
        { rain_probability: 95, rain_mm: 80, temp_min: 21, temp_max: 26, wind_kmh: 70, level: "vermelho" }
      when 3 # dia de calor extremo
        { rain_probability: 5, rain_mm: 0, temp_min: 27, temp_max: 38, wind_kmh: 10, level: "laranja" }
      else
        { rain_probability: rand(10..40), rain_mm: rand(0..5).to_f, temp_min: rand(20..23), temp_max: rand(28..32), wind_kmh: rand(8..20), level: "verde" }
      end
    Forecast.create!(attrs.merge(neighborhood: bairro, date: dia, fetched_at: Time.current))
  end

  Alert.create!(neighborhood: bairro, kind: "chuva", level: "vermelho", starts_on: hoje + 1)
  Alert.create!(neighborhood: bairro, kind: "calor", level: "laranja", starts_on: hoje + 3)
end

puts "Criando usuários..."
rocinha = bairros.first
[
  { username: "admin", email: "admin@teste.com", admin: true },
  { username: "maria", email: "maria@teste.com", risk_area: "morro", vulnerable_people: true },
  { username: "joao", email: "joao@teste.com", risk_area: "rua que alaga" }
].each do |attrs|
  User.create!(
    attrs.merge(password: "123456", phone: "21999990000", cep: "22451000",
                street: "Estrada da Gávea", neighborhood: rocinha)
  )
end

puts "Criando posts do mural (Pessoa 4)..."
maria = User.find_by(username: "maria")
joao = User.find_by(username: "joao")
Post.create!(user: maria, neighborhood: rocinha, street: "Estrada da Gávea",
             content: "Começou a descer muita água na escadaria perto da creche. Cuidado ao passar.")
Post.create!(user: joao, neighborhood: rocinha, street: "Rua 1",
             content: "Árvore caída bloqueando metade da rua. Já avisamos a Defesa Civil.")

puts "Criando abrigos (Pessoa 6)..."
# Pontos de referência perto da Rocinha para a demo. Coordenadas aproximadas
# (não geocodificadas de verdade) a partir do endereço público de cada local.
# A lista oficial de pontos de apoio muda a cada chuva e é divulgada pela
# Defesa Civil (199) e pela prefeitura.rio — confirmar antes de um uso real.
[
  { name: "CMS Albert Sabin", address: "Estrada da Gávea, 250, Rocinha, Rio de Janeiro",
    latitude: -22.9890, longitude: -43.2490, phone: "2141-2440" },
  { name: "CF Rinaldo de Lamare", address: "Av. Niemeyer, 776, Rocinha, Rio de Janeiro",
    latitude: -22.9950, longitude: -43.2550, phone: "2121-8800" },
  { name: "CIEP 303 Ayrton Senna da Silva", address: "São Conrado, Rio de Janeiro",
    latitude: -22.9940, longitude: -43.2610, phone: "199" },
  { name: "Quadra Polidesportiva da Rocinha", address: "Rua 1, Rocinha, Rio de Janeiro",
    latitude: rocinha.latitude, longitude: rocinha.longitude, phone: "199" }
].each { |attrs| Shelter.create!(attrs) }


puts "Criando itens do checklist (Pessoa 2)..."
[
  "Vela ou lanterna",
  "Pilhas",
  "Água para 2 dias",
  "Documentos em saco plástico",
  "Remédios",
  "Mochila de emergência",
  "Saber onde fica o abrigo"
].each_with_index do |name, position|
  item = ChecklistItem.find_or_initialize_by(name: name)
  item.position = position
  item.save!
end

puts "Pronto: #{Neighborhood.count} bairros, #{Forecast.count} previsões, #{Alert.count} alertas, #{User.count} usuários, #{Post.count} posts, #{Shelter.count} abrigos e #{ChecklistItem.count} itens de checklist."
