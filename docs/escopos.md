# Onde cada pessoa trabalha

Cada arquivo abaixo já existe, vazio ou com um `TODO`, e começa com um comentário dizendo de quem é.
Trabalhe só nos seus arquivos. As tarefas detalhadas estão na aba Tarefas do documento do time.
Tabelas novas: cada pessoa cria só as migrações das próprias tabelas (`bin/rails g model ...`).

## Arquivos de todos (mudar só avisando o time)

- `config/routes.rb` — já tem as rotas de todo mundo, separadas por pessoa
- `db/seeds.rb`, `app/models/neighborhood.rb`, `forecast.rb`, `alert.rb`, `user.rb`
- `app/views/layouts/application.html.erb`, `app/views/shared/_tabbar.html.erb`
- `app/services/alert_notifier.rb` — ponto de encontro entre Pessoa 1 e Pessoa 6

## Pessoa 1 – Clima e alertas (branch `pessoa-1-clima`)

- `app/services/open_meteo_client.rb`, `forecast_updater.rb`, `alert_creator.rb`
- `lib/tasks/forecasts.rake` (`bin/rails forecasts:update`)
- `app/controllers/demo_controller.rb` (modo demo)
- `app/controllers/admin/alerts_controller.rb` + `app/views/admin/alerts/` (histórico)

## Pessoa 2 – Início, calendário, relatório e checklist (branch `pessoa-2-calendario`)

- `app/controllers/home_controller.rb` + `app/views/home/`
- `app/controllers/calendar_controller.rb` + `app/views/calendar/`
- `app/controllers/forecasts_controller.rb` + `app/views/forecasts/` (relatório do dia)
- `app/controllers/checklists_controller.rb` + `app/views/checklists/`
- `app/views/shared/_alert_banner.html.erb`, `app/helpers/guidance_helper.rb`
- Tabelas suas: `checklist_items`, `checks`

## Pessoa 3 – Contas e perfil (branch `pessoa-3-contas`)

- `app/views/devise/registrations/new.html.erb` (cadastro) e `edit.html.erb` (Minha conta)
- `app/views/devise/sessions/`, `app/views/devise/passwords/`
- `app/controllers/application_controller.rb` (`configure_permitted_parameters`)
- `app/controllers/profiles_controller.rb` + `app/views/profiles/`
- `app/javascript/controllers/cep_controller.js`, `geolocation_controller.js` (dividido com a Pessoa 5)

## Pessoa 4 – Mural e moderação (branch `pessoa-4-mural`)

- `app/controllers/posts_controller.rb` + `app/views/posts/`
- `app/controllers/reports_controller.rb` (denúncias)
- `app/controllers/moderation_controller.rb` + `app/views/moderation/`
- Tabelas suas: `posts`, `reports`

## Pessoa 5 – Pedidos de ajuda (branch `pessoa-5-pedidos`)

- `app/controllers/help_requests_controller.rb` + `app/views/help_requests/`
- `app/controllers/help_offers_controller.rb` (posso ajudar)
- `app/javascript/controllers/map_controller.js` (dividido com a Pessoa 6)
- Tabelas suas: `help_requests`, `help_offers`

## Pessoa 6 – App web, notificações e abrigos (branch `pessoa-6-app-web`)

- `app/views/pwa/manifest.json.erb`, `app/views/pwa/service-worker.js`
- `app/javascript/controllers/push_controller.js`
- `app/controllers/push_subscriptions_controller.rb`
- `app/services/alert_notifier.rb` (preencher o envio do push)
- `app/controllers/shelters_controller.rb` + `app/views/shelters/` (aba Mapa)
- Tabelas suas: `push_subscriptions`, `shelters`
