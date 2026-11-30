# Sistema Web de Planejamento Financeiro

Projeto desenvolvido para a disciplina **Desenvolvimento Web II** — Engenharia de
Software, UNAERP. Implementa integralmente o escopo, os requisitos funcionais e
não funcionais e as regras de negócio descritos na documentação (ABNT) do
projeto.

## Tecnologias utilizadas

| Camada         | Tecnologia                                                    |
|----------------|----------------------------------------------------------------|
| Front-end      | HTML5, CSS3, JavaScript puro (ES6+), Chart.js (via CDN)        |
| Back-end       | PHP 8 puro (sem framework), API REST com padrão MVC            |
| Servidor       | Apache do WAMP (local) e InfinityFree (nuvem)                  |
| Banco de dados | MySQL via PDO: WAMP (local) e InfinityFree (nuvem), ambos administrados pelo phpMyAdmin |
| Autenticação   | Sessão do PHP + `password_hash` (bcrypt) para as senhas        |
| Ferramentas    | Git/GitHub, VS Code                                            |

## Arquitetura

API REST em PHP, separada do front-end. O front (HTML/JS) faz requisições
para `<site>/backend/...` (caminho relativo) e recebe JSON. No back-end, cada camada tem uma
responsabilidade:

```
navegador → backend/.htaccess → backend/index.php → Router → Controller → Service / Model → MySQL
                                                         └──────── resposta JSON ────────┘
```

- **Router** (`app/core/Router.php` + `app/routes.php`): liga cada URL e
  método HTTP a um método de controller.
- **Controllers** (`app/controllers/`): recebem a requisição, validam os dados
  e montam a resposta. Não escrevem SQL.
- **Models** (`app/models/`): todo o SQL fica aqui, um model por tabela.
- **Services** (`app/services/`): regras de negócio RN01 a RN09, sem acesso
  ao banco.

## Estrutura de pastas

```
web2_db/
├── .htaccess                   # a raiz do site serve a pasta frontend/
├── .gitignore                  # mantém a senha do banco da nuvem fora do Git
├── BANCO.sql                   # script que cria as tabelas no MySQL
├── README.md
├── frontend/                   # o que roda no navegador
│   ├── index.html              # tela de login
│   ├── cadastro.html, dashboard.html, lancamentos.html,
│   │   metas.html, orcamento.html, relatorios.html, perfil.html
│   ├── css/style.css           # visual, tema claro/escuro e animações
│   └── js/
│       ├── tema.js             # aplica o tema salvo ao abrir a página
│       ├── api.js              # chamadas à API e sessão do usuário
│       ├── nav.js              # menu lateral, troca de tema e navegação sem recarregar
│       └── (um script por tela: login, cadastro, dashboard, lancamentos…)
└── backend/                    # back-end em PHP
    ├── .htaccess               # manda toda requisição /backend/... para o index.php
    ├── index.php               # ponto de entrada único (front controller)
    └── app/                    # bloqueada para acesso direto pelo navegador
        ├── routes.php          # tabela de rotas
        ├── config/config.php   # conexão: MySQL local ou, fora do localhost, config.producao.php
        ├── config/config.producao.exemplo.php  # modelo da conexão da nuvem
        ├── core/               # Router, Request, Resposta, ErroHttp, Database, Auth
        ├── controllers/        # Auth, Categoria, Lancamento, Dashboard, Meta,
        │                       # Orcamento, Relatorio
        ├── models/             # Usuario, Categoria, Lancamento, Meta, Orcamento
        └── services/           # RegrasNegocio (RN01-RN09), MetaService
```

## Como executar (local, no WAMP)

Pré-requisito: WAMP ligado (ícone verde), com o projeto dentro da pasta `www`
do WAMP (ex.: `E:\wamp\www\web2_db`) e o módulo `rewrite_module` do Apache
ativo (ícone do WAMP → Apache → Apache modules). O nome da pasta pode ser
qualquer um: o front chama a API por caminho relativo.

1. **Banco:** abra o phpMyAdmin (`http://localhost/phpmyadmin`, usuário
   `root`, sem senha), clique em **Novo** e crie o banco
   `planejamento_financeiro` (agrupamento `utf8mb4_unicode_ci`). Com ele
   aberto, vá na aba **Importar**, selecione o arquivo `BANCO.sql` e clique em
   **Executar**. Ele cria as tabelas `usuarios`, `categorias`, `lancamentos`,
   `metas`, `aportes_meta` e `orcamentos`.
   Atenção: o script apaga e recria as tabelas, então rode só na primeira vez.
2. **Acesse:** `http://localhost/web2_db` e crie uma conta pela tela de cadastro.

Se o MySQL local tiver senha, preencha em `backend/app/config/config.php`.

## Deploy em nuvem (InfinityFree)

O site e o banco ficam hospedados gratuitamente no InfinityFree (PHP 8 +
MySQL + phpMyAdmin). O código detecta sozinho onde está rodando: no
`localhost` usa o MySQL do WAMP; em qualquer outro endereço usa
`backend/app/config/config.producao.php`.

1. **Conta e site:** crie a conta no InfinityFree e uma conta de hospedagem
   com um subdomínio gratuito. Em **PHP Version**, use PHP 8.1 ou superior.
2. **Banco:** no painel, em **MySQL Databases**, crie o banco. Anote
   *MySQL Hostname*, *Database Name*, *Username* e *Password*.
3. **Tabelas:** clique em **phpMyAdmin** ao lado do banco criado, aba
   **Importar**, selecione `BANCO.sql` e execute.
4. **Configuração:** copie `backend/app/config/config.producao.exemplo.php`
   para `config.producao.php` (mesma pasta) e preencha com os dados do passo 2.
5. **Upload:** no **File Manager** (ou FTP com o FileZilla), envie para a
   pasta `htdocs` o conteúdo do projeto: `.htaccess`, `frontend/` e
   `backend/` (incluindo o `config.producao.php`). Apague o `index2.html`
   padrão que vem no `htdocs`, se existir.
6. **Acesse** o endereço do site e crie uma conta.

Observações sobre a hospedagem gratuita:

- O banco do InfinityFree só aceita conexões do próprio servidor; não dá
  para conectar o WAMP local nele (por isso existe a detecção automática).
- Hospedagens gratuitas costumam bloquear os métodos `PUT` e `DELETE`. Por
  isso o front envia essas requisições como `POST` com `?_method=PUT` ou
  `?_method=DELETE` (`frontend/js/api.js`) e o back-end restaura o método
  original (`backend/app/core/Request.php`). A API continua aceitando `PUT` e
  `DELETE` diretos.
- O `config.producao.php` contém a senha do banco e está no `.gitignore`:
  ele vai para o servidor, mas nunca para o GitHub.

## Banco de dados

MySQL (WAMP no ambiente local, InfinityFree na nuvem), administrado pelo
phpMyAdmin. A estrutura completa está em `BANCO.sql`.

| Tabela         | O que guarda                                            |
|----------------|---------------------------------------------------------|
| `usuarios`     | Contas (nome, e-mail, senha em bcrypt, salário, moeda)  |
| `categorias`   | Categorias de receita/despesa de cada usuário           |
| `lancamentos`  | Receitas e despesas                                     |
| `metas`        | Metas financeiras (valor objetivo, valor inicial, prazo)|
| `aportes_meta` | Valores guardados em cada meta                          |
| `orcamentos`   | Limite de gasto por categoria em cada mês (um por mês)  |

Toda tabela de dados tem `usuario_id` (ou pertence a uma meta do usuário),
com chave estrangeira e exclusão em cascata. O banco começa vazio: as
categorias padrão são criadas pelo sistema no cadastro de cada usuário
(`CategoriaModel::criarPadrao`).

A conexão é feita em `backend/app/core/Database.php` (PDO), lendo os dados de
`backend/app/config/config.php`. Só os Models executam SQL, sempre com
*prepared statements*.

## Rotas da API

Todas as rotas ficam em `<site>/backend` (ex.:
`http://localhost/web2_db/backend/lancamentos`) e respondem em JSON. Exceto cadastro, login e
logout, todas exigem usuário logado.

| Método | Rota                         | O que faz                              |
|--------|------------------------------|----------------------------------------|
| POST   | `/auth/cadastro`             | Cria conta e já entra (RF01)           |
| POST   | `/auth/login`                | Entra no sistema (RF02)                |
| POST   | `/auth/logout`               | Sai do sistema (RF03)                  |
| GET/PUT| `/auth/perfil`               | Consulta e altera o perfil             |
| GET    | `/categorias`                | Lista as categorias do usuário (RF08)  |
| GET/POST | `/lancamentos`             | Histórico com filtros e cadastro (RF04, RF05, RF09, RF10) |
| PUT/DELETE | `/lancamentos/{id}`      | Edita e exclui lançamento (RF06, RF07) |
| GET    | `/dashboard`                 | Saldo, resumo do mês e gráfico (RF11-RF13) |
| GET/POST | `/metas`                   | Lista e cria metas (RF14, RF15, RF17, RF18) |
| DELETE | `/metas/{id}`                | Exclui meta                            |
| POST   | `/metas/{id}/aportes`        | Registra aporte na meta (RF16)         |
| GET/POST | `/orcamentos`              | Lista (com gasto do mês) e cria limites (RF19) |
| DELETE | `/orcamentos/{id}`           | Exclui limite                          |
| GET    | `/relatorios`                | Relatório por período (seção 20)       |
| GET    | `/relatorios/alertas`        | Alertas de orçamento e metas (RF20)    |

## Rastreabilidade com a documentação

Os caminhos do back-end abaixo são relativos a `backend/app/`.

- **RF01–RF03** (autenticação): `controllers/AuthController.php`
- **RF04–RF10** (controle financeiro): `controllers/LancamentoController.php`,
  `controllers/CategoriaController.php`
- **RF11–RF13** (dashboard): `controllers/DashboardController.php`
- **RF14–RF18** (metas financeiras): `controllers/MetaController.php`
- **RF19–RF20** (orçamento e alertas): `controllers/OrcamentoController.php`,
  `controllers/RelatorioController.php`
- **RN01–RN09** (todas as regras de negócio, com os mesmos nomes e fórmulas
  do documento): `services/RegrasNegocio.php`
- **RNF02/RNF03** (autenticação segura e isolamento dos dados por usuário):
  `core/Auth.php` — toda rota não pública exige sessão ativa e todas as
  consultas filtram por `usuario_id`, de modo que um usuário nunca acessa
  dados de outro
- **RNF01/RNF04** (interface responsiva e intuitiva): `frontend/css/style.css`
  (layout em grid, menu lateral vira barra superior em telas menores),
  com tema claro e escuro
- **RNF07** (validação de dados): validações tanto no front-end (atributos
  HTML `required`, `min`, `minlength`) quanto no back-end (cada controller
  valida os dados antes de gravar no banco)

## Sugestão para as seções pendentes da documentação (seções 17, 22, 25)

- **Seção 17 (Interface do Sistema)**: basta rodar o projeto e printar as
  telas listadas — todas já estão implementadas e funcionais.
- **Seção 22 (Cronograma)**: preencher as datas conforme o planejamento da
  equipe; o código já está pronto para servir de base às demonstrações.
- **Seção 25 (Segurança da Informação)**: pode citar o hash de senha com
  bcrypt (`password_hash`), sessão do PHP com cookie `HttpOnly`, consultas
  com *prepared statements* (proteção contra SQL injection) e isolamento de
  dados por usuário (`usuario_id` em todas as consultas).

## Exemplo de uso das regras de negócio (RN03–RN05, seção 18 da doc.)

Ao cadastrar a meta "Viagem para o Japão" com valor objetivo de R$ 20.000,00,
valor inicial de R$ 2.000,00 e prazo de 24 meses, o sistema calcula
automaticamente: valor restante de R$ 18.000,00 e valor mensal necessário de
R$ 750,00 — exatamente como no exemplo da documentação.
