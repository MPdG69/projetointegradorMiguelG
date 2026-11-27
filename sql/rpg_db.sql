-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Tempo de geração: 27/11/2026 às 01:30
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `rpg_db`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `campanhas`
--

CREATE TABLE `campanhas` (
  `id` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `privada` tinyint(1) DEFAULT 0,
  `senha_hash` varchar(255) DEFAULT NULL,
  `link` varchar(150) DEFAULT NULL,
  `criado_por_usuario_id` int(11) NOT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `campanhas`
--

INSERT INTO `campanhas` (`id`, `nome`, `descricao`, `img`, `privada`, `senha_hash`, `link`, `criado_por_usuario_id`, `criado_em`) VALUES
('fdfe4d11c52e3b95', 'Apoteose', 'Apoteose', 'https://upload.wikimedia.org/wikipedia/commons/f/fb/Anne-Louis_Girodet-Trioson_001.jpg?utm_source=pt.wikipedia.org&utm_campaign=index&utm_content=original', 0, NULL, 'http://localhost/projetointegradorMiguelG-main/index.html?convite=http%3A%2F%2Flocalhost%2FprojetointegradorMiguelG-main%2Findex.html%3Fconvite%3Da58c', 3, '2026-11-11 01:17:36');

-- --------------------------------------------------------

--
-- Estrutura para tabela `habilidades`
--

CREATE TABLE `habilidades` (
  `id` int(11) NOT NULL,
  `personagem_id` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `tipo_habilidade` varchar(50) DEFAULT NULL,
  `categoria` varchar(80) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `expandida` tinyint(1) DEFAULT 0,
  `magia_ativa` tinyint(1) DEFAULT 0,
  `arcanos` varchar(255) DEFAULT NULL,
  `forma` varchar(255) DEFAULT NULL,
  `funcao` varchar(255) DEFAULT NULL,
  `efeito` text DEFAULT NULL,
  `duracao` varchar(100) DEFAULT NULL,
  `alvos` varchar(255) DEFAULT NULL,
  `custo` varchar(100) DEFAULT NULL,
  `amplificadores` text DEFAULT NULL,
  `concedido` text DEFAULT NULL,
  `dados` varchar(100) DEFAULT NULL,
  `dano` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `habilidades`
--

INSERT INTO `habilidades` (`id`, `personagem_id`, `nome`, `tipo_habilidade`, `categoria`, `descricao`, `expandida`, `magia_ativa`, `arcanos`, `forma`, `funcao`, `efeito`, `duracao`, `alvos`, `custo`, `amplificadores`, `concedido`, `dados`, `dano`) VALUES
(120, 'p_6af3ca2bbfdec', 'Nós Nasceu Pra sentar', 'passiva', 'Maestria', 'Levanta todos aliados em alcance curto', 1, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(121, 'p_6af3c24852161', 'Disparo de chu culain', 'ativa', 'Milagre', '', 1, 0, '', '', '', '', '', '', '', '', '', '', '2d8+2');

-- --------------------------------------------------------

--
-- Estrutura para tabela `inventario`
--

CREATE TABLE `inventario` (
  `id` int(11) NOT NULL,
  `personagem_id` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `peso` decimal(8,2) DEFAULT 0.00,
  `tipo` varchar(50) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `arma_dano` varchar(100) DEFAULT NULL,
  `arma_teste` varchar(100) DEFAULT NULL,
  `arma_critico` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `inventario`
--

INSERT INTO `inventario` (`id`, `personagem_id`, `nome`, `peso`, `tipo`, `descricao`, `arma_dano`, `arma_teste`, `arma_critico`) VALUES
(92, 'p_6af3c24852161', 'Irmã Atroz', 5.00, 'arma', '', '1d10+2', '3d20+6', '20/x3');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pericias`
--

CREATE TABLE `pericias` (
  `id` int(11) NOT NULL,
  `personagem_id` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `atributo_associado` varchar(50) DEFAULT NULL,
  `treino` int(11) DEFAULT 0,
  `outros` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pericias`
--

INSERT INTO `pericias` (`id`, `personagem_id`, `nome`, `atributo_associado`, `treino`, `outros`) VALUES
(2669, 'p_6af3c8c0e3dd0', 'Acrobacia', '', 10, 0),
(2670, 'p_6af3c8c0e3dd0', 'Artes', '', 0, 0),
(2671, 'p_6af3c8c0e3dd0', 'Atletismo', '', 2, 0),
(2672, 'p_6af3c8c0e3dd0', 'Conhecimento', '', 0, 0),
(2673, 'p_6af3c8c0e3dd0', 'Determinação', '', 0, 0),
(2674, 'p_6af3c8c0e3dd0', 'Diplomacia', '', 0, 0),
(2675, 'p_6af3c8c0e3dd0', 'Direção', '', 0, 0),
(2676, 'p_6af3c8c0e3dd0', 'Divindade', '', 0, 0),
(2677, 'p_6af3c8c0e3dd0', 'Domesticar', '', 0, 0),
(2678, 'p_6af3c8c0e3dd0', 'Enganação', '', 0, 0),
(2679, 'p_6af3c8c0e3dd0', 'Fortitude', '', 0, 0),
(2680, 'p_6af3c8c0e3dd0', 'Furtividade', '', 0, 0),
(2681, 'p_6af3c8c0e3dd0', 'Humanidade', '', 0, 0),
(2682, 'p_6af3c8c0e3dd0', 'Intimidação', '', 0, 0),
(2683, 'p_6af3c8c0e3dd0', 'Intuição', '', 20, 0),
(2684, 'p_6af3c8c0e3dd0', 'Investigação', '', 0, 0),
(2685, 'p_6af3c8c0e3dd0', 'Luta', '', 0, 0),
(2686, 'p_6af3c8c0e3dd0', 'Medicina', '', 0, 0),
(2687, 'p_6af3c8c0e3dd0', 'Ofício', '', 0, 0),
(2688, 'p_6af3c8c0e3dd0', 'Percepção', '', 0, 0),
(2689, 'p_6af3c8c0e3dd0', 'Pontaria', '', 0, 0),
(2690, 'p_6af3c8c0e3dd0', 'Prestigitação', '', 0, 0),
(2691, 'p_6af3c8c0e3dd0', 'Reflexos', '', 0, 0),
(2692, 'p_6af3c8c0e3dd0', 'Religião', '', 0, 0),
(2693, 'p_6af3c8c0e3dd0', 'Sobrevivência', '', 0, 0),
(2694, 'p_6af3c8c0e3dd0', 'Tecnologia', '', 0, 0),
(2695, 'p_6af3c8c0e3dd0', 'Sorte', '', 0, 0),
(2696, 'p_6af3c8c0e3dd0', 'Magia', '', 0, 0),
(2697, 'p_6af3c8c0e3dd0', 'Iniciativa', '', 0, 0),
(2727, 'p_6af3ca2bbfdec', 'Acrobacia', 'Força', 5, 0),
(2728, 'p_6af3ca2bbfdec', 'Artes', 'Carisma', 5, 0),
(2729, 'p_6af3ca2bbfdec', 'Atletismo', 'Força', 5, 0),
(2730, 'p_6af3ca2bbfdec', 'Conhecimento', 'Inteligência', 10, 0),
(2731, 'p_6af3ca2bbfdec', 'Determinação', '', 0, 0),
(2732, 'p_6af3ca2bbfdec', 'Diplomacia', '', 0, 0),
(2733, 'p_6af3ca2bbfdec', 'Direção', '', 0, 0),
(2734, 'p_6af3ca2bbfdec', 'Divindade', '', 0, 0),
(2735, 'p_6af3ca2bbfdec', 'Domesticar', '', 0, 0),
(2736, 'p_6af3ca2bbfdec', 'Enganação', '', 0, 0),
(2737, 'p_6af3ca2bbfdec', 'Fortitude', '', 0, 0),
(2738, 'p_6af3ca2bbfdec', 'Furtividade', '', 0, 0),
(2739, 'p_6af3ca2bbfdec', 'Humanidade', '', 0, 0),
(2740, 'p_6af3ca2bbfdec', 'Intimidação', '', 0, 0),
(2741, 'p_6af3ca2bbfdec', 'Intuição', '', 0, 0),
(2742, 'p_6af3ca2bbfdec', 'Investigação', '', 0, 0),
(2743, 'p_6af3ca2bbfdec', 'Luta', '', 0, 0),
(2744, 'p_6af3ca2bbfdec', 'Medicina', '', 0, 0),
(2745, 'p_6af3ca2bbfdec', 'Ofício', '', 0, 0),
(2746, 'p_6af3ca2bbfdec', 'Percepção', '', 0, 0),
(2747, 'p_6af3ca2bbfdec', 'Pontaria', '', 0, 0),
(2748, 'p_6af3ca2bbfdec', 'Prestigitação', '', 0, 0),
(2749, 'p_6af3ca2bbfdec', 'Reflexos', '', 0, 0),
(2750, 'p_6af3ca2bbfdec', 'Religião', '', 0, 0),
(2751, 'p_6af3ca2bbfdec', 'Sobrevivência', '', 0, 0),
(2752, 'p_6af3ca2bbfdec', 'Tecnologia', '', 0, 0),
(2753, 'p_6af3ca2bbfdec', 'Sorte', '', 0, 0),
(2754, 'p_6af3ca2bbfdec', 'Magia', '', 0, 0),
(2755, 'p_6af3ca2bbfdec', 'Iniciativa', '', 0, 0),
(2756, 'p_6af3c24852161', 'Acrobacia', '', 0, 0),
(2757, 'p_6af3c24852161', 'Artes', '', 0, 0),
(2758, 'p_6af3c24852161', 'Atletismo', '', 0, 0),
(2759, 'p_6af3c24852161', 'Conhecimento', '', 0, 0),
(2760, 'p_6af3c24852161', 'Determinação', '', 0, 0),
(2761, 'p_6af3c24852161', 'Diplomacia', '', 0, 0),
(2762, 'p_6af3c24852161', 'Direção', '', 0, 0),
(2763, 'p_6af3c24852161', 'Divindade', '', 0, 0),
(2764, 'p_6af3c24852161', 'Domesticar', '', 0, 0),
(2765, 'p_6af3c24852161', 'Enganação', '', 0, 0),
(2766, 'p_6af3c24852161', 'Fortitude', '', 0, 0),
(2767, 'p_6af3c24852161', 'Furtividade', '', 0, 0),
(2768, 'p_6af3c24852161', 'Humanidade', '', 0, 0),
(2769, 'p_6af3c24852161', 'Intimidação', '', 0, 0),
(2770, 'p_6af3c24852161', 'Intuição', '', 0, 0),
(2771, 'p_6af3c24852161', 'Investigação', '', 0, 0),
(2772, 'p_6af3c24852161', 'Luta', 'Destreza', 5, 0),
(2773, 'p_6af3c24852161', 'Medicina', '', 0, 0),
(2774, 'p_6af3c24852161', 'Ofício', '', 0, 0),
(2775, 'p_6af3c24852161', 'Percepção', '', 0, 0),
(2776, 'p_6af3c24852161', 'Pontaria', '', 0, 0),
(2777, 'p_6af3c24852161', 'Prestigitação', '', 0, 0),
(2778, 'p_6af3c24852161', 'Reflexos', '', 0, 0),
(2779, 'p_6af3c24852161', 'Religião', '', 0, 0),
(2780, 'p_6af3c24852161', 'Sobrevivência', '', 0, 0),
(2781, 'p_6af3c24852161', 'Tecnologia', '', 0, 0),
(2782, 'p_6af3c24852161', 'Sorte', '', 0, 0),
(2783, 'p_6af3c24852161', 'Magia', '', 0, 0),
(2784, 'p_6af3c24852161', 'Iniciativa', 'Destreza', 5, 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `personagens`
--

CREATE TABLE `personagens` (
  `id` varchar(50) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `campanha_id` varchar(50) DEFAULT NULL,
  `nome` varchar(100) NOT NULL,
  `classe` varchar(80) DEFAULT NULL,
  `nivel` int(11) DEFAULT 1,
  `gnivel` int(11) DEFAULT 1,
  `dom` varchar(100) DEFAULT NULL,
  `lembrancas` int(11) DEFAULT 0,
  `divinity_val` int(11) DEFAULT 50,
  `senha` varchar(255) DEFAULT NULL,
  `img` varchar(255) DEFAULT NULL,
  `anotacoes` text DEFAULT NULL,
  `pv_atual` int(11) DEFAULT 0,
  `pv_max` int(11) DEFAULT 0,
  `ed_atual` int(11) DEFAULT 0,
  `ed_max` int(11) DEFAULT 0,
  `eh_atual` int(11) DEFAULT 0,
  `eh_max` int(11) DEFAULT 0,
  `forca` int(11) DEFAULT 0,
  `destreza` int(11) DEFAULT 0,
  `compostura` int(11) DEFAULT 0,
  `fe` int(11) DEFAULT 0,
  `inteligencia` int(11) DEFAULT 0,
  `carisma` int(11) DEFAULT 0,
  `mente` int(11) DEFAULT 0,
  `corpo` int(11) DEFAULT 0,
  `alma` int(11) DEFAULT 0,
  `vig_atual` int(11) DEFAULT 0,
  `vig_esquivas` int(11) DEFAULT 0,
  `carga_max` decimal(8,2) DEFAULT 20.00,
  `pos_grande` int(11) DEFAULT 0,
  `pos_pequena` int(11) DEFAULT 0,
  `esq_natural` int(11) DEFAULT 0,
  `esq_escudo` int(11) DEFAULT 0,
  `esq_armadura` int(11) DEFAULT 0,
  `esq_itens` int(11) DEFAULT 0,
  `esq_tecnicas` int(11) DEFAULT 0,
  `esq_reflexos` int(11) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `personagens`
--

INSERT INTO `personagens` (`id`, `usuario_id`, `campanha_id`, `nome`, `classe`, `nivel`, `gnivel`, `dom`, `lembrancas`, `divinity_val`, `senha`, `img`, `anotacoes`, `pv_atual`, `pv_max`, `ed_atual`, `ed_max`, `eh_atual`, `eh_max`, `forca`, `destreza`, `compostura`, `fe`, `inteligencia`, `carisma`, `mente`, `corpo`, `alma`, `vig_atual`, `vig_esquivas`, `carga_max`, `pos_grande`, `pos_pequena`, `esq_natural`, `esq_escudo`, `esq_armadura`, `esq_itens`, `esq_tecnicas`, `esq_reflexos`, `criado_em`) VALUES
('p_6af3c24852161', 4, 'fdfe4d11c52e3b95', 'Giovani Sobeck', 'Controlador dividno', 1, 1, '', 100, 50, '', 'https://i.imgur.com/bzFkLIi.jpeg', '', 40, 0, 40, 40, 40, 40, 5, 10, 0, 10, 0, 10, 0, 10, 10, 0, 0, 20.00, 0, 0, 5, 0, 0, 0, 0, 10, '2026-11-11 01:18:00'),
('p_6af3c44e7733d', 4, 'fdfe4d11c52e3b95', 'Samuel Silva', 'Investigador maluco', 1, 1, NULL, 0, 50, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20.00, 0, 0, 0, 0, 0, 0, 0, 0, '2026-11-11 01:26:38'),
('p_6af3c8c0e3dd0', 5, 'fdfe4d11c52e3b95', 'Max', 'Especialista divina', 1, 1, '', 0, 50, '', 'https://i.imgur.com/J5LLQL2.jpeg', '', 20, 20, 50, 50, 50, 50, 0, 0, 0, 0, 0, 30, 20, 0, 0, 0, 0, 20.00, 0, 0, 0, 0, 0, 0, 0, 0, '2026-11-11 01:45:36'),
('p_6af3ca2bbfdec', 3, 'fdfe4d11c52e3b95', 'Dj Tupã', 'Confiante', 1, 1, '', 0, 50, '', 'https://i.imgur.com/x4DGVZp.jpeg', '', 66, 66, 20, 20, 20, 20, 30, 10, 5, 0, 0, 5, 0, 20, 0, 6, 30, 60.00, 6, 60, 10, 1, 2, 1, 5, 3, '2026-11-11 01:51:39');

-- --------------------------------------------------------

--
-- Estrutura para tabela `resistencias`
--

CREATE TABLE `resistencias` (
  `id` int(11) NOT NULL,
  `personagem_id` varchar(50) NOT NULL,
  `tipo` varchar(80) NOT NULL,
  `descricao` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `resistencias`
--

INSERT INTO `resistencias` (`id`, `personagem_id`, `tipo`, `descricao`) VALUES
(110, 'p_6af3ca2bbfdec', 'Mundano ', '5');

-- --------------------------------------------------------

--
-- Estrutura para tabela `rolagens`
--

CREATE TABLE `rolagens` (
  `id` int(11) NOT NULL,
  `personagem_id` varchar(50) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `nome` varchar(100) DEFAULT NULL,
  `resultado` varchar(255) DEFAULT NULL,
  `detalhes` text DEFAULT NULL,
  `critico` tinyint(1) DEFAULT 0,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `rolagens`
--

INSERT INTO `rolagens` (`id`, `personagem_id`, `tipo`, `nome`, `resultado`, `detalhes`, `critico`, `criado_em`) VALUES
(22, 'p_6af3c24852161', 'pericia', 'Acrobacia', '6', '1', 0, '2026-11-11 01:19:28'),
(23, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '11', '6', 0, '2026-11-11 01:59:11'),
(24, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '6', '1', 0, '2026-11-11 02:07:06'),
(25, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '22', '17', 0, '2026-11-11 02:07:06'),
(26, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '15', '9', 0, '2026-11-11 02:07:21'),
(27, 'p_6af3c24852161', 'dano_habilidade', 'Disparo de chu culain', '7', '1, 4', 0, '2026-11-11 02:13:01'),
(28, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '18', '2, 10, 10, 6', 0, '2026-11-11 02:27:08'),
(29, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '21', '13, 3, 5, 1', 0, '2026-11-11 02:27:08'),
(30, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '17', '7', 0, '2026-11-11 02:27:16'),
(31, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '14', '4', 0, '2026-11-11 02:27:16'),
(32, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '11', '1', 0, '2026-11-11 02:27:16'),
(33, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '17', '7', 0, '2026-11-11 02:27:17'),
(34, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '19', '9', 0, '2026-11-11 02:27:17'),
(35, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '19', '9', 0, '2026-11-11 02:27:17'),
(36, 'p_6af3ca2bbfdec', 'pericia', 'Conhecimento', '30', '20', 1, '2026-11-11 02:27:18'),
(37, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '8', 'Teste: 52 (13, 17, 16) | Dano: 8 (6)', 0, '2026-11-11 02:29:14'),
(38, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '7', 'Teste: 44 (15, 4, 19) | Dano: 7 (5)', 0, '2026-11-11 02:29:15'),
(39, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '8', 'Teste: 46 (15, 8, 17) | Dano: 8 (6)', 0, '2026-11-11 02:29:15'),
(40, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '4', 'Teste: 35 (8, 5, 16) | Dano: 4 (2)', 0, '2026-11-11 02:29:15'),
(41, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '25', '11, 17, 4, 13', 0, '2026-11-11 02:36:06'),
(42, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '21', '3, 3, 13, 9', 0, '2026-11-11 02:36:06'),
(43, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '26', '18, 1, 10, 18', 0, '2026-11-11 02:36:07'),
(44, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '27', '7, 18, 15, 19', 0, '2026-11-11 02:36:07'),
(45, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '28', '5, 20, 1, 20', 1, '2026-11-11 02:36:07'),
(46, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '28', '9, 2, 2, 20', 1, '2026-11-11 02:36:07'),
(47, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '21', '10, 13, 13, 12', 0, '2026-11-11 02:36:08'),
(48, 'p_6af3ca2bbfdec', 'pericia', 'Acrobacia', '26', '14, 17, 18, 6', 0, '2026-11-11 02:36:08'),
(49, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '10', 'Teste: 48 (5, 20, 17) | Dano: 10 (8)', 0, '2026-11-11 02:36:19'),
(50, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '6', 'Teste: 32 (6, 14, 6) | Dano: 6 (4)', 0, '2026-11-11 02:36:20'),
(51, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '12', 'Teste: 43 (16, 10, 11) | Dano: 12 (10)', 0, '2026-11-11 02:36:20'),
(52, 'p_6af3c24852161', 'ataque_arma', 'Irmã Atroz (ambos)', '3', 'Teste: 45 (2, 19, 18) | Dano: 3 (1)', 0, '2026-11-11 02:36:21'),
(53, 'p_6af3c24852161', 'dano_habilidade', 'Disparo de chu culain', '13', '5, 6', 0, '2026-11-11 02:36:27');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `username` varchar(80) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `senha_hash` varchar(255) NOT NULL,
  `tipo` varchar(20) DEFAULT 'normal',
  `foto` varchar(255) DEFAULT NULL,
  `criado_em` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `nome`, `email`, `senha_hash`, `tipo`, `foto`, `criado_em`) VALUES
(3, 'PdG', 'PdG', 'claudiotaffamiguel@gmail.com', '$2y$10$hMciraXkFHaGq/FM6fK/1uLPd3bwtc44TWQi.TuchxGoYQnCCjtf6', 'admin', NULL, '2026-11-07 00:13:06'),
(4, 'WW', 'WWReal', 'hadespandorasamuel@gmail.com', '$2y$10$iUB7JcTZPPMA2h.9Nkpi..uiAHwzIZCJhHzBdVt3VQU6V1Dd6kjWe', 'normal', NULL, '2026-11-11 00:57:13'),
(5, 'Ash', 'Ash', 'Lulatron2000@gmail.com', '$2y$10$U0EVxBNSjJm2jaBStLNduO7d4fZqotvueZ4os3QGPr4KQthHJJGYq', 'normal', NULL, '2026-11-11 01:45:23');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `campanhas`
--
ALTER TABLE `campanhas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `link` (`link`),
  ADD KEY `criado_por_usuario_id` (`criado_por_usuario_id`);

--
-- Índices de tabela `habilidades`
--
ALTER TABLE `habilidades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `personagem_id` (`personagem_id`);

--
-- Índices de tabela `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `personagem_id` (`personagem_id`);

--
-- Índices de tabela `pericias`
--
ALTER TABLE `pericias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `personagem_id` (`personagem_id`);

--
-- Índices de tabela `personagens`
--
ALTER TABLE `personagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `campanha_id` (`campanha_id`);

--
-- Índices de tabela `resistencias`
--
ALTER TABLE `resistencias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `personagem_id` (`personagem_id`);

--
-- Índices de tabela `rolagens`
--
ALTER TABLE `rolagens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `personagem_id` (`personagem_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `habilidades`
--
ALTER TABLE `habilidades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=122;

--
-- AUTO_INCREMENT de tabela `inventario`
--
ALTER TABLE `inventario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT de tabela `pericias`
--
ALTER TABLE `pericias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2785;

--
-- AUTO_INCREMENT de tabela `resistencias`
--
ALTER TABLE `resistencias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT de tabela `rolagens`
--
ALTER TABLE `rolagens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `campanhas`
--
ALTER TABLE `campanhas`
  ADD CONSTRAINT `campanhas_ibfk_1` FOREIGN KEY (`criado_por_usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `habilidades`
--
ALTER TABLE `habilidades`
  ADD CONSTRAINT `habilidades_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `inventario`
--
ALTER TABLE `inventario`
  ADD CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `pericias`
--
ALTER TABLE `pericias`
  ADD CONSTRAINT `pericias_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `personagens`
--
ALTER TABLE `personagens`
  ADD CONSTRAINT `personagens_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `personagens_ibfk_2` FOREIGN KEY (`campanha_id`) REFERENCES `campanhas` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `resistencias`
--
ALTER TABLE `resistencias`
  ADD CONSTRAINT `resistencias_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `rolagens`
--
ALTER TABLE `rolagens`
  ADD CONSTRAINT `rolagens_ibfk_1` FOREIGN KEY (`personagem_id`) REFERENCES `personagens` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
