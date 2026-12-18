-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Tempo de geração: 18/12/2026 às 09:55
-- Versão do servidor: 5.7.44-48
-- Versão do PHP: 8.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `leoma336_contas`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cartao`
--

CREATE TABLE `cartao` (
  `ID_Cartao` int(11) NOT NULL,
  `Nome` varchar(255) DEFAULT NULL,
  `Bandeira` varchar(255) DEFAULT NULL,
  `Dia_Vencimento` int(2) NOT NULL,
  `Dia_Fechamento_Fatura` int(2) DEFAULT NULL,
  `ID_Conta` int(11) NOT NULL,
  `Cor` varchar(10) NOT NULL DEFAULT '#85AA79',
  `Arquivado` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `ID_Categoria` int(11) NOT NULL,
  `Nome` varchar(255) DEFAULT NULL,
  `Cor` varchar(255) DEFAULT '#FFFFFF',
  `ID_Icone` int(11) DEFAULT NULL,
  `ID_Categoria_Pai` int(11) DEFAULT NULL,
  `Tipo` enum('R','D') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`ID_Categoria`, `Nome`, `Cor`, `ID_Icone`, `ID_Categoria_Pai`, `Tipo`, `created_at`, `updated_at`) VALUES
(1, 'Alimentação', '#00E7FF', 30, NULL, 'D', '2025-04-07 11:55:44', '2025-04-07 11:55:44'),
(2, 'Bebidas e Bares', '#D5ADEB', 32, NULL, 'D', '2025-04-07 12:10:55', '2025-04-07 12:10:55'),
(3, 'Carro - Manutenção, Combustível, Seguro', '#0198CD', 2, NULL, 'D', '2025-04-07 12:10:36', '2025-04-07 12:10:36'),
(4, 'Carro 2 - Manutenção, Combustível, Seguro', '#FFFFFF', 2, NULL, 'D', '2025-04-07 02:58:45', '2025-04-07 02:58:45'),
(5, 'Casa - Luz, telefone, condomínio, etc', '#FC8B01', 4, NULL, 'D', '2025-04-07 12:10:10', '2025-04-07 12:10:10'),
(6, 'Doações', '#689C00', 5, NULL, 'D', '2025-04-07 12:09:58', '2025-04-07 12:09:58'),
(7, 'Estorno', '#689C00', 12, NULL, 'D', '2025-04-07 12:09:47', '2025-04-07 12:09:47'),
(8, 'Estudos, Livros e etc', '#9B34CB', 3, NULL, 'D', '2025-04-07 12:09:36', '2025-04-07 12:09:36'),
(9, 'Fatura parcial', '#009CCA', 38, NULL, 'D', '2025-04-07 12:09:23', '2025-04-07 12:09:23'),
(10, 'IFMG / IFSP / CEFET', '#FD9592', 7, NULL, 'D', '2026-08-04 22:08:33', '2026-08-04 22:08:33'),
(11, 'Alimentação', '#FD9592', 41, 10, 'D', '2025-04-07 12:08:51', '2025-04-07 12:08:51'),
(12, 'Apê/ Hospedagem', '#FD9592', 8, 10, 'D', '2025-04-07 12:08:46', '2025-04-07 12:08:46'),
(13, 'Diversos', '#FD9592', 25, 10, 'D', '2025-04-07 12:08:41', '2025-04-07 12:08:41'),
(14, 'Passagens', '#FD9592', 27, 10, 'D', '2025-04-07 12:08:36', '2025-04-07 12:08:36'),
(15, 'Supermercado', '#FD9592', 10, 10, 'D', '2025-04-07 12:08:31', '2025-04-07 12:08:31'),
(16, 'Transporte', '#FD9592', 11, 10, 'D', '2025-04-07 12:08:24', '2025-04-07 12:08:24'),
(17, 'Mestrado - Outros', '#FD9592', 6, NULL, 'D', '2025-04-07 12:08:19', '2025-04-07 12:08:19'),
(18, 'Moto - Manutenção, Combustível, Seguro', '#FFFFFF', 1, NULL, 'D', '2025-04-07 03:18:05', '2025-04-07 03:18:05'),
(19, 'Moto 2 - Manutenção, Combustível, Seguro', '#FFFFFF', 1, NULL, 'D', '2025-04-07 03:18:18', '2025-04-07 03:18:18'),
(20, 'Outros', '#FF4746', 35, NULL, 'D', '2025-08-04 14:58:20', '2025-08-04 14:58:20'),
(21, 'Pagamentos', '#CD0003', 38, NULL, 'D', '2025-04-07 12:07:44', '2025-04-07 12:07:44'),
(22, 'Presentes', '#078618', 16, NULL, 'D', '2025-04-07 12:07:24', '2025-04-07 12:07:24'),
(23, 'Previdência', '#FFBB27', 36, NULL, 'D', '2025-04-07 12:06:56', '2025-04-07 12:06:56'),
(24, 'Saque', '#969696', 15, NULL, 'D', '2025-04-07 12:06:28', '2025-04-07 12:06:28'),
(25, 'Saúde/Remédios', '#C6E26B', 19, NULL, 'D', '2025-04-07 12:06:04', '2025-04-07 12:06:04'),
(26, 'Supermercado', '#A0B7BF', 24, NULL, 'D', '2025-04-07 12:05:50', '2025-04-07 12:05:50'),
(27, 'Taxas bancárias', '#BEBEBE', 37, NULL, 'D', '2025-04-07 12:05:36', '2025-04-07 12:05:36'),
(28, 'Crianças', '#FF4443', 35, NULL, 'D', '2026-08-06 18:40:05', '2026-08-06 18:40:05'),
(29, 'Transferência', '#969696', 22, NULL, 'D', '2025-04-07 12:05:07', '2025-04-07 12:05:07'),
(30, 'Transporte', '#1E8477', 11, NULL, 'D', '2025-04-07 12:04:47', '2025-04-07 12:04:47'),
(31, 'Vestuário', '#2AB2E6', 9, NULL, 'D', '2025-04-07 12:03:34', '2025-04-07 12:03:34'),
(32, 'Viajens', '#0298CD', 28, NULL, 'D', '2025-04-07 12:03:17', '2025-04-07 12:03:17'),
(33, 'Investimentos', '#009ACB', 13, NULL, 'R', '2025-04-07 11:59:35', '2025-04-07 11:59:35'),
(34, 'Judicial', '#C5E369', 26, NULL, 'R', '2025-04-07 11:59:51', '2025-04-07 11:59:51'),
(35, 'Outros', '#9A33CC', 14, NULL, 'R', '2025-04-07 12:02:21', '2025-04-07 12:02:21'),
(36, 'Presente', '#619300', 16, NULL, 'R', '2025-04-07 12:00:27', '2025-04-07 12:00:27'),
(37, 'Previdência', '#009AC7', 43, NULL, 'R', '2025-04-07 12:00:43', '2025-04-07 12:00:43'),
(38, 'Prêmios', '#FF8A00', 16, NULL, 'R', '2025-04-07 12:02:34', '2025-04-07 12:02:34'),
(39, 'Rendimentos', '#0099CF', 44, NULL, 'R', '2025-04-07 12:01:48', '2025-04-07 12:01:48'),
(40, 'Salário', '#FF3939', 15, NULL, 'R', '2025-06-02 11:37:32', '2025-06-02 11:37:32'),
(41, 'Transferências', '#FF8A00', 22, NULL, 'R', '2025-04-07 12:01:16', '2025-04-07 12:01:16'),
(42, 'AliExpress', '#FF8400', 46, NULL, 'D', '2026-04-21 20:49:30', '2026-04-21 20:48:57'),
(43, 'Auxílio Transporte', '#B24040', 15, 40, 'R', '2026-04-28 10:49:02', '2026-04-28 10:49:02'),
(44, 'Auxílio Alimentação', '#C27878', 15, 40, 'R', '2026-04-28 10:48:12', '0000-00-00 00:00:00'),
(45, 'Auxílio Pré-Escolar', '#C66060', 15, 40, 'R', '2026-04-28 10:48:49', '2026-04-28 10:48:49'),
(46, 'Combustível', '#FFFF75', 47, 3, 'D', '2026-08-03 11:16:09', '2026-08-03 11:16:09'),
(47, 'Combustível', '#9EFD6E', 47, 4, 'D', '2026-08-03 11:30:56', '2026-08-03 11:15:57'),
(48, 'Combustível', '#FFFF75', 47, 18, 'D', '2026-08-03 11:26:11', '2026-08-03 11:25:43'),
(49, 'Combustível', '#9EFD6E', 47, 19, 'D', '2026-08-03 11:30:54', '2026-08-03 11:25:58');

-- --------------------------------------------------------

--
-- Estrutura para tabela `conta`
--

CREATE TABLE `conta` (
  `ID_Conta` int(11) NOT NULL,
  `Nome` varchar(255) DEFAULT NULL,
  `Descricao` blob,
  `Banco` varchar(255) DEFAULT NULL,
  `Saldo_Inicial` decimal(15,2) DEFAULT NULL,
  `Imagem` longblob,
  `Cor` varchar(10) NOT NULL DEFAULT '#85AA79',
  `Arquivada` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura para tabela `despesa`
--

CREATE TABLE `despesa` (
  `ID_Despesa` int(11) NOT NULL,
  `Descricao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Valor` decimal(15,2) DEFAULT NULL,
  `ValorTotal` decimal(10,2) DEFAULT NULL,
  `Parcela` int(11) DEFAULT NULL,
  `TotalParcelas` int(11) DEFAULT NULL,
  `Data` date DEFAULT NULL,
  `ID_Conta` int(11) DEFAULT NULL,
  `ID_Categoria` int(11) DEFAULT NULL,
  `Efetivada` tinyint(1) DEFAULT '0',
  `Recorrente` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `fatura`
--

CREATE TABLE `fatura` (
  `ID_Cartao` int(11) NOT NULL,
  `ID_Despesa` int(11) NOT NULL,
  `Ano_Mes` varchar(7) DEFAULT NULL,
  `Fechada` tinyint(1) DEFAULT NULL,
  `Data_fechamento` date DEFAULT NULL,
  `Conta_fechamento` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura para tabela `icone`
--

CREATE TABLE `icone` (
  `ID_Icone` int(11) NOT NULL,
  `Descricao` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `Link` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Despejando dados para a tabela `icone`
--

INSERT INTO `icone` (`ID_Icone`, `Descricao`, `Link`) VALUES
(0, 'Cartão', 'fa-solid fa-credit-card'),
(1, 'Moto', 'fa-solid fa-motorcycle'),
(2, 'Carro', 'fa-solid fa-car'),
(3, 'Livro', 'fa-solid fa-book'),
(4, 'Casa', 'fa-solid fa-house'),
(5, 'Doação', 'fa-solid fa-hand-holding-dollar'),
(6, 'Óculos', 'fa-solid fa-glasses'),
(7, 'Trabalho', 'fa-solid fa-briefcase'),
(8, 'Hospedagem', 'fa-solid fa-bed'),
(9, 'Camisa', 'fa-solid fa-shirt'),
(10, 'Supermercado', 'fa-solid fa-store'),
(11, 'Transporte', 'fa-solid fa-van-shuttle'),
(12, 'Reciclagem', 'fa-solid fa-recycle'),
(13, 'Caixa registradora', 'fa-solid fa-cash-register'),
(14, 'Pedido', 'fa-solid fa-file-invoice'),
(15, 'Dinheiro', 'fa-solid fa-money-bill'),
(16, 'Presente', 'fa-solid fa-gift'),
(17, 'Escudo', 'fa-solid fa-shield-halved'),
(18, 'Comprimidos', 'fa-solid fa-tablets'),
(19, 'Hospital', 'fa-solid fa-hospital'),
(20, 'Estetoscópio ', 'fa-solid fa-stethoscope'),
(21, 'Percentual', 'fa-solid fa-percent'),
(22, 'Transferência', 'fa-solid fa-money-bill-transfer'),
(23, 'Localização', 'fa-solid fa-location-dot'),
(24, 'Supermercado', 'fa-solid fa-cart-shopping'),
(25, 'Água', 'fa-solid fa-water'),
(26, 'Juiz', 'fa-solid fa-gavel'),
(27, 'Avião', 'fa-solid fa-plane'),
(28, 'Globo', 'fa-solid fa-earth-americas'),
(29, 'Passaporte', 'fa-solid fa-passport'),
(30, 'Comida', 'fa-solid fa-utensils'),
(31, 'Bebida', 'fa-solid fa-whiskey-glass'),
(32, 'Bebida', 'fa-solid fa-wine-bottle'),
(33, 'Café', 'fa-solid fa-mug-hot'),
(34, 'Bebida', 'fa-solid fa-wine-glass-empty'),
(35, 'Smile', 'fa-solid fa-face-smile'),
(36, 'Diamante', 'fa-solid fa-gem'),
(37, 'Calculadora', 'fa-solid fa-calculator'),
(38, 'Código de barras', 'fa-solid fa-barcode'),
(39, 'Bebê', 'fa-solid fa-baby'),
(40, 'Carrinho de bebê', 'fa-solid fa-baby-carriage'),
(41, 'Comida', 'fa-solid fa-bowl-food'),
(42, 'Slider', 'fa-solid fa-sliders'),
(43, 'Carteira', 'fa-solid fa-id-card'),
(44, 'Saco dinheiro', 'fa-solid fa-sack-dollar'),
(45, 'Árvore', 'fa-solid fa-tree'),
(46, 'Cartão de compra', 'fa-solid fa-money-check'),
(47, 'Combustível', 'fa-solid fa-gas-pump');

-- --------------------------------------------------------

--
-- Estrutura para tabela `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `receita`
--

CREATE TABLE `receita` (
  `ID_Receita` int(11) NOT NULL,
  `Descricao` varchar(255) DEFAULT NULL,
  `Valor` decimal(15,2) DEFAULT NULL,
  `Data` date DEFAULT NULL,
  `ID_Conta` int(11) DEFAULT NULL,
  `ID_Categoria` int(11) DEFAULT NULL,
  `Efetivada` tinyint(1) DEFAULT '0',
  `Recorrente` tinyint(1) DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura para tabela `recorrencia`
--

CREATE TABLE `recorrencia` (
  `ID_Recorrencia` int(11) UNSIGNED NOT NULL,
  `Descricao` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `Tipo` enum('D','R') COLLATE utf8_unicode_ci DEFAULT NULL,
  `Valor` decimal(15,2) NOT NULL,
  `ID_Categoria` int(11) NOT NULL,
  `ID_Conta` int(11) DEFAULT NULL,
  `ID_Cartao` int(11) DEFAULT NULL,
  `Dia_vencimento` varchar(10) COLLATE utf8_unicode_ci NOT NULL,
  `Periodicidade` enum('Mensal','Anual','Semanal') COLLATE utf8_unicode_ci NOT NULL DEFAULT 'Mensal',
  `Data_inicio` date NOT NULL,
  `Data_fim` date DEFAULT NULL,
  `Ativa` tinyint(1) DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `transferencia`
--

CREATE TABLE `transferencia` (
  `ID_Transferencia` int(11) NOT NULL,
  `ID_Conta_Origem` int(11) NOT NULL,
  `ID_Conta_Destino` int(11) NOT NULL,
  `Data` date NOT NULL,
  `Valor` decimal(15,2) NOT NULL,
  `Observacao` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@admin.com', NULL, '$2y$10$o4BK1Cys/.z7c/WzYCyHsOdBtGgQjvX67T.HeIf/MMeFSCCtr.Ixu', 'LprolZKr4C6oAFQEYkM2oLuZcnKg0sfkYPhoOPdzWAjtDC8Dq7iuYvMi8mmW', '2024-09-13 04:46:22', '2024-09-13 04:46:22');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cartao`
--
ALTER TABLE `cartao`
  ADD PRIMARY KEY (`ID_Cartao`),
  ADD KEY `ID_Conta` (`ID_Conta`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`ID_Categoria`),
  ADD KEY `FK_Categoria_2` (`ID_Categoria_Pai`),
  ADD KEY `ID_Icone` (`ID_Icone`);

--
-- Índices de tabela `conta`
--
ALTER TABLE `conta`
  ADD PRIMARY KEY (`ID_Conta`);

--
-- Índices de tabela `despesa`
--
ALTER TABLE `despesa`
  ADD PRIMARY KEY (`ID_Despesa`),
  ADD KEY `fk_despesa_2` (`ID_Conta`),
  ADD KEY `fk_despesa_4` (`ID_Categoria`);

--
-- Índices de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Índices de tabela `fatura`
--
ALTER TABLE `fatura`
  ADD PRIMARY KEY (`ID_Cartao`,`ID_Despesa`),
  ADD KEY `ID_Despesa` (`ID_Despesa`),
  ADD KEY `conta_fechamento` (`Conta_fechamento`);

--
-- Índices de tabela `icone`
--
ALTER TABLE `icone`
  ADD PRIMARY KEY (`ID_Icone`);

--
-- Índices de tabela `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Índices de tabela `receita`
--
ALTER TABLE `receita`
  ADD PRIMARY KEY (`ID_Receita`),
  ADD KEY `FK_Receita_2` (`ID_Conta`),
  ADD KEY `FK_Receita_3` (`ID_Categoria`);

--
-- Índices de tabela `recorrencia`
--
ALTER TABLE `recorrencia`
  ADD PRIMARY KEY (`ID_Recorrencia`),
  ADD KEY `ID_Categoria` (`ID_Categoria`),
  ADD KEY `ID_Conta` (`ID_Conta`),
  ADD KEY `ID_Cartao` (`ID_Cartao`);

--
-- Índices de tabela `transferencia`
--
ALTER TABLE `transferencia`
  ADD PRIMARY KEY (`ID_Transferencia`),
  ADD KEY `ID_Conta_Origem` (`ID_Conta_Origem`),
  ADD KEY `ID_Conta_Destino` (`ID_Conta_Destino`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `cartao`
--
ALTER TABLE `cartao`
  MODIFY `ID_Cartao` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `ID_Categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT de tabela `conta`
--
ALTER TABLE `conta`
  MODIFY `ID_Conta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `despesa`
--
ALTER TABLE `despesa`
  MODIFY `ID_Despesa` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `icone`
--
ALTER TABLE `icone`
  MODIFY `ID_Icone` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de tabela `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `receita`
--
ALTER TABLE `receita`
  MODIFY `ID_Receita` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `recorrencia`
--
ALTER TABLE `recorrencia`
  MODIFY `ID_Recorrencia` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `transferencia`
--
ALTER TABLE `transferencia`
  MODIFY `ID_Transferencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cartao`
--
ALTER TABLE `cartao`
  ADD CONSTRAINT `cartao_ibfk_1` FOREIGN KEY (`ID_conta`) REFERENCES `conta` (`ID_Conta`),
  ADD CONSTRAINT `cartao_ibfk_2` FOREIGN KEY (`ID_Conta`) REFERENCES `conta` (`ID_Conta`);

--
-- Restrições para tabelas `categoria`
--
ALTER TABLE `categoria`
  ADD CONSTRAINT `FK_Categoria_2` FOREIGN KEY (`ID_Categoria_Pai`) REFERENCES `categoria` (`ID_Categoria`),
  ADD CONSTRAINT `categoria_ibfk_1` FOREIGN KEY (`ID_Icone`) REFERENCES `icone` (`ID_Icone`);

--
-- Restrições para tabelas `fatura`
--
ALTER TABLE `fatura`
  ADD CONSTRAINT `fatura_ibfk_1` FOREIGN KEY (`ID_Cartao`) REFERENCES `cartao` (`ID_Cartao`),
  ADD CONSTRAINT `fatura_ibfk_2` FOREIGN KEY (`ID_Despesa`) REFERENCES `despesa` (`ID_Despesa`) ON DELETE CASCADE;

--
-- Restrições para tabelas `receita`
--
ALTER TABLE `receita`
  ADD CONSTRAINT `FK_Receita_2` FOREIGN KEY (`ID_Conta`) REFERENCES `conta` (`ID_Conta`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_Receita_3` FOREIGN KEY (`ID_Categoria`) REFERENCES `categoria` (`ID_Categoria`) ON DELETE CASCADE;

--
-- Restrições para tabelas `recorrencia`
--
ALTER TABLE `recorrencia`
  ADD CONSTRAINT `recorrencia_ibfk_1` FOREIGN KEY (`ID_Categoria`) REFERENCES `categoria` (`ID_Categoria`),
  ADD CONSTRAINT `recorrencia_ibfk_2` FOREIGN KEY (`ID_Conta`) REFERENCES `conta` (`ID_Conta`),
  ADD CONSTRAINT `recorrencia_ibfk_3` FOREIGN KEY (`ID_Cartao`) REFERENCES `cartao` (`ID_Cartao`);

--
-- Restrições para tabelas `transferencia`
--
ALTER TABLE `transferencia`
  ADD CONSTRAINT `transferencia_ibfk_1` FOREIGN KEY (`ID_Conta_Origem`) REFERENCES `conta` (`ID_Conta`),
  ADD CONSTRAINT `transferencia_ibfk_2` FOREIGN KEY (`ID_Conta_Destino`) REFERENCES `conta` (`ID_Conta`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
