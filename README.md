# Alerta Clima

App de alertas de clima para moradores de áreas de risco (hackathon Le Wagon).

## Rodar no computador (primeira vez)

Precisa de: Ruby 3.3.14 (o número está em `.ruby-version`), PostgreSQL rodando e Git.
No Windows, use o Ubuntu do WSL (o setup do Le Wagon) e clone o projeto dentro dele, não numa pasta do Windows.

1. Instalar o Ruby do projeto com o rbenv (atualize o ruby-build antes, para ele conhecer a versão):

```bash
git -C "$(rbenv root)"/plugins/ruby-build pull
```
```bash
rbenv install 3.3.14
```

No Mac com Homebrew, troque o primeiro comando por `brew upgrade ruby-build`.

2. Clonar e preparar o projeto:

```bash
git clone https://github.com/julia-freitas/hackathon-lewagon.git
```
```bash
cd hackathon-lewagon && bin/setup
```

O `bin/setup` instala as gems, cria o banco, roda as migrações e os seeds.

3. Subir o servidor e abrir http://localhost:3000:

```bash
bin/rails s
```

Usuários de teste (senha `123456`): `admin@teste.com` (admin), `maria@teste.com`, `joao@teste.com`.

## Criei minha branch antes da base existir

Se a sua branch só tem o README, traga a `main` para ela (troque `escopo-2` pelo nome da sua branch):

```bash
git checkout main && git pull origin main
```
```bash
git checkout escopo-2 && git merge main
```

Depois rode `bin/setup` de novo.

## O que já vem pronto (hora zero)

- Rails 7.2, PostgreSQL, Devise, Simple Form, Bootstrap (CDN), pt-BR, fuso de São Paulo
- Tabelas comuns: `neighborhoods`, `forecasts`, `alerts` e os campos extras em `users`
- Seeds: 5 bairros do Rio, 7 dias de previsão (amanhã tempestade, dia 4 calor de 38 °C), alertas e 3 usuários
- Layout com barra de abas e páginas vazias: Início, Calendário, Mural, Mapa, Perfil, Pedidos de ajuda
- `AlertNotifier.call(alert)` vazio: o escopo 1 chama, o escopo 6 preenche
- Arquivos de PWA em `app/views/pwa`

Cada pessoa trabalha na própria branch e só nos próprios arquivos: veja [docs/escopos.md](docs/escopos.md).
As tarefas de cada pessoa estão na aba Tarefas do documento do time.
