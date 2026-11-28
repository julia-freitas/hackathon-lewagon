
<div align="center">

# 🌦️ Alerta Clima

### Educação climática, prevenção de riscos e solidariedade comunitária

![Ruby](https://img.shields.io/badge/Ruby-3.3.14-CC342D?logo=ruby&logoColor=white)
![Rails](https://img.shields.io/badge/Rails-7.2.4-CC0000?logo=rubyonrails&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)
![GitHub Actions](https://github.com/julia-freitas/hackathon-lewagon/actions/workflows/ci.yml/badge.svg?branch=main)
![Status](https://img.shields.io/badge/Status-MVP%20em%20desenvolvimento-blue)

Projeto desenvolvido durante o **Hackathon EduMais x Le Wagon — IA, Educação e Favela**, realizado em 28 de novembro de 2026, no Arca Hub, em Copacabana, Rio de Janeiro.

**A informação que salva vidas precisa ser acessível a todos.**

</div>

---

## 📖 Sobre o projeto

O **Alerta Clima** é uma aplicação web desenvolvida com o objetivo de promover a educação climática, a prevenção de riscos e a mobilização comunitária, especialmente entre moradores de regiões vulneráveis a eventos climáticos extremos.

Mais do que apresentar previsões meteorológicas, a plataforma busca transformar informações sobre o clima em orientações práticas, acessíveis e educativas, ajudando a população a compreender os riscos e a se preparar para situações de emergência.

O projeto reúne tecnologia, educação e responsabilidade social para contribuir com a proteção de vidas e o fortalecimento das comunidades.

## 🎯 Problema

Chuvas intensas, enchentes, deslizamentos, ventanias e ondas de calor representam riscos significativos para moradores de áreas vulneráveis.

Entre os principais desafios enfrentados estão:

- Dificuldade de acesso a informações meteorológicas compreensíveis;
- Falta de conhecimento sobre medidas preventivas;
- Dificuldade de identificar locais de apoio;
- Limitações de conectividade e inclusão digital;
- Falta de comunicação entre moradores;
- Barreiras de acessibilidade à informação;
- Despreparo diante de situações de emergência.

Receber um alerta não é suficiente quando a população não sabe como interpretá-lo ou quais medidas deve tomar.

## 💡 Nossa solução

O Alerta Clima centraliza informações meteorológicas, orientações preventivas e ferramentas de apoio comunitário em uma única plataforma.

A aplicação foi projetada para ajudar os moradores a:

- Compreender as condições climáticas;
- Identificar possíveis situações de risco;
- Aprender como agir preventivamente;
- Organizar sua preparação para emergências;
- Localizar pontos de apoio;
- Solicitar e oferecer ajuda;
- Compartilhar informações relevantes com a comunidade.

## 👥 Público-alvo

O Alerta Clima é destinado, inicialmente, aos moradores de comunidades e regiões em situação de vulnerabilidade socioambiental do Rio de Janeiro, especialmente em áreas suscetíveis a enchentes, deslizamentos e outros eventos climáticos extremos.

A plataforma considera diferentes realidades sociais e necessidades de acessibilidade, incluindo:

- Pessoas com deficiência;
- Pessoas idosas;
- Famílias com crianças;
- Pessoas com diferentes níveis de alfabetização;
- Pessoas com acesso limitado à internet e à tecnologia;
- Moradores de áreas de risco socioambiental.

Embora o projeto tenha como foco inicial o Rio de Janeiro, a proposta possui potencial de expansão para outras cidades e regiões do Brasil.

---

## 🚀 Funcionalidades

### 🌦️ Clima e alertas meteorológicos

- Integração com a API Open-Meteo;
- Previsão meteorológica por bairro;
- Consulta dos próximos sete dias;
- Classificação dos níveis de risco;
- Geração de alertas de chuva intensa e calor extremo;
- Histórico administrativo de alertas;
- Preservação da última previsão em caso de falha na consulta.

### 🏠 Tela inicial

- Resumo meteorológico do bairro do usuário;
- Temperaturas mínima e máxima;
- Probabilidade de chuva;
- Velocidade do vento;
- Alertas climáticos;
- Orientações sobre o que fazer;
- Resumo dos próximos sete dias;
- Atalhos para o checklist;
- Acesso à rede de ajuda;
- Acesso ao mural comunitário;
- Consulta a pontos de apoio;
- Botões de contato com serviços de emergência.

### 📅 Calendário meteorológico

- Visualização da previsão dos próximos sete dias;
- Identificação das condições climáticas por ícones;
- Classificação visual dos níveis de risco;
- Temperaturas mínima e máxima;
- Acesso ao relatório detalhado de cada dia.

### 📊 Relatório diário

Apresentação detalhada das informações meteorológicas:

- Probabilidade de chuva;
- Volume de chuva em milímetros;
- Temperatura mínima;
- Temperatura máxima;
- Velocidade do vento;
- Nível de risco;
- Recomendações preventivas.

As orientações são apresentadas de acordo com as condições climáticas, contemplando chuva forte, ventania, dias normais e calor extremo.

### 🌡️ Prevenção contra o calor extremo

Quando a temperatura máxima prevista ultrapassa 35 °C, a plataforma apresenta recomendações adicionais, como:

- Beber água frequentemente;
- Evitar exposição ao sol entre 10h e 16h;
- Manter a casa ventilada;
- Redobrar os cuidados com idosos, crianças e animais;
- Identificar possíveis sinais de insolação;
- Acionar o SAMU em situações de emergência.

### ✅ Checklist de emergência

Checklist interativo para auxiliar os moradores na preparação para situações de risco.

Os itens incluem:

- Vela ou lanterna, preferencialmente lanterna;
- Pilhas;
- Água para dois dias;
- Documentos protegidos em saco plástico;
- Medicamentos;
- Mochila de emergência;
- Conhecimento da localização do ponto de apoio.

A funcionalidade possui:

- Salvamento automático das marcações;
- Barra de progresso percentual;
- Persistência das informações no banco de dados;
- Controle individual por usuário;
- Vinculação ao alerta climático;
- Reinício das marcações quando um novo alerta é registrado.

### 👤 Autenticação e perfil

- Autenticação com Devise;
- Login e logout;
- Estrutura de cadastro;
- Edição de conta;
- Controle de acesso;
- Associação dos usuários aos bairros;
- Diferenciação entre moradores e administradores.

O cadastro completo de informações do morador e a tela de perfil permanecem em desenvolvimento.

### 📢 Mural comunitário

Espaço destinado à comunicação entre os moradores.

- Publicação de avisos;
- Compartilhamento de imagens;
- Filtro de publicações por bairro;
- Edição e exclusão de publicações;
- Denúncia de conteúdos inadequados;
- Ocultação de publicações denunciadas;
- Painel administrativo de moderação.

### 🤝 Rede de ajuda

Funcionalidade voltada à solidariedade e à mobilização comunitária.

- Criação de pedidos de ajuda;
- Visualização de pedidos em mapa;
- Ofertas de ajuda entre moradores;
- Compartilhamento de telefone mediante autorização;
- Encerramento de pedidos pelo solicitante;
- Exibição aproximada da localização para reduzir a exposição de dados pessoais.

Os pedidos podem envolver necessidades de abrigo, alimentação, água, saúde, transporte e outras situações.

A rede comunitária não substitui os serviços oficiais de emergência.

### 🗺️ Pontos de apoio e abrigos

- Consulta a pontos de apoio cadastrados;
- Visualização dos locais mais próximos;
- Endereços e informações de contato;
- Estimativa de distância;
- Links para direções.

Os locais cadastrados no MVP são referências de demonstração e precisam ser validados pelas autoridades antes de uma utilização real.

### 🔔 Notificações e PWA

- Estrutura de Progressive Web App;
- Manifest da aplicação;
- Service Worker;
- Notificações Web Push;
- Envio de notificações associado ao bairro;
- Faixa de alerta na aplicação como alternativa às notificações.

O envio de notificações depende da configuração das chaves VAPID, da autorização do usuário e da compatibilidade do navegador.

---

## ♿ Acessibilidade e inclusão digital

A acessibilidade é um dos pilares do Alerta Clima.

A plataforma busca democratizar o acesso às informações climáticas e preventivas, considerando diferentes necessidades, limitações e realidades sociais.

Entre os recursos presentes no MVP estão:

- Interface adaptada para dispositivos móveis;
- Linguagem direta e simplificada;
- Ícones acompanhados de informações textuais;
- Identificação dos riscos por cores e rótulos;
- Leitura em voz alta de determinadas orientações;
- Botões de acesso a serviços de emergência.

Como evolução, pretendemos implementar e validar:

- Compatibilidade com leitores de tela;
- Navegação por teclado;
- Recursos de alto contraste;
- Ajuste do tamanho das fontes;
- Conteúdos em Libras;
- Comandos por voz;
- Recursos visuais e vibratórios;
- Acessibilidade cognitiva;
- Funcionamento em conexões instáveis;
- Disponibilidade de recursos offline;
- Adequação às diretrizes WCAG.

Esses recursos deverão ser avaliados com usuários reais, incluindo pessoas com deficiência e idosos.

---

## 📚 Educação climática

O diferencial do Alerta Clima é a união entre informação meteorológica e educação preventiva.

A plataforma não busca apenas informar que determinado evento climático poderá acontecer, mas também ajudar o usuário a compreender:

- O significado dos níveis de risco;
- Os perigos associados aos eventos climáticos;
- Como se preparar antecipadamente;
- Quais comportamentos devem ser evitados;
- Quando procurar ajuda;
- Como contribuir com a segurança da comunidade.

A proposta é transformar informação em conhecimento e conhecimento em ação.

---

## 🛠️ Tecnologias utilizadas

| Categoria | Tecnologias |
|---|---|
| Linguagem | Ruby 3.3.14 |
| Framework | Ruby on Rails 7.2.4 |
| Arquitetura | MVC |
| Banco de dados | PostgreSQL |
| Persistência | Active Record |
| Frontend | HTML, CSS, JavaScript e ERB |
| Interface | Bootstrap |
| Interatividade | Hotwire, Turbo e Stimulus |
| Autenticação | Devise |
| Formulários | Simple Form |
| API meteorológica | Open-Meteo |
| Geolocalização | Geocoder e API de geolocalização do navegador |
| Armazenamento de imagens | Active Storage e configuração Cloudinary |
| Notificações | Web Push e VAPID |
| Aplicação web | PWA e Service Worker |
| Testes | Minitest |
| Qualidade de código | RuboCop |
| Segurança | Brakeman e Importmap Audit |
| Integração contínua | GitHub Actions |
| Versionamento | Git e GitHub |

---

## 🏗️ Arquitetura da aplicação

O projeto utiliza o padrão arquitetural MVC (Model-View-Controller), seguindo a estrutura do Ruby on Rails.

### Model

Responsável pela representação dos dados, relacionamentos, validações e persistência das informações utilizando Active Record e PostgreSQL.

### View

Responsável pela interface apresentada ao usuário, utilizando templates ERB, HTML, CSS, JavaScript, Bootstrap e Hotwire.

### Controller

Responsável por receber as requisições, coordenar as regras da aplicação e disponibilizar as informações para as views.

### Services

Responsáveis pela integração meteorológica, atualização das previsões, classificação dos riscos, geração de alertas e envio de notificações.

### Fluxo da aplicação

```text
Morador
   |
   v
Interface Web (HTML, CSS, ERB e Hotwire)
   |
   v
Controllers (Ruby on Rails)
   |
   +-- Início, calendário e relatório
   +-- Checklist de emergência
   +-- Mural comunitário
   +-- Rede de ajuda
   +-- Pontos de apoio
   |
   v
Models / Active Record <--> PostgreSQL
                               ^
                               |
API Open-Meteo --> Serviços Rails
                   |
                   +--> Atualização das previsões
                   +--> Classificação de riscos
                   +--> Geração de alertas
                   +--> Web Push --> Morador
```

### Estrutura do projeto

```text
hackathon-lewagon/
├── app/
│   ├── assets/
│   ├── controllers/
│   ├── helpers/
│   ├── javascript/
│   ├── models/
│   ├── services/
│   └── views/
├── bin/
├── config/
├── db/
│   ├── migrate/
│   ├── schema.rb
│   └── seeds.rb
├── docs/
├── lib/
│   └── tasks/
├── public/
├── test/
├── .github/
│   └── workflows/
├── .env.example
├── Gemfile
├── Gemfile.lock
└── README.md
```

---

## ⚙️ Como executar o projeto

### Pré-requisitos

- Ruby 3.3.14;
- PostgreSQL;
- Git;
- Bundler;
- Navegador moderno.

No Windows, recomenda-se utilizar Ubuntu por meio do WSL. Também é possível executar o projeto utilizando containers Docker.

### 1. Clonar o repositório

```bash
git clone https://github.com/julia-freitas/hackathon-lewagon.git
```

### 2. Acessar o diretório

```bash
cd hackathon-lewagon
```

### 3. Configurar as variáveis de ambiente

```bash
cp .env.example .env
```

### Variáveis disponíveis

| Variável | Finalidade |
|---|---|
| `CLOUDINARY_URL` | Armazenamento de imagens |
| `VAPID_PUBLIC_KEY` | Chave pública das notificações |
| `VAPID_PRIVATE_KEY` | Chave privada das notificações |
| `DATABASE_URL` | Configuração da conexão com PostgreSQL |
| `OPEN_METEO_URL` | Endpoint alternativo da API meteorológica |

Nunca versione credenciais reais ou o arquivo `.env`.

### 4. Instalar dependências e preparar o banco

```bash
bin/setup
```

### 5. Iniciar o servidor

```bash
bin/rails server
```

### 6. Acessar a aplicação

```text
http://localhost:3000
```

---

## 🔐 Usuários de demonstração

| E-mail | Senha | Perfil |
|---|---|---|
| maria@teste.com | 123456 | Moradora |
| joao@teste.com | 123456 | Morador |
| admin@teste.com | 123456 | Administrador |

As credenciais são fictícias e destinadas exclusivamente ao ambiente de desenvolvimento e demonstração.

### Dados iniciais

O banco de demonstração contém:

- 5 bairros;
- 35 previsões meteorológicas;
- 10 alertas climáticos;
- 3 usuários;
- 2 publicações no mural;
- 4 pontos de referência para abrigos;
- 7 itens de checklist.

Para recriar os dados de demonstração:

```bash
bin/rails db:seed
```

> **Atenção:** esse comando remove registros existentes antes de recriar os dados fictícios. Não execute em bancos de produção ou com informações que devam ser preservadas.

### Atualização das previsões meteorológicas

Para consultar previsões reais da Open-Meteo e gerar alertas conforme os critérios do aplicativo:

```bash
bin/rails forecasts:update
```

Os alertas gerados pelo aplicativo não possuem caráter oficial.

---

## 🔗 Principais rotas

| Rota | Funcionalidade |
|---|---|
| `/` | Tela inicial |
| `/calendar` | Calendário meteorológico |
| `/forecasts/:id` | Relatório diário |
| `/checklist` | Checklist de emergência |
| `/posts` | Mural comunitário |
| `/help_requests` | Rede de ajuda |
| `/help_requests/new` | Novo pedido de ajuda |
| `/map` | Pontos de apoio |
| `/profile` | Perfil do usuário |
| `/admin/alerts` | Histórico de alertas |
| `/moderation` | Painel de moderação |

---

## 🧪 Testes automatizados

O projeto possui testes automatizados utilizando Minitest e o framework de testes do Ruby on Rails.

Entre os cenários contemplados estão:

- Consulta das previsões;
- Calendário meteorológico;
- Relatório diário;
- Orientações preventivas;
- Identificação de calor extremo;
- Persistência das marcações do checklist;
- Cálculo de progresso;
- Isolamento de informações por usuário e bairro;
- Validações dos models.

### Executar os testes

```bash
bin/rails test
```

### Verificar a qualidade do código

```bash
bin/rubocop
```

### Análise estática de segurança

```bash
bin/brakeman --no-pager
```

### Auditoria das dependências JavaScript

```bash
bin/importmap audit
```

### Integração contínua

O GitHub Actions está configurado para executar:

- Testes automatizados com PostgreSQL;
- Análise estática de segurança;
- Verificação da qualidade do código;
- Auditoria das dependências JavaScript.

---

## 🔒 Segurança e privacidade

O projeto contempla medidas iniciais de segurança e proteção das informações dos usuários, incluindo:

- Autenticação e controle de acesso;
- Validação das informações recebidas;
- Restrição de funcionalidades administrativas;
- Exibição aproximada da localização nos pedidos de ajuda;
- Compartilhamento condicionado à autorização do usuário;
- Controle de publicações e denúncias;
- Utilização de variáveis de ambiente para credenciais.

A evolução do projeto deverá considerar avaliações adicionais de segurança e privacidade, bem como a adequação à Lei Geral de Proteção de Dados (LGPD).

---

## 🛣️ Roadmap — Próximos passos

### Integração com fontes oficiais

- [ ] Integração com informações do INMET;
- [ ] Integração com o Alerta Rio;
- [ ] Integração com informações da Defesa Civil;
- [ ] Diferenciação entre alertas oficiais e estimativas do aplicativo;
- [ ] Atualização automatizada das previsões meteorológicas;
- [ ] Revisão dos alertas quando as condições climáticas mudarem.

### Educação climática

- [ ] Conteúdos educativos interativos;
- [ ] Quizzes sobre prevenção de riscos;
- [ ] Simulações de situações de emergência;
- [ ] Materiais educativos para escolas;
- [ ] Trilhas de aprendizagem sobre mudanças climáticas;
- [ ] Campanhas de conscientização comunitária.

### Acessibilidade

- [ ] Validação das diretrizes WCAG;
- [ ] Compatibilidade com leitores de tela;
- [ ] Navegação por teclado;
- [ ] Modo de alto contraste;
- [ ] Personalização do tamanho das fontes;
- [ ] Conteúdos em Libras;
- [ ] Comandos por voz;
- [ ] Alertas visuais, sonoros e vibratórios;
- [ ] Suporte a diferentes idiomas;
- [ ] Ampliação da acessibilidade cognitiva;
- [ ] Testes de usabilidade com pessoas com deficiência e idosos.

### Inteligência artificial

- [ ] Assistente virtual de educação climática;
- [ ] Explicação de alertas em linguagem acessível;
- [ ] Interação por texto e voz;
- [ ] Respostas fundamentadas em informações oficiais;
- [ ] Personalização das orientações educativas;
- [ ] Definição de limites seguros para orientações em emergências.

### Mobilidade e conectividade

- [ ] Funcionamento offline do checklist;
- [ ] Acesso offline às orientações preventivas;
- [ ] Identificação da última atualização dos dados;
- [ ] Otimização para conexões de baixa velocidade;
- [ ] Compatibilidade com dispositivos de baixo desempenho.

### Apoio comunitário

- [ ] Validação dos pontos de apoio com órgãos oficiais;
- [ ] Rotas de evacuação validadas pelas autoridades;
- [ ] Aprimoramento da rede de ajuda;
- [ ] Fortalecimento da moderação comunitária;
- [ ] Ampliação das medidas de privacidade.

### Infraestrutura e qualidade

- [ ] Deploy em ambiente de produção;
- [ ] Configuração de Docker Compose;
- [ ] Ampliação da cobertura de testes;
- [ ] Testes de integração entre módulos;
- [ ] Monitoramento da aplicação;
- [ ] Estratégia de backup;
- [ ] Conclusão do cadastro e perfil;
- [ ] Adequação à LGPD.

### Impacto social

- [ ] Parcerias com associações de moradores;
- [ ] Parcerias com escolas e universidades;
- [ ] Parcerias com ONGs;
- [ ] Aproximação com órgãos públicos;
- [ ] Projetos-piloto nas comunidades;
- [ ] Coleta de feedback dos moradores;
- [ ] Avaliação do impacto educativo e social.

---

## 🌍 Impacto social esperado

O Alerta Clima busca contribuir para:

- Democratização do acesso à informação;
- Educação e conscientização climática;
- Redução da vulnerabilidade diante de eventos extremos;
- Fortalecimento da prevenção;
- Inclusão digital;
- Acessibilidade à informação;
- Mobilização comunitária;
- Desenvolvimento da cultura de solidariedade;
- Proteção de vidas.

A proposta é utilizar a tecnologia como instrumento de transformação social, tornando as comunidades mais informadas, preparadas e conectadas.

---

## 👩‍💻 Desenvolvimento e colaboração

O Alerta Clima foi desenvolvido colaborativamente durante o **Hackathon EduMais x Le Wagon: IA, Educação e Favela**, evento voltado à criação de soluções tecnológicas com impacto educacional e social nas comunidades.

O desenvolvimento foi dividido em seis escopos, permitindo a distribuição das responsabilidades e a integração das funcionalidades.

| Escopo | Responsabilidade |
|---|---|
| 1 | Clima e alertas |
| 2 | Início, calendário, relatório diário e checklist |
| 3 | Contas e perfil |
| 4 | Mural comunitário e moderação |
| 5 | Pedidos de ajuda |
| 6 | App web, notificações e abrigos |

O desenvolvimento foi organizado por branches individuais, commits e Pull Requests, permitindo a integração das funcionalidades e a colaboração entre os integrantes.

Consulte a [documentação dos escopos](docs/escopos.md).

### Contribuidores

<div align="center">

<a href="https://github.com/julia-freitas/hackathon-lewagon/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=julia-freitas/hackathon-lewagon" alt="Contribuidores do projeto Alerta Clima"/>
</a>

**Construindo juntos soluções tecnológicas com impacto social.**

</div>

---

## 🏆 Sobre o hackathon

### Hackathon EduMais x Le Wagon — IA, Educação e Favela

O evento reuniu participantes para desenvolver soluções tecnológicas voltadas à educação e às necessidades das comunidades, incentivando a colaboração, a inovação e o impacto social.

| Informação | Detalhes |
|---|---|
| Evento | Hackathon EduMais x Le Wagon |
| Tema | IA, Educação e Favela |
| Data | 28 de novembro de 2026 |
| Horário | 09h30 às 18h |
| Local | Arca Hub — Copacabana, Rio de Janeiro |
| Realização | EduMais e Le Wagon |

### Realização

- EduMais;
- Le Wagon.

### Parceiros do evento

- Alura;
- Arca Hub;
- FIAP;
- Google Developer Group;
- Ruby on Rio.

### Apoio

- Consulado Geral da França no Rio de Janeiro.

[Conheça o evento](https://luma.com/16649a0q)

---

## ⚠️ Aviso importante

O Alerta Clima é um MVP desenvolvido durante um hackathon e não substitui os sistemas oficiais de monitoramento climático e atendimento emergencial.

As previsões simuladas, os alertas e os pontos de apoio utilizados na demonstração não devem ser interpretados como informações oficiais.

As orientações apresentadas possuem caráter educativo e preventivo.

Em situações de emergência, procure os serviços oficiais:

| Serviço | Telefone |
|---|---|
| Defesa Civil | 199 |
| Corpo de Bombeiros | 193 |
| SAMU | 192 |

Siga sempre as recomendações das autoridades competentes.

---

## 📚 Referências e recursos

- [Open-Meteo](https://open-meteo.com/)
- [Documentação Ruby on Rails](https://guides.rubyonrails.org/)
- [INMET](https://portal.inmet.gov.br/)
- [Alerta Rio](https://alertario.rio.rj.gov.br/)
- [Ministério da Saúde](https://www.gov.br/saude/pt-br)
- [Diretrizes de Acessibilidade WCAG](https://www.w3.org/WAI/standards-guidelines/wcag/)
- [EduMais](https://edumais.org/)
- [Le Wagon](https://www.lewagon.com/)
- [Hackathon EduMais x Le Wagon](https://luma.com/16649a0q)

---

<div align="center">

## 🌦️ Alerta Clima

**Informação acessível. Comunidades preparadas. Tecnologia a serviço da vida.**

Acreditamos que a tecnologia, aliada à educação e à solidariedade, pode contribuir para a construção de comunidades mais seguras, inclusivas e resilientes.

**A informação que salva vidas precisa ser acessível a todos.**

Desenvolvido durante o **Hackathon EduMais x Le Wagon — IA, Educação e Favela | 2026.**

Rio de Janeiro, Brasil 🇧🇷

</div>
