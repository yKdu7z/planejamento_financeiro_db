# Sistema Web de Planejamento Financeiro

**Desenvolvimento, documentação e implantação (deploy) de aplicação web full-stack** — Documentação final apresentada à disciplina de Desenvolvimento Web II do curso de Engenharia de Software, da Universidade de Ribeirão Preto, como requisito parcial de avaliação, contemplando a publicação do sistema e do banco de dados em ambiente de nuvem.

- **Aplicação em produção:** https://planejamento-financeiro.free.nf
- **Repositório no GitHub:** https://github.com/yKdu7z/planejamento_financeiro_db

> Este README espelha a documentação em PDF entregue na disciplina.

## 1. IDENTIFICAÇÃO DO PROJETO

**Quadro 1 – Identificação do projeto**

| Item | Informação |
|---|---|
| Nome do sistema | Sistema Web de Planejamento Financeiro |
| Disciplina | Desenvolvimento Web II |
| Curso | Engenharia de Software |
| Instituição | Universidade de Ribeirão Preto (UNAERP) |
| Professor | Thiago Nicola Cajuela Garcia |
| Integrantes (RA) | Bárbara Garcia de Figueiredo (841308); Bianca Medina (842786); Carlos Eduardo Michelle Marques (842844) |
| URL de produção | https://planejamento-financeiro.free.nf |
| Repositório (GitHub) | https://github.com/yKdu7z/planejamento_financeiro_db |
| Hospedagem | InfinityFree (plano gratuito), com banco de dados MySQL em nuvem |

## 2. VISÃO GERAL E ESCOPO

### 2.1 Descrição do sistema

O sistema permite que usuários realizem o controle de suas receitas e despesas, acompanhem sua situação financeira por meio de um dashboard e estabeleçam metas financeiras de curto, médio e longo prazo. Seu diferencial está na combinação entre controle financeiro simples e planejamento de metas, com cálculo automático do valor necessário para alcançá-las.

A aplicação é full-stack, com front-end em HTML, CSS e JavaScript, back-end em PHP no padrão MVC expondo uma API REST, e banco de dados MySQL hospedado em nuvem. Ela está publicada e pode ser acessada por HTTPS no endereço abaixo; o código-fonte, o script do banco e os diagramas estão no repositório do GitHub.

https://planejamento-financeiro.free.nf

https://github.com/yKdu7z/planejamento_financeiro_db

### 2.2 Problema

Muitas pessoas não sabem para onde vai o próprio dinheiro e têm dificuldade em transformar objetivos (uma viagem, uma reserva de emergência, a compra de um bem) em um plano concreto. Questão central: como auxiliar usuários a organizar sua vida financeira e, ao mesmo tempo, planejar e acompanhar objetivos financeiros futuros?

### 2.3 Justificativa

Uma ferramenta que permita controlar receitas e despesas e transformar essas informações em planejamento financeiro contribui para a educação financeira do usuário, tornando visível sua real situação econômica e facilitando a tomada de decisões. Ao calcular automaticamente quanto é necessário poupar por mês para atingir um objetivo, o sistema reduz a barreira técnica do planejamento. A publicação em nuvem torna a ferramenta acessível de qualquer dispositivo conectado à internet, sem necessidade de instalação.

### 2.4 Objetivos

Objetivo geral: desenvolver e publicar na internet um sistema web de planejamento financeiro pessoal que permita controlar receitas e despesas e auxiliar o usuário no planejamento e acompanhamento de metas financeiras, com os dados armazenados em banco de dados em nuvem.

Objetivos específicos:

- permitir o cadastro, a edição e a exclusão de receitas e despesas, organizadas por categoria;
- disponibilizar histórico de movimentações com filtros;
- apresentar as informações financeiras de forma visual (dashboard e gráficos);
- permitir criar, editar e excluir metas financeiras e registrar aportes;
- calcular o valor mensal necessário para atingir cada meta e acompanhar seu progresso;
- permitir o estabelecimento de limites de gastos por categoria e emitir alertas;
- disponibilizar relatórios financeiros simples;
- publicar o sistema em ambiente de nuvem, com banco de dados hospedado e acesso por HTTPS.

### 2.5 Público-alvo

O sistema é destinado a pessoas que desejam organizar suas finanças pessoais, controlar seus gastos e estabelecer objetivos financeiros, independentemente de seu nível de conhecimento sobre educação financeira.

### 2.6 Escopo do projeto

Funcionalidades incluídas:

- **Autenticação**: cadastro de usuário, login com senha criptografada, logout e gerenciamento do perfil;
- **Lançamentos (CRUD completo)**: cadastro, listagem com filtros (período, tipo e categoria), edição e exclusão de receitas e despesas;
- **Metas financeiras (CRUD completo)**: cadastro, listagem, edição e exclusão de metas, registro de aportes, cálculo do valor mensal necessário, progresso e situação;
- **Orçamento**: limite mensal de gastos por categoria, com acompanhamento e alertas;
- **Dashboard e relatórios**: saldo, totais do mês, comparação com o mês anterior, gráficos, evolução do saldo e progresso das metas;
- **Disponibilização**: aplicação publicada na nuvem com HTTPS e banco MySQL em nuvem.

Fora do escopo: integração com bancos (Open Finance) e importação de extratos; aplicativo móvel nativo (o acesso por celular é feito pela interface web responsiva); cadastro de categorias personalizadas (cada usuário recebe um conjunto padrão); compartilhamento de conta entre usuários; recuperação de senha e notificações por e-mail; gestão de investimentos e conversão entre moedas.

### 2.7 Requisitos funcionais

**Quadro 2 – Requisitos funcionais**

| Código | Requisito |
|---|---|
| RF01 | O sistema deverá permitir o cadastro de usuários. |
| RF02 | O sistema deverá permitir o login de usuários. |
| RF03 | O sistema deverá permitir o logout de usuários. |
| RF04 | O sistema deverá permitir cadastrar receitas. |
| RF05 | O sistema deverá permitir cadastrar despesas. |
| RF06 | O sistema deverá permitir editar lançamentos financeiros. |
| RF07 | O sistema deverá permitir excluir lançamentos financeiros. |
| RF08 | O sistema deverá permitir categorizar despesas. |
| RF09 | O sistema deverá permitir consultar o histórico financeiro. |
| RF10 | O sistema deverá permitir filtrar lançamentos por período. |
| RF11 | O sistema deverá calcular o saldo financeiro do usuário. |
| RF12 | O sistema deverá apresentar um dashboard financeiro. |
| RF13 | O sistema deverá apresentar gráficos relacionados aos gastos. |
| RF14 | O sistema deverá permitir cadastrar metas financeiras. |
| RF15 | O sistema deverá permitir definir o valor e o prazo de uma meta. |
| RF16 | O sistema deverá calcular o valor necessário para atingir uma meta. |
| RF17 | O sistema deverá apresentar o progresso das metas. |
| RF18 | O sistema deverá indicar a situação atual de uma meta. |
| RF19 | O sistema deverá permitir definir limites de gastos por categoria. |
| RF20 | O sistema deverá alertar o usuário quando um limite estiver próximo de ser atingido. |
| RF21 | O sistema deverá permitir editar e excluir metas financeiras. |

### 2.8 Requisitos não funcionais

**Quadro 3 – Requisitos não funcionais**

| Código | Requisito |
|---|---|
| RNF01 | O sistema deverá possuir interface responsiva. |
| RNF02 | O sistema deverá possuir autenticação segura, com senhas armazenadas como hash. |
| RNF03 | Os dados de cada usuário deverão ser protegidos contra acesso de outros usuários. |
| RNF04 | O sistema deverá possuir interface intuitiva. |
| RNF05 | O sistema deverá funcionar nos principais navegadores modernos. |
| RNF06 | O sistema deverá apresentar informações financeiras de forma clara. |
| RNF07 | O sistema deverá validar os dados no front-end e no back-end, prevenindo SQL Injection e XSS. |
| RNF08 | O sistema deverá manter consistência dos dados armazenados. |
| RNF09 | O sistema deverá estar publicado na internet, em hospedagem na nuvem, com acesso por HTTPS. |
| RNF10 | Os dados deverão ser armazenados em banco relacional em nuvem, com tabelas e colunas em snake_case. |
| RNF11 | Nenhuma credencial real poderá ser publicada no repositório. |

### 2.9 Regras de negócio

As regras de negócio estão centralizadas na classe RegrasNegocio (camada Services), sem acesso ao banco de dados, o que facilita o teste e a manutenção dos cálculos.

**Quadro 4 – Regras de negócio**

| Regra | Descrição e fórmula |
|---|---|
| RN01 – Saldo | Saldo = Receitas − Despesas (todo o histórico do usuário). |
| RN02 – Economia | Economia do período = Receitas − Despesas do período. |
| RN03 – Valor restante | Valor restante = Valor objetivo − Valor acumulado (valor inicial + aportes); nunca negativo. |
| RN04 – Valor mensal | Valor mensal = Valor restante ÷ Meses restantes até a data limite; se o prazo venceu ou termina no mês atual, é o valor restante integral. |
| RN05 – Progresso | Progresso (%) = Valor acumulado ÷ Valor objetivo × 100, limitado a 100%. |
| RN06 – Limite de gastos | Compara o gasto da categoria no mês e ano do orçamento com o limite. |
| RN07 – Alerta de orçamento | “Próximo do limite” a partir de 80% do limite; “ultrapassado” acima de 100%. |
| RN08 – Meta no planejamento | Valor acumulado ≥ valor esperado, sendo Valor esperado = Valor inicial + (Objetivo − Inicial) × (Dias decorridos ÷ Duração). |
| RN09 – Meta atrasada | Valor acumulado abaixo do esperado ou prazo vencido; se o acumulado atinge o objetivo, a meta é concluída. |

Exemplo (RN03 e RN04): a meta “Viagem para o Japão”, com valor objetivo de R$ 20.000, valor inicial de R$ 2.000 e prazo de 24 meses, tem valor restante de R$ 18.000 e exige R$ 750 por mês. Após um aporte de R$ 750, o restante cai para R$ 17.250 e o valor mensal é recalculado para R$ 718,75 (Figura 13).

## 3. ARQUITETURA DO SISTEMA

### 3.1 Visão geral

O sistema adota arquitetura em camadas, com front-end e back-end separados que se comunicam por uma API REST no formato JSON. O back-end segue o padrão MVC: todas as requisições passam por um ponto de entrada único (front controller), que as encaminha ao roteador; cada camada tem uma responsabilidade bem definida:

- **Rotas (Router + routes.php)**: associam cada URL e método HTTP a um método de controller;
- **Controllers**: recebem a requisição, validam os dados e montam a resposta, sem escrever SQL;
- **Models**: concentram todo o acesso ao banco, um por tabela, com PDO e consultas preparadas;
- **Services**: regras de negócio (RN01 a RN09) e enriquecimento das metas, sem acesso ao banco;
- **View**: o front-end (páginas HTML e JavaScript), que consome a API e exibe os dados;
- **Core**: classes de apoio (Request, Resposta, ErroHttp, Database e Auth).

### 3.2 Diagrama de arquitetura

A Figura 1 mostra a comunicação entre o cliente (navegador), o servidor (back-end MVC no InfinityFree) e o banco de dados MySQL em nuvem. O navegador acessa o site por HTTPS; o .htaccess da raiz entrega as páginas da pasta frontend/ e direciona as chamadas a /backend/ para o index.php, que lê as credenciais do arquivo .env e consulta o banco por meio do PDO.

**Figura 1 – Diagrama de arquitetura (cliente, servidor e banco de dados em nuvem)**

![Figura 1 – Diagrama de arquitetura (cliente, servidor e banco de dados em nuvem)](docs/arquitetura.png)

### 3.3 Estrutura de diretórios

**Quadro 5 – Estrutura de diretórios do projeto**

| Caminho | Conteúdo |
|---|---|
| /.htaccess | Serve a pasta frontend/ na raiz do site e bloqueia o acesso ao .env. |
| /.env.example | Modelo das variáveis de ambiente do banco (o .env real não vai para o GitHub). |
| /README.md | Espelho desta documentação. |
| /docs/ | schema.sql (criação do banco), der.png, arquitetura.png e evidencias/ (capturas de tela). |
| /frontend/ | Páginas HTML (login, cadastro, dashboard, lançamentos, metas, orçamento, relatórios, perfil) e css/style.css. |
| /frontend/js/ | Um script por tela; api.js centraliza as chamadas à API, a sessão e o escape de HTML. |
| /backend/index.php | Ponto de entrada único (front controller) da API. |
| /backend/.htaccess | Encaminha todas as requisições /backend/... para o index.php. |
| /backend/app/routes.php | Tabela de rotas da API. |
| /backend/app/config/ | config.php: lê o .env (ou usa o MySQL local do WAMP). |
| /backend/app/core/ | Router, Request, Resposta, ErroHttp, Database (PDO) e Auth (sessão). |
| /backend/app/controllers/ | Auth, Categoria, Lancamento, Dashboard, Meta, Orcamento e Relatorio. |
| /backend/app/models/ | Usuario, Categoria, Lancamento, Meta e Orcamento (todo o SQL). |
| /backend/app/services/ | RegrasNegocio (RN01 a RN09) e MetaService. |
| /backend/app/.htaccess | Bloqueia o acesso direto ao código pelo navegador. |

### 3.4 Tecnologias utilizadas

**Quadro 6 – Tecnologias por camada**

| Camada | Tecnologia |
|---|---|
| Front-end | HTML5, CSS3, JavaScript (ES6+) sem framework e Chart.js 4.4.1 (gráficos, via CDN). |
| Back-end | PHP 8 sem framework, padrão MVC com API REST. |
| Banco de dados | MySQL acessado via PDO e administrado pelo phpMyAdmin (MySQL 8.4 do WAMP no ambiente local e MySQL do InfinityFree em nuvem). |
| Servidor | Apache com reescrita de URLs (.htaccess): WAMP no local e InfinityFree em produção. |
| Hospedagem | InfinityFree, plano gratuito, subdomínio planejamento-financeiro.free.nf com HTTPS. |
| Autenticação | Sessão do PHP e hash de senha com bcrypt (password_hash). |
| Ferramentas | Git/GitHub, VS Code, phpMyAdmin e gerenciador de arquivos do InfinityFree. |

### 3.5 Justificativa da escolha da linguagem PHP

A linguagem PHP foi escolhida, em primeiro lugar, por ter sido a linguagem de back-end trabalhada nas aulas, o que permitiu aplicar diretamente o conteúdo da disciplina. Além disso, apresenta vantagens técnicas e práticas para um projeto deste porte:

- **Melhor custo-benefício**: é gratuito e praticamente todas as hospedagens, inclusive as gratuitas, oferecem PHP com MySQL, o que permitiu publicar sem custo;
- **Facilidade de aprendizado e de uso**: sintaxe simples e sem etapa de compilação ou build;
- **Deploy simples**: publicar consiste em copiar os arquivos para o servidor;
- **Feito para a web**: traz nativamente sessões, criptografia de senha (password_hash), JSON e acesso a banco com o PDO, sem bibliotecas externas;
- **Linguagem moderna**: a versão 8 oferece tipagem, a expressão match e o modo strict_types, utilizados no código;
- **Comunidade e documentação**: ampla documentação oficial, inclusive em português.

Optou-se pelo PHP sem framework para manter o projeto leve, compatível com hospedagens gratuitas e para evidenciar os fundamentos estudados, como roteamento, MVC e acesso ao banco.

### 3.6 Justificativa da escolha do banco de dados MySQL

O MySQL também foi escolhido por ter sido o banco utilizado nas aulas, administrado pelo phpMyAdmin e já integrado ao WAMP. Outras vantagens para este sistema:

- **Modelo relacional adequado**: os dados são naturalmente relacionados (um usuário possui lançamentos, metas, orçamentos e categorias);
- **Precisão em valores financeiros**: o tipo DECIMAL(12,2) armazena valores monetários de forma exata, sem erros de arredondamento;
- **Integridade dos dados**: o InnoDB garante chaves estrangeiras, transações e restrições de unicidade;
- **Gratuito e amplamente disponível**: oferecido pelo InfinityFree, o que viabilizou o banco em nuvem sem custo;
- **Integração nativa com o PHP**: acesso pelo PDO, com consultas preparadas;
- **Administração simples**: o phpMyAdmin permite criar o banco, importar o schema.sql e exportar cópias de segurança.

## 4. MODELAGEM DO BANCO DE DADOS

### 4.1 Diagrama Entidade-Relacionamento (DER)

O banco é composto por seis tabelas, criadas pelo script docs/schema.sql, o mesmo utilizado no ambiente local e na nuvem. Todas as tabelas, colunas, chaves primárias (id) e estrangeiras (*_id) seguem o padrão snake_case. As tabelas usam o mecanismo InnoDB e a codificação utf8mb4. A Figura 2 apresenta o DER.

**Figura 2 – Diagrama Entidade-Relacionamento (DER)**

![Figura 2 – Diagrama Entidade-Relacionamento (DER)](docs/der.png)

Relacionamentos: usuarios 1:N categorias, lancamentos, metas e orcamentos; categorias 1:N lancamentos e orcamentos; metas 1:N aportes_meta.

### 4.2 Dicionário de dados

**Quadro 7 – Tabela usuarios**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador do usuário. |
| nome | VARCHAR(100) | NOT NULL | Nome completo. |
| email | VARCHAR(150) | NOT NULL, UNIQUE | E-mail de acesso. |
| senha | VARCHAR(255) | NOT NULL | Hash bcrypt da senha. |
| salario | DECIMAL(12,2) | NOT NULL, DEFAULT 0.00 | Salário ou renda mensal. |
| moeda | VARCHAR(3) | NOT NULL, DEFAULT 'BRL' | Moeda de exibição. |
| criado_em | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Data de criação. |

**Quadro 8 – Tabela categorias**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador da categoria. |
| usuario_id | INT UNSIGNED | NOT NULL, FK → usuarios.id, ON DELETE CASCADE | Dono da categoria. |
| nome | VARCHAR(60) | NOT NULL | Nome da categoria. |
| tipo | ENUM('receita','despesa') | NOT NULL | Tipo da categoria. |

**Quadro 9 – Tabela lancamentos**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador do lançamento. |
| usuario_id | INT UNSIGNED | NOT NULL, FK → usuarios.id, ON DELETE CASCADE | Dono do lançamento. |
| categoria_id | INT UNSIGNED | NULL, FK → categorias.id, ON DELETE SET NULL | Categoria (opcional). |
| descricao | VARCHAR(150) | NOT NULL | Descrição da movimentação. |
| valor | DECIMAL(12,2) | NOT NULL (> 0 validado na API) | Valor. |
| data | DATE | NOT NULL | Data da movimentação. |
| tipo | ENUM('receita','despesa') | NOT NULL | Receita ou despesa. |
| criado_em | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Data de registro. |

**Quadro 10 – Tabela metas**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador da meta. |
| usuario_id | INT UNSIGNED | NOT NULL, FK → usuarios.id, ON DELETE CASCADE | Dono da meta. |
| nome | VARCHAR(100) | NOT NULL | Nome da meta. |
| valor_objetivo | DECIMAL(12,2) | NOT NULL (> 0 validado na API) | Valor a alcançar. |
| valor_inicial | DECIMAL(12,2) | NOT NULL, DEFAULT 0.00 | Valor já guardado no início. |
| data_inicio | DATE | NOT NULL | Início da meta. |
| data_limite | DATE | NOT NULL (> data_inicio validado na API) | Prazo final. |
| criado_em | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Data de cadastro. |

**Quadro 11 – Tabela aportes_meta**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador do aporte. |
| meta_id | INT UNSIGNED | NOT NULL, FK → metas.id, ON DELETE CASCADE | Meta que recebeu o aporte. |
| valor | DECIMAL(12,2) | NOT NULL (> 0 validado na API) | Valor guardado. |
| data | DATE | NOT NULL | Data do aporte. |
| criado_em | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Data de registro. |

**Quadro 12 – Tabela orcamentos**

| Coluna | Tipo | Restrições | Descrição |
|---|---|---|---|
| id | INT UNSIGNED | PK, NOT NULL, AUTO_INCREMENT | Identificador do orçamento. |
| usuario_id | INT UNSIGNED | NOT NULL, FK → usuarios.id, ON DELETE CASCADE | Dono do orçamento. |
| categoria_id | INT UNSIGNED | NOT NULL, FK → categorias.id, ON DELETE CASCADE | Categoria limitada. |
| mes | TINYINT UNSIGNED | NOT NULL | Mês de vigência (1 a 12). |
| ano | SMALLINT UNSIGNED | NOT NULL | Ano de vigência. |
| limite | DECIMAL(12,2) | NOT NULL (> 0 validado na API) | Limite de gastos. |
| criado_em | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Data de cadastro. |

Restrição composta: orcamentos possui UNIQUE (usuario_id, categoria_id, mes, ano), que impede dois orçamentos para a mesma categoria no mesmo mês; a API responde 409 nesse caso. As categorias padrão (Salário, Freelance, Outras receitas, Alimentação, Transporte, Moradia, Lazer, Saúde, Educação e Outras despesas) são criadas automaticamente no cadastro de cada usuário.

## 5. DOCUMENTAÇÃO DE ROTAS (API REST)

Todas as rotas ficam em https://planejamento-financeiro.free.nf/backend e trocam dados em JSON. A autenticação é feita por sessão do PHP (cookie HttpOnly criado no login). Em rotas que exigem autenticação, uma requisição sem sessão recebe 401; rota inexistente recebe 404; método não permitido, 405; erros de validação, 400, sempre no formato {"erro": "mensagem"}.

Como hospedagens gratuitas podem bloquear PUT e DELETE, o front-end envia essas requisições como POST com o parâmetro _method (por exemplo, POST /lancamentos/7?_method=DELETE); o back-end restaura o método original antes do roteamento e também aceita PUT e DELETE diretamente.

**Quadro 13 – Rotas da API**

| Método e rota | Parâmetros esperados | Auth. | Resposta esperada |
|---|---|---|---|
| POST /auth/cadastro | Corpo: nome, email, senha (mín. 6); salario e moeda opcionais | Não | 201 {usuario}; 400 dados inválidos; 409 e-mail já cadastrado |
| POST /auth/login | Corpo: email, senha | Não | 200 {usuario}; 401 credenciais inválidas |
| POST /auth/logout | — | Não | 200 {mensagem} |
| GET /auth/perfil | — | Sim | 200 {id, nome, email, salario, moeda, criado_em} |
| PUT /auth/perfil | Corpo (opcionais): nome, salario, moeda, senha | Sim | 200 {mensagem}; 400 |
| GET /categorias | Query (opcional): tipo = receita \| despesa | Sim | 200 [categorias] |
| GET /lancamentos | Query (opcionais): data_inicio, data_fim, categoria_id, tipo | Sim | 200 [lançamentos com categoria_nome] |
| POST /lancamentos | Corpo: descricao, valor (> 0), data, tipo; categoria_id opcional | Sim | 201 {id}; 400 |
| PUT /lancamentos/{id} | URL: id. Corpo: campos a alterar | Sim | 200 {mensagem}; 400; 404 |
| DELETE /lancamentos/{id} | URL: id | Sim | 200 {mensagem}; 404 |
| GET /dashboard | — | Sim | 200 {saldoAtual, totalReceitas, totalDespesas, economiaDoMes, comparacaoMesAnterior, despesasPorCategoria} |
| GET /metas | — | Sim | 200 [metas com valor_acumulado, valor_restante, valor_mensal_necessario, progresso_percentual, situacao] |
| POST /metas | Corpo: nome, valor_objetivo (> 0), data_inicio, data_limite; valor_inicial opcional | Sim | 201 {id}; 400 |
| PUT /metas/{id} | URL: id. Corpo: campos a alterar | Sim | 200 {mensagem, meta}; 400; 404 |
| DELETE /metas/{id} | URL: id | Sim | 200 {mensagem}; 404 |
| POST /metas/{id}/aportes | URL: id. Corpo: valor (> 0); data opcional | Sim | 201 {id, meta}; 400; 404 |
| GET /orcamentos | Query (opcionais): mes, ano | Sim | 200 [orçamentos com gastoRealizado, limite, percentual, status] |
| POST /orcamentos | Corpo: categoria_id, mes, ano, limite (> 0) | Sim | 201 {id}; 400; 409 já existe no mês |
| DELETE /orcamentos/{id} | URL: id | Sim | 200 {mensagem}; 404 |
| GET /relatorios | Query (opcionais): data_inicio, data_fim | Sim | 200 {totalReceitas, totalDespesas, gastosPorCategoria, evolucaoMensal, progressoMetas} |
| GET /relatorios/alertas | — | Sim | 200 [{tipo, mensagem}] |

## 6. GUIA DE IMPLANTAÇÃO (DEPLOY)

### 6.1 Plataforma escolhida

Os critérios foram custo zero, suporte nativo a PHP e MySQL (para aproveitar o código), suporte a .htaccess e administração do banco pelo phpMyAdmin. O InfinityFree atende a todos em um único serviço. O Supabase também foi avaliado, mas oferece PostgreSQL, o que exigiria adaptar as consultas (DATE_FORMAT, MONTH, YEAR e o tratamento do erro 1062) e usar outra hospedagem para o PHP.

### 6.2 Variáveis de ambiente

As credenciais do banco são lidas do arquivo .env, na raiz do projeto, que nunca é enviado ao GitHub (está no .gitignore) e é bloqueado para acesso pelo navegador. O repositório traz o modelo .env.example. Sem .env, o sistema usa o MySQL local do WAMP.

**Quadro 14 – Variáveis de ambiente**

| Variável | Descrição | Exemplo |
|---|---|---|
| DB_HOST | Servidor MySQL | sql201.infinityfree.com |
| DB_PORT | Porta do MySQL | 3306 |
| DB_NAME | Nome do banco | if0_43574126_financeiro |
| DB_USER | Usuário do banco | if0_43574126 |
| DB_PASS | Senha do banco | (não divulgada) |

### 6.3 Passo a passo para publicar

1. **Criar a hospedagem**: no painel do InfinityFree, criar uma conta de hospedagem gratuita com um subdomínio (neste projeto, planejamento-financeiro.free.nf).
2. **Criar o banco**: em MySQL Databases, criar o banco e anotar MySQL Hostname, Database Name, Username e Password.
3. **Importar o schema**: clicar em phpMyAdmin ao lado do banco, abrir a aba Importar, selecionar docs/schema.sql e executar (são criadas as seis tabelas).
4. **Configurar o .env**: copiar .env.example para .env e preencher DB_HOST, DB_PORT, DB_NAME, DB_USER e DB_PASS com os dados do passo 2.
5. **Enviar os arquivos**: no File Manager, abrir a pasta htdocs e enviar .htaccess, .env e as pastas frontend/ e backend/ (a opção Upload & Unzip aceita um ZIP com esses itens).
6. **Testar**: acessar https://planejamento-financeiro.free.nf, criar uma conta e cadastrar um lançamento. Se aparecer erro de banco, conferir os dados do .env.

### 6.4 Execução local

1. Instalar o WAMP e ativar o rewrite_module do Apache.
2. Copiar o projeto para uma pasta dentro de www (por exemplo, www/web2_db).
3. No phpMyAdmin local, criar o banco planejamento_financeiro e importar docs/schema.sql.
4. Acessar http://localhost/web2_db (sem .env, o sistema usa root sem senha no localhost).

### 6.5 Adaptações para a hospedagem

- **Caminhos relativos**: o front-end chama a API pelo caminho relativo backend/ e o back-end descobre a pasta em que está instalado, funcionando em localhost/web2_db e na raiz do domínio;
- **Métodos HTTP**: PUT e DELETE enviados como POST com _method (seção 5);
- **HTTPS**: certificado fornecido pelo provedor.

### 6.6 Limitações do ambiente gratuito

- o plano gratuito possui limites de recursos e não garante disponibilidade, sendo adequado para fins acadêmicos;
- o provedor usa uma verificação anti-robô na primeira visita, transparente para quem acessa pelo navegador;
- não há publicação automática a partir do GitHub: alterações são enviadas pelo File Manager;
- para migrar a outro provedor com PHP e MySQL, basta importar o schema.sql e ajustar o .env.

## 7. EVIDÊNCIAS DE FUNCIONAMENTO

As capturas a seguir foram feitas em 2 de dezembro de 2026, na aplicação publicada em https://planejamento-financeiro.free.nf, conectada ao banco MySQL em nuvem, com uma conta de demonstração e dados fictícios.

### 7.1 Testes realizados em produção

**Quadro 15 – Testes realizados no ambiente de produção**

| Teste | Resultado obtido | Situação |
|---|---|---|
| Acesso ao endereço publicado | Página carregada por HTTPS | Aprovado |
| API sem login | Resposta 401 em JSON | Aprovado |
| Login com senha errada | Resposta 401 | Aprovado |
| Acesso a .env, .env.example e backend/app | Bloqueado pelo servidor (sem conteúdo / 403) | Aprovado |
| Cadastro e login de usuário | Conta criada, sessão iniciada e categorias padrão geradas | Aprovado |
| CRUD de lançamentos | Cadastro (201), listagem, edição (200) e exclusão (200) gravados no banco | Aprovado |
| CRUD de metas | Cadastro (201), listagem, edição (200), edição inválida (400), exclusão (200) e meta excluída (404) | Aprovado |
| Aporte em meta | Valor acumulado atualizado | Aprovado |
| Orçamento duplicado no mês | Recusado com 409 | Aprovado |
| Proteção contra XSS | Descrição com código HTML exibida como texto, sem executar | Aprovado |
| Dashboard, relatórios e alertas | Respostas 200 com os totais calculados | Aprovado |
| Logout | Sessão encerrada; nova consulta retorna 401 | Aprovado |

### 7.2 Autenticação

**Figura 3 – Telas de login (à esquerda) e de cadastro de usuário (à direita)**

![Figura 3 – Telas de login (à esquerda) e de cadastro de usuário (à direita)](docs/evidencias/01-login-e-cadastro.png)

### 7.3 Dashboard

Após o login, o dashboard mostra saldo (RN01), receitas, despesas e economia do mês (RN02), a comparação com o mês anterior, o gráfico de despesas por categoria e os alertas.

**Figura 4 – Dashboard**

![Figura 4 – Dashboard](docs/evidencias/02-dashboard.png)

### 7.4 CRUD de lançamentos

**Figura 5 – Listagem de lançamentos com filtros**

![Figura 5 – Listagem de lançamentos com filtros](docs/evidencias/03-lancamentos-listagem.png)

**Figura 6 – Cadastro: formulário de novo lançamento (“Conta de luz”, R$ 180,00)**

![Figura 6 – Cadastro: formulário de novo lançamento (“Conta de luz”, R$ 180,00)](docs/evidencias/04-lancamento-cadastro.png)

**Figura 7 – Lançamento cadastrado (primeira linha da lista)**

![Figura 7 – Lançamento cadastrado (primeira linha da lista)](docs/evidencias/05-lancamento-cadastrado.png)

**Figura 8 – Edição: valor alterado para R$ 195,40**

![Figura 8 – Edição: valor alterado para R$ 195,40](docs/evidencias/06-lancamento-edicao.png)

**Figura 9 – Lançamento editado (primeira linha com o novo valor)**

![Figura 9 – Lançamento editado (primeira linha com o novo valor)](docs/evidencias/07-lancamento-editado.png)

**Figura 10 – Exclusão: após confirmar, o lançamento “Conta de luz” deixa a lista**

![Figura 10 – Exclusão: após confirmar, o lançamento “Conta de luz” deixa a lista](docs/evidencias/08-lancamento-excluido.png)

### 7.5 CRUD de metas

**Figura 11 – Listagem de metas com progresso e situação**

![Figura 11 – Listagem de metas com progresso e situação](docs/evidencias/09-metas-listagem.png)

**Figura 12 – Edição de meta: valor objetivo da “Reserva de emergência” alterado para R$ 8.000**

![Figura 12 – Edição de meta: valor objetivo da “Reserva de emergência” alterado para R$ 8.000](docs/evidencias/10-meta-edicao.png)

**Figura 13 – Meta editada, com restante e valor mensal recalculados**

![Figura 13 – Meta editada, com restante e valor mensal recalculados](docs/evidencias/11-meta-editada.png)

### 7.6 Orçamento, relatórios e perfil

**Figura 14 – Orçamento mensal com limites próximos e ultrapassados (RN06 e RN07)**

![Figura 14 – Orçamento mensal com limites próximos e ultrapassados (RN06 e RN07)](docs/evidencias/12-orcamento.png)

**Figura 15 – Relatórios: totais, evolução do saldo, gastos por categoria e progresso das metas**

![Figura 15 – Relatórios: totais, evolução do saldo, gastos por categoria e progresso das metas](docs/evidencias/13-relatorios.png)

**Figura 16 – Perfil do usuário**

![Figura 16 – Perfil do usuário](docs/evidencias/14-perfil.png)

**Figura 17 – Dashboard em tela de celular (layout responsivo)**

![Figura 17 – Dashboard em tela de celular (layout responsivo)](docs/evidencias/15-dashboard-celular.png)

## 8. SEGURANÇA DA INFORMAÇÃO

- **Senhas**: armazenadas apenas como hash bcrypt (password_hash) e verificadas com password_verify; nunca gravadas nem retornadas em texto;
- **Sessão**: cookie HttpOnly e SameSite=Lax, identificador regenerado a cada login; rotas protegidas retornam 401 sem sessão;
- **Isolamento de dados**: todas as consultas filtram pelo usuário autenticado;
- **SQL Injection**: todo acesso ao banco usa prepared statements com PDO;
- **XSS**: todo texto vindo do usuário ou do servidor passa pela função escaparHtml (api.js) antes de ser inserido na página;
- **Validação**: campos obrigatórios, senha mínima de 6 caracteres, valores maiores que zero, tipos permitidos e coerência de datas validados no back-end e no front-end;
- **Credenciais**: banco configurado pelo .env, fora do GitHub e bloqueado no servidor;
- **Código-fonte**: pasta backend/app bloqueada ao navegador; requisições só pelo index.php;
- **HTTPS**: comunicação criptografada em produção;
- **Integridade**: chaves estrangeiras e exclusão em cascata.

Como evolução, recomenda-se proteção contra CSRF por token e limitação de tentativas de login.

## 9. RISCOS DO PROJETO

**Quadro 16 – Riscos e medidas adotadas**

| Risco | Impacto | Medida adotada |
|---|---|---|
| Indisponibilidade da hospedagem gratuita | Sistema fora do ar | Código e schema.sql no GitHub, permitindo republicar em outro provedor. |
| Exposição da senha do banco | Acesso indevido aos dados | Senha apenas no .env, fora do Git e bloqueado pelo servidor. |
| Bloqueio de PUT e DELETE | Edição e exclusão sem funcionar | Envio como POST com _method. |
| Injeção de código (XSS / SQL) | Roubo de sessão ou de dados | Escape de HTML no front-end e prepared statements no back-end. |
| Perda de dados | Perda do histórico | Estrutura recriável pelo schema.sql e exportação pelo phpMyAdmin. |
| Diferença entre ambientes | Erros só em produção | Mesmo schema nos dois ambientes e testes em produção. |

## 10. CONCLUSÃO

O sistema desenvolvido auxilia usuários na organização da vida financeira, unindo controle de receitas e despesas a um planejamento de metas concreto e mensurável. A aplicação implementa os requisitos funcionais e não funcionais, as regras de negócio e dois CRUDs completos (lançamentos e metas), com back-end em PHP no padrão MVC e banco relacional em snake_case.

Com a publicação em https://planejamento-financeiro.free.nf, o sistema deixou de depender do ambiente local e passou a estar disponível na internet, com banco de dados em nuvem, credenciais protegidas por variáveis de ambiente e todas as funcionalidades verificadas no ambiente de produção. O projeto serve tanto como ferramenta útil ao usuário final quanto como demonstração prática do ciclo completo de desenvolvimento, documentação e implantação de software trabalhado na disciplina.

## Referências

- ASSOCIAÇÃO BRASILEIRA DE NORMAS TÉCNICAS. NBR 14724: informação e documentação: trabalhos acadêmicos: apresentação. Rio de Janeiro: ABNT, 2011.
- ASSOCIAÇÃO BRASILEIRA DE NORMAS TÉCNICAS. NBR 6023: informação e documentação: referências: elaboração. Rio de Janeiro: ABNT, 2018.
- CHART.JS. Chart.js Documentation. Disponível em: https://www.chartjs.org/docs/. Acesso em: 5 out. 2026.
- INFINITYFREE. Free Web Hosting with PHP and MySQL. Disponível em: https://www.infinityfree.com/. Acesso em: 30 nov. 2026.
- MYSQL. MySQL 8.4 Reference Manual. Disponível em: https://dev.mysql.com/doc/refman/8.4/en/. Acesso em: 30 nov. 2026.
- OWASP FOUNDATION. Cross Site Scripting Prevention Cheat Sheet. Disponível em: https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html. Acesso em: 2 dez. 2026.
- PHPMYADMIN. phpMyAdmin Documentation. Disponível em: https://docs.phpmyadmin.net/. Acesso em: 30 nov. 2026.
- THE PHP GROUP. PHP Manual: password_hash. Disponível em: https://www.php.net/manual/en/function.password-hash.php. Acesso em: 5 out. 2026.
- THE PHP GROUP. PHP Manual: PDO – PHP Data Objects. Disponível em: https://www.php.net/manual/en/book.pdo.php. Acesso em: 5 out. 2026.
