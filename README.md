# Conta em Dia

![PHP](https://img.shields.io/badge/PHP-8.1%2B-777BB4?logo=php&logoColor=white)
![Laravel](https://img.shields.io/badge/Laravel-10-FF2D20?logo=laravel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Banco%20de%20dados-4479A1?logo=mysql&logoColor=white)
![AdminLTE](https://img.shields.io/badge/AdminLTE-3.2-17A2B8)
![Vite](https://img.shields.io/badge/Vite-5-646CFF?logo=vite&logoColor=white)

<p align="center">
  <img src="storage/app/public/logo.png" alt="Logotipo do Conta em Dia" width="120">
</p>

O **Conta em Dia** é um sistema web de gerenciamento financeiro pessoal e doméstico, desenvolvido em PHP com Laravel e MySQL. Seu objetivo é centralizar o controle de receitas, despesas, contas bancárias, cartões de crédito e compromissos recorrentes, permitindo acompanhar a movimentação financeira ao longo do tempo.

A aplicação oferece um painel mensal, controle de lançamentos previstos e efetivados, gerenciamento de faturas e relatórios analíticos, auxiliando na organização do orçamento e no planejamento financeiro.

## Funcionalidades

### Painel financeiro

- Visão consolidada das receitas, despesas e movimentações de cartão de crédito.
- Seleção do mês de referência.
- Indicadores financeiros e gráficos para acompanhamento dos lançamentos.

### Contas

- Cadastro e edição de contas com nome, banco, descrição, saldo inicial, cor e imagem.
- Acompanhamento dos saldos, receitas, despesas e transferências.
- Consulta de contas ativas e arquivadas, preservando o histórico.

### Receitas e despesas

- Cadastro, edição e exclusão de lançamentos, conforme seu estado de efetivação.
- Controle de valores pendentes e efetivados.
- Classificação por categoria e conta.
- Filtros por período, categoria, conta e descrição.
- Autocompletar descrições com base nos lançamentos anteriores.
- Parcelamento de despesas com distribuição dos valores entre as parcelas.
- Opção de agrupar despesas de cartão na consulta de despesas.

### Cartões de crédito e faturas

- Cadastro e consulta de cartões de crédito.
- Registro de compras à vista e parceladas.
- Alocação de parcelas nas faturas mensais correspondentes.
- Consulta, fechamento e reabertura de faturas.
- Histórico de faturas por cartão, com filtros e detalhamento dos lançamentos.
- Autocompletar descrições das compras.

### Categorias

- Cadastro, edição e exclusão de categorias de receitas e despesas.
- Organização hierárquica em categorias e subcategorias.
- Associação de ícones para identificação visual dos lançamentos.

### Recorrências

- Configuração de receitas e despesas recorrentes.
- Periodicidades semanal, mensal e anual.
- Definição de início, término e dia de vencimento.
- Vinculação das despesas a contas ou cartões.
- Ativação e desativação de recorrências.
- Geração dos lançamentos de recorrências para o mês selecionado.

### Transferências

- Registro de movimentações entre contas.
- Identificação da conta de origem, da conta de destino, da data e do valor.
- Consulta, edição e exclusão de transferências.

### Relatórios e análise financeira

- Filtros por período, tipo de lançamento, categoria, conta e cartão.
- Totalização de receitas, despesas e saldo do período.
- Gráfico de evolução financeira mensal.
- Listagem detalhada das movimentações.
- Identificação das dez maiores despesas.
- Comparação de categorias entre períodos.

### Autenticação e localização

- Cadastro de usuários, login, logout e recuperação de senha.
- Rotas financeiras protegidas por autenticação.
- Interface em português brasileiro, com valores em reais (R$).
- Fuso horário configurado para `America/Sao_Paulo`.

## Tecnologias utilizadas

| Tecnologia | Finalidade |
| --- | --- |
| PHP 8.1 ou superior | Linguagem do back-end (restrição `^8.1` do Composer) |
| Laravel 10 | Framework MVC; versão 10.48.28 no arquivo de lock |
| MySQL | Armazenamento e consulta dos dados financeiros |
| Eloquent ORM e Query Builder | Acesso ao banco de dados |
| Blade | Templates da interface |
| AdminLTE 3.2 | Layout do painel administrativo |
| Bootstrap | Componentes visuais (AdminLTE e dependências do front-end) |
| JavaScript, jQuery e Axios | Interações e requisições assíncronas |
| Chart.js | Gráficos financeiros |
| Font Awesome | Ícones da interface |
| SweetAlert2 | Alertas e confirmações |
| Vite 5 e Sass | Compilação dos recursos do front-end |
| Composer e npm | Gerenciamento de dependências |
| PHPUnit | Estrutura de testes automatizados |

## Arquitetura

O sistema segue o padrão MVC (Model–View–Controller) do Laravel. As rotas direcionam as requisições aos controllers, que coordenam a lógica da aplicação, consultam os models e retornam as views Blade. Os dados são persistidos em MySQL.

```text
contas/
├── app/
│   ├── Http/
│   │   ├── Controllers/     # Regras e operações dos módulos
│   │   └── Middleware/      # Interceptação de requisições
│   └── Models/             # Entidades e consultas financeiras
├── config/                 # Configurações do Laravel e AdminLTE
├── database/
│   ├── factories/
│   ├── migrations/
│   └── seeders/
├── lang/                   # Traduções
├── public/                 # Diretório público da aplicação
├── resources/
│   ├── css/
│   ├── img/
│   ├── sass/
│   └── views/              # Templates Blade
├── routes/                 # Rotas web e API
├── storage/                # Arquivos, imagens, sessões e logs
├── tests/                  # Testes unitários e de funcionalidade
├── .env.example            # Modelo de configuração do ambiente
├── composer.json
├── package.json
└── vite.config.js
```

### Principais entidades

| Entidade | Responsabilidade |
| --- | --- |
| `User` | Autenticação |
| `Conta` | Contas financeiras e saldos |
| `Categoria` | Classificação dos lançamentos |
| `Receita` | Entradas financeiras |
| `Despesa` | Saídas financeiras |
| `Cartao` | Cartões de crédito |
| `Fatura` | Vínculo de compras às faturas e controle de fechamento |
| `Recorrencia` | Modelos de lançamentos periódicos |
| `Transferencia` | Movimentações entre contas |
| `Icone` | Identificação visual de categorias |

## Instalação e configuração

### Pré-requisitos

- PHP compatível com as dependências do projeto (mínimo declarado: 8.1), com extensões necessárias ao Laravel e ao acesso ao MySQL, incluindo PDO MySQL, Mbstring, OpenSSL, XML, Fileinfo e Ctype.
- Composer 2.
- MySQL.
- Node.js compatível com Vite 5 (18 ou 20+), e npm.
- Git, para clonar o repositório.

> [!IMPORTANT]
> A estrutura inicial do banco de dados está disponível no arquivo `contas.sql`. Para uma nova instalação, importe esse arquivo em vez de executar as migrations existentes, pois elas ainda não reproduzem integralmente o esquema utilizado pela aplicação.

### 1. Obter o projeto

Clone este repositório utilizando a URL disponível no botão **Code** do GitHub. Entre na pasta clonada (ou extraia o ZIP do código-fonte e acesse a pasta do projeto).

### 2. Configurar o ambiente

Na raiz do projeto, copie o arquivo de exemplo:

```bash
cp .env.example .env
```

No PowerShell do Windows:

```powershell
Copy-Item .env.example .env
```

Edite o arquivo `.env` conforme o ambiente local:

```dotenv
APP_NAME="Conta em Dia"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=contas
DB_USERNAME=seu_usuario
DB_PASSWORD=sua_senha

SESSION_DRIVER=file
```

Crie o banco de dados correspondente no MySQL, com codificação `utf8mb4`, e conceda ao usuário configurado as permissões necessárias.

### 3. Instalar as dependências

```bash
composer install
npm ci
```

Os arquivos de lock permitem instalar as versões de dependências registradas no projeto.

### 4. Gerar a chave e configurar arquivos públicos

```bash
php artisan key:generate
php artisan storage:link
```

O link de armazenamento permite servir imagens mantidas em `storage/app/public`. Caso os recursos visuais do AdminLTE não estejam publicados, execute:

```bash
php artisan adminlte:install
```

### 5. Preparar o banco de dados

A estrutura do banco de dados MySQL está disponível no arquivo `contas.sql`, que também contém o usuário inicial da aplicação.

1. Crie um banco de dados com o mesmo nome definido em `DB_DATABASE` no arquivo `.env` (por exemplo, `contas`).
2. Importe o arquivo `contas.sql` utilizando o phpMyAdmin, MySQL Workbench ou o cliente MySQL.
3. Confirme se as tabelas foram criadas e se os dados de conexão do `.env` correspondem ao banco importado.

Para importar pelo terminal Bash ou Prompt de Comando (CMD), na pasta que contém o arquivo SQL:

```bash
mysql -u seu_usuario -p contas < contas.sql
```

Substitua `seu_usuario` pelo usuário do MySQL e `contas` pelo nome do banco configurado. A senha solicitada nesse comando é a senha do MySQL, não a senha de acesso ao sistema.

> [!IMPORTANT]
> O arquivo `contas.sql` é a referência para a instalação inicial. Não é necessário executar `php artisan migrate` após sua importação. As migrations antigas ainda não contemplam integralmente a estrutura atual. Faça backup antes de importar em um banco existente.

### 6. Compilar os recursos do front-end

Os recursos estáticos do AdminLTE já estão presentes em `public/vendor/`, e o layout padrão não habilita o Vite. A compilação é necessária caso seja habilitado o uso desses recursos personalizados. O projeto configura o Vite para compilar `resources/sass/app.scss` e `resources/js/app.js`. Entretanto, o segundo arquivo não está presente nesta versão do repositório. Antes de compilar, restaure a entrada JavaScript do projeto ou ajuste `vite.config.js` e eventuais diretivas Blade `@vite` para utilizar somente arquivos existentes.

Após essa adequação:

```bash
npm run build
```

Durante o desenvolvimento, também é possível utilizar `npm run dev` em um terminal separado.

### 7. Iniciar a aplicação

```bash
php artisan serve
```

Acesse [http://localhost:8000](http://localhost:8000) e entre no sistema com as credenciais iniciais.

### Credenciais iniciais

| Campo | Valor |
| --- | --- |
| Usuário (e-mail) | `admin@admin.com` |
| Senha | `123456` |

> [!WARNING]
> Essas credenciais são destinadas exclusivamente ao primeiro acesso. Altere a senha inicial para uma senha forte e exclusiva antes de disponibilizar a aplicação em produção.

## Primeiros passos

Com o banco de dados preparado e a aplicação em execução:

1. Faça login com as credenciais iniciais e altere a senha padrão.
2. Cadastre as contas utilizadas no seu controle financeiro.
3. Organize as categorias de receita e despesa.
4. Cadastre os cartões de crédito, se utilizados.
5. Registre receitas, despesas e transferências.
6. Configure os lançamentos recorrentes e gere as recorrências do mês.
7. Acompanhe as faturas, o painel mensal e os relatórios analíticos.

## Principais rotas

| Rota | Módulo |
| --- | --- |
| `/home` | Painel financeiro |
| `/contas` | Contas |
| `/categorias` | Categorias |
| `/receitas` | Receitas |
| `/despesas` | Despesas |
| `/cartoes` | Cartões de crédito |
| `/fatura` | Fatura mensal |
| `/faturas/listar` | Histórico de faturas |
| `/recorrencias` | Recorrências |
| `/transferencias` | Transferências |
| `/relatorio/analitico` | Relatório analítico |

Para consultar todas as rotas e os respectivos métodos HTTP:

```bash
php artisan route:list
```

## Implantação em servidor

O projeto pode ser hospedado em um servidor PHP com MySQL, como um ambiente Apache ou Nginx configurado para Laravel.

- Configure a raiz pública do domínio ou subdomínio para o diretório `public/`.
- Mantenha o arquivo `.env` e as demais pastas internas fora da raiz pública.
- Configure `APP_ENV=production`, `APP_DEBUG=false` e a URL real da aplicação.
- Garanta permissões de escrita para `storage/` e `bootstrap/cache/`.
- Use HTTPS, substitua a senha inicial, configure o serviço de e-mail caso precise recuperar senhas e restrinja o acesso à instalação.
- Defina um nome de cookie de sessão exclusivo (por exemplo, `SESSION_COOKIE=contas_session`) se houver outras aplicações Laravel no mesmo domínio.
- Preserve backups do banco e dos arquivos de armazenamento.

Após configurar e validar o ambiente (execute os comandos do npm se utilizar os recursos compilados pelo Vite, conforme a etapa 6):

```bash
composer install --no-dev --optimize-autoloader
npm ci
npm run build
php artisan storage:link
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

Para limpar os caches após alterações:

```bash
php artisan optimize:clear
```

> [!WARNING]
> Embora os módulos financeiros exijam autenticação, o código atual não demonstra isolamento dos registros financeiros por usuário. Considere a instalação como um ambiente privado de dados compartilhados e revise a autorização, o cadastro público e o isolamento dos dados antes de disponibilizar o sistema a usuários independentes.

## Testes

O projeto possui a estrutura padrão de testes do Laravel. Para executá-los após instalar as dependências e configurar um ambiente de teste:

```bash
php artisan test
```

Os testes incluídos são exemplos básicos; ainda não constituem uma suíte abrangente de validação das regras financeiras.

## Contribuição

Sugestões, correções e melhorias podem ser enviadas pelo GitHub:

1. Faça um fork do repositório.
2. Crie uma branch para sua alteração.
3. Implemente e teste as mudanças.
4. Envie os commits e abra um pull request com a descrição da contribuição.

Não inclua credenciais, informações bancárias ou dados financeiros reais nos commits.

## Licença

O arquivo `composer.json` declara a licença MIT, herdada da estrutura inicial do Laravel. Esta versão do repositório não inclui um arquivo `LICENSE` próprio; consulte o responsável pelo projeto para confirmar os termos de distribuição do código da aplicação.

---

**Conta em Dia** — organização e acompanhamento das finanças pessoais em uma única aplicação.
