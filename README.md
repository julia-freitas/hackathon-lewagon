# Alerta Clima

App de alertas de clima para moradores de áreas de risco (hackathon Le Wagon).

## Rodar no computador

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/rails s
```

Usuários de teste (senha `123456`): `admin@teste.com` (admin), `maria@teste.com`, `joao@teste.com`.

## O que já vem pronto (hora zero)

- Rails 7.2, PostgreSQL, Devise, Simple Form, Bootstrap (CDN), pt-BR, fuso de São Paulo
- Tabelas comuns: `neighborhoods`, `forecasts`, `alerts` e os campos extras em `users`
- Seeds: 5 bairros do Rio, 7 dias de previsão (amanhã tempestade, dia 4 calor de 38 °C), alertas e 3 usuários
- Layout com barra de abas e páginas vazias: Início, Calendário, Mural, Mapa, Perfil, Pedidos de ajuda
- `AlertNotifier.call(alert)` vazio: o escopo 1 chama, o escopo 6 preenche
- Arquivos de PWA em `app/views/pwa`

Cada pessoa trabalha na própria branch (`pessoa-1-clima`, `pessoa-2-calendario`...) e cria só as migrações das próprias tabelas.
As tarefas de cada pessoa estão na aba Tarefas do documento do time.
