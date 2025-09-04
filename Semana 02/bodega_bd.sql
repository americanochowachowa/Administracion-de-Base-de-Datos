-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-09-2025 a las 18:29:19
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bodega_bd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `idCliente` int(11) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Direccion` varchar(45) NOT NULL,
  `telefono` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`idCliente`, `Nombre`, `Direccion`, `telefono`) VALUES
(334, 'Valeria Bonilla-Lluch', 'Cuesta de Juliana Gonzalo 5 Apt. 98  Cádiz, 6', '962064705'),
(335, 'Antonia Garmendia Baeza', 'Urbanización de Celia Contreras 71 Apt. 02  S', '932639872'),
(336, 'Yolanda Isidora Farré Gómez', 'Cuesta Macario Uriarte 35 Puerta 6  Castellón', '943539442'),
(337, 'Elba del Ortiz', 'Cañada Abigaíl Pavón 14 Girona, 48769', '973909007'),
(338, 'Juanita María Pilar Gárate Pavón', 'Paseo de Severino Ordóñez 655 Santa Cruz de T', '960308385'),
(339, 'Griselda Izaguirre Parejo', 'Pasadizo Virgilio Izquierdo 94 Ciudad, 25993', '926780308'),
(340, 'Alondra Andrés Cardona', 'Glorieta Georgina Oliver 18 Cuenca, 86920', '948019683'),
(341, 'Rodrigo Carvajal Pinilla', 'Pasadizo de Paco Lamas 339 Soria, 22679', '931964936'),
(342, 'Daniel Losada Castellanos', 'Ronda Marino Escamilla 1 Tarragona, 41968', '955981806'),
(343, 'Victorino Garcés Acedo', 'Calle de Nilda Morante 79 Apt. 59  Ávila, 396', '961024065'),
(344, 'Juan José Tovar-Lobato', 'Calle de María Belén Tur 2 Madrid, 16457', '921229770'),
(345, 'Elba Morena Alba Valbuena', 'Via de Cecilio Peralta 400 Apt. 18  Alicante,', '969741120'),
(346, 'Julián Exposito Cortés', 'Paseo María Pilar Aramburu 5 Apt. 86  Ceuta, ', '916750375'),
(347, 'Inés Parejo Ureña', 'Paseo Florencia Baeza 5 Puerta 6  Guadalajara', '987696035'),
(348, 'Yaiza Sanabria Antúnez', 'Rambla Albert Giralt 405 Tarragona, 53755', '945900600'),
(349, 'Florentino Olivares Tello', 'Acceso Donato Tirado 13 Valencia, 21692', '916574180'),
(350, 'Herminia del Español', 'Pasadizo de Miguela Benavent 84 Cantabria, 50', '931415608'),
(351, 'Ricarda Navas', 'Avenida Etelvina Ferrández 4 Piso 0  Asturias', '979584753'),
(352, 'Ezequiel Bruno Linares Enríquez', 'Vial de Esperanza Antón 75 Piso 2  Soria, 336', '962423523'),
(353, 'Zaira de Esteve', 'Cañada de Fernando Acedo 651 Ciudad, 76441', '937397198'),
(354, 'Aránzazu Portillo Vidal', 'C. Toni Ordóñez 673 Valencia, 85351', '962955989'),
(355, 'Melchor de Ribes', 'Cuesta Eleuterio Palacios 5 Apt. 44  Navarra,', '948120749'),
(356, 'Daniel Azcona-Requena', 'Pasadizo de Ángela Manso 99 Piso 3  Tarragona', '958949938'),
(357, 'Jose Manuel Juárez Donoso', 'Calle Manu Donoso 67 Lleida, 80837', '924715953'),
(358, 'Martina María Linares Manuel', 'Acceso de Marcial Huertas 824 Apt. 58  Alican', '983409354'),
(359, 'Graciana Chaparro Montalbán', 'Alameda Lorenza Calvet 48 Apt. 77  Salamanca,', '981826605'),
(360, 'Natalio Bru Gual', 'Ronda de Constanza Bastida 95 Apt. 73  Segovi', '957235176'),
(361, 'Itziar Alegre Vicens', 'Camino Jose Ignacio Frutos 72 Cuenca, 99203', '918763178'),
(362, 'Aitana Griselda Plaza Cisneros', 'Plaza María Del Carmen Fortuny 841 Madrid, 25', '963623309'),
(363, 'Silvio Esteban Camino', 'Urbanización Leticia Alcaraz 617 Puerta 8  Ja', '943078724'),
(364, 'Nerea Palma-Uribe', 'Calle Juan Bautista Quero 41 Apt. 05  Ourense', '965434821'),
(365, 'Piedad Estrella Serna Pomares', 'Via Paula Rodrigo 45 Puerta 2  Jaén, 43239', '973247285'),
(366, 'Angélica Nogueira Blázquez', 'Rambla de Valentina Fernandez 88 Puerta 3  Ca', '983743301'),
(367, 'Eliseo Jimenez Gual', 'Urbanización de Teófilo Olmo 22 Albacete, 202', '923634093'),
(368, 'Emma de Valdés', 'Avenida León Cabrera 7 Piso 4  La Rioja, 7850', '967252904'),
(369, 'Danilo de Oliveras', 'Cuesta de Pascuala Andrés 66 Las Palmas, 1575', '942224989'),
(370, 'Lorena Olmedo Carretero', 'Ronda de René Cornejo 44 La Rioja, 75200', '930117688'),
(371, 'Claudio Morcillo Barrios', 'Urbanización de Natividad Franch 70 Castellón', '963263006'),
(372, 'Tristán Cáceres-Valera', 'Calle Filomena Infante 2 Apt. 46  León, 35457', '959505206'),
(373, 'Edmundo de Peiró', 'Glorieta Maricela Mínguez 5 Huesca, 67747', '921684260'),
(374, 'Florencia Polo Agustín', 'Via René Villar 858 Puerta 6  Navarra, 10190', '996906469'),
(375, 'Jose Ignacio Parra Baeza', 'Paseo de Rafaela Font 19 Cádiz, 30289', '988185683'),
(376, 'Lilia Márquez Narváez', 'Paseo Octavio Agustín 34 Santa Cruz de Teneri', '975416903'),
(377, 'Bonifacio Heras Ojeda', 'Acceso Feliciana Hernández 396 Puerta 7  Meli', '978231560'),
(378, 'Reyna Bello Hernández', 'Via de Andrés Mur 54 Puerta 4  La Rioja, 3708', '916662398'),
(379, 'Eric Cabrero Varela', 'Via Belen Correa 62 Huesca, 31763', '932433276'),
(380, 'Micaela Clementina Rivas Coloma', 'Rambla Teófilo Maldonado 91 Cantabria, 63231', '941325344'),
(381, 'Tito Céspedes', 'Paseo Aurelia Moliner 3 Castellón, 28449', '923384351'),
(382, 'Fidel Jeremías Zamora Huertas', 'Pasaje Benito Franch 32 Puerta 8  Granada, 04', '987716641'),
(383, 'Carina Puga', 'Pasadizo de Lina Manrique 265 Navarra, 15484', '965251763'),
(384, 'Eulalia Bastida-Cid', 'Glorieta de Rufina Barceló 21 Tarragona, 2927', '949953487'),
(385, 'Eloísa Cerdán Quintanilla', 'Avenida Roberta Sans 852 Apt. 42  Granada, 92', '950151300'),
(386, 'Felipa de Revilla', 'Calle de Reyes Acuña 561 Piso 8  La Rioja, 49', '956128053'),
(387, 'Aníbal Olivera', 'Paseo de Enrique Fonseca 77 Alicante, 65781', '927314183'),
(388, 'Florina Piña-Perales', 'Vial de Blas Asensio 68 Puerta 1  León, 88072', '949139708'),
(389, 'Anita Campoy Jáuregui', 'Glorieta de Lorenza Cisneros 78 Puerta 9  Cór', '979772314'),
(390, 'Galo del Garzón', 'Glorieta Epifanio Romero 9 Lleida, 45319', '935177148'),
(391, 'Olimpia Arregui Estevez', 'Alameda Celestino Beltran 85 Piso 9  Sevilla,', '910945851'),
(392, 'Ciriaco Bermudez Fabra', 'Rambla Jacinta Giner 7 Santa Cruz de Tenerife', '929150833'),
(393, 'Luisa Ureña Benitez', 'Camino de Irene Iborra 58 Piso 6  Guadalajara', '918055730'),
(394, 'Paula Aroca-Ramirez', 'Cuesta de Cruz Valcárcel 1 Piso 9  Castellón,', '955057585'),
(395, 'Néstor Diaz Aguirre', 'Cañada Jose Ramón Franch 288 Álava, 24598', '993474019'),
(396, 'Dalila Garay Casas', 'Glorieta de Anacleto Polo 27 Guadalajara, 349', '983545306'),
(397, 'Edelmira Marti Milla', 'Via de Baltasar Alegria 41 Granada, 11615', '933095266'),
(398, 'Eutropio Ferrero Vara', 'Cañada Tatiana Suárez 48 Apt. 13  Ávila, 2551', '945530787'),
(399, 'Jose Miguel Angulo-Velasco', 'Vial de Soraya Fajardo 30 Baleares, 71372', '985875056'),
(400, 'Ramona Mármol Simó', 'Pasadizo Piedad Luján 44 Toledo, 47187', '916036686'),
(401, 'Estefanía del Figueroa', 'Acceso Berta Orozco 22 Piso 6  Almería, 37225', '972941256'),
(402, 'Virginia Maricruz Montoya Zapata', 'Callejón Claudio Villaverde 4 Piso 3  Tarrago', '935779045'),
(403, 'Bienvenida Ramón', 'Callejón Pepita Royo 4 Málaga, 73443', '914609798'),
(404, 'Benito Rius Casado', 'Vial Abraham Soria 33 Almería, 80109', '973098307'),
(405, 'Pepe Chacón Mayol', 'Calle Fanny Galván 6 Almería, 86836', '939766072'),
(406, 'Áurea Roura Barbero', 'Ronda de Miguela Trillo 798 Cáceres, 85085', '920912107'),
(407, 'Nazaret Millán-Mir', 'Ronda Yolanda Lamas 657 Piso 2  Baleares, 033', '922173222'),
(408, 'Amelia Gaya Diéguez', 'Paseo Genoveva Royo 232 Puerta 6  Granada, 27', '921261770'),
(409, 'Juan Pablo Bosch Heredia', 'Paseo Gabriel Saavedra 61 Puerta 3  Huesca, 7', '946240850'),
(410, 'Martin Pujadas Salom', 'Cuesta de Norberto Rivas 1 Piso 9  Cádiz, 312', '947957438'),
(411, 'Paola Godoy Sosa', 'Alameda Priscila Aguirre 677 Apt. 31  La Rioj', '982897182'),
(412, 'Fortunata Corona Marti Corbacho', 'Ronda Régulo Arroyo 92 Apt. 58  Granada, 5089', '943314492'),
(413, 'Julián Quevedo Rubio', 'Rambla Jose Miguel Borja 77 Piso 1  Palencia,', '971292301');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalles`
--

CREATE TABLE `detalles` (
  `idDetalle` int(11) NOT NULL,
  `idFactura` int(11) NOT NULL,
  `idProductos` int(11) NOT NULL,
  `Cantidad` int(11) NOT NULL,
  `Total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalles`
--

INSERT INTO `detalles` (`idDetalle`, `idFactura`, `idProductos`, `Cantidad`, `Total`) VALUES
(1, 241, 62, 7, 2000.46),
(2, 242, 52, 5, 2125.45),
(3, 243, 62, 2, 648.80),
(4, 244, 59, 7, 1486.38),
(5, 245, 57, 5, 691.55),
(6, 246, 44, 10, 68.50),
(7, 247, 22, 9, 4167.45),
(8, 248, 2, 1, 240.75),
(9, 249, 7, 10, 4238.00),
(10, 250, 37, 1, 349.08),
(11, 251, 41, 3, 755.85),
(12, 252, 72, 1, 213.30),
(13, 253, 37, 9, 2755.26),
(14, 254, 29, 7, 3084.90),
(15, 255, 46, 1, 267.82),
(16, 256, 40, 4, 1201.56),
(17, 257, 31, 9, 4336.47),
(18, 258, 8, 8, 3384.88),
(19, 259, 8, 10, 4801.70),
(20, 260, 51, 10, 2531.50),
(21, 261, 16, 9, 4060.71),
(22, 262, 46, 6, 969.96),
(23, 263, 75, 8, 2527.92),
(24, 264, 75, 7, 3260.95),
(25, 265, 24, 6, 2626.08),
(26, 266, 28, 3, 1093.62),
(27, 267, 9, 1, 192.43),
(28, 268, 16, 3, 820.89),
(29, 269, 1, 6, 1427.10),
(30, 270, 33, 2, 358.92),
(31, 271, 11, 8, 3834.56),
(32, 272, 59, 4, 1078.60),
(33, 273, 16, 2, 905.80),
(34, 274, 11, 8, 3459.12),
(35, 275, 76, 3, 1049.64),
(36, 276, 21, 4, 1078.76),
(37, 277, 55, 3, 1434.96),
(38, 278, 30, 2, 25.16),
(39, 279, 31, 1, 56.96),
(40, 280, 62, 9, 2971.17),
(41, 281, 33, 8, 1092.24),
(42, 282, 51, 9, 575.46),
(43, 283, 79, 10, 2885.20),
(44, 284, 23, 4, 1242.68),
(45, 285, 66, 6, 2706.24),
(46, 286, 28, 5, 1715.00),
(47, 287, 3, 5, 1462.75),
(48, 288, 35, 3, 464.55),
(49, 289, 31, 5, 44.85),
(50, 290, 69, 4, 1219.40),
(51, 291, 44, 10, 2408.50),
(52, 292, 37, 3, 46.80),
(53, 293, 50, 3, 548.34),
(54, 294, 38, 3, 512.16),
(55, 295, 67, 5, 1570.00),
(56, 296, 47, 10, 972.80),
(57, 297, 68, 4, 405.84),
(58, 298, 3, 9, 3029.31),
(59, 299, 25, 8, 3445.36),
(60, 300, 51, 8, 724.80),
(61, 301, 79, 3, 1253.37),
(62, 302, 67, 1, 263.47),
(63, 303, 58, 7, 1831.34),
(64, 304, 69, 9, 1800.54),
(65, 305, 11, 10, 2943.10),
(66, 306, 62, 9, 989.64),
(67, 307, 35, 7, 1517.74),
(68, 308, 10, 3, 1099.38),
(69, 309, 38, 7, 1639.89),
(70, 310, 77, 10, 1059.50),
(71, 311, 18, 2, 941.64),
(72, 312, 47, 5, 940.20),
(73, 313, 63, 3, 517.20),
(74, 314, 5, 1, 351.64),
(75, 315, 19, 5, 1795.20),
(76, 316, 13, 1, 54.98),
(77, 317, 36, 8, 334.08),
(78, 318, 32, 8, 767.20),
(79, 319, 4, 4, 1188.36),
(80, 320, 15, 7, 2561.02);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `idFactura` int(11) NOT NULL,
  `idCliente` int(11) DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Total` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`idFactura`, `idCliente`, `Fecha`, `Total`) VALUES
(241, 334, '2024-11-04', 1296.62),
(242, 335, '2025-03-13', 1606.87),
(243, 336, '2025-03-24', 1458.75),
(244, 337, '2025-04-11', 1931.83),
(245, 338, '2025-08-02', 513.56),
(246, 339, '2024-09-22', 488.08),
(247, 340, '2025-08-25', 110.50),
(248, 341, '2024-11-28', 806.67),
(249, 342, '2024-12-12', 487.56),
(250, 343, '2025-01-07', 564.11),
(251, 344, '2025-06-18', 1849.78),
(252, 345, '2024-12-01', 1417.92),
(253, 346, '2025-06-18', 84.52),
(254, 347, '2025-06-12', 1183.19),
(255, 348, '2025-06-02', 1357.11),
(256, 349, '2025-07-13', 1733.09),
(257, 350, '2024-10-30', 862.81),
(258, 351, '2025-02-17', 1189.27),
(259, 352, '2025-05-26', 1397.35),
(260, 353, '2025-04-26', 190.20),
(261, 354, '2025-03-31', 1873.96),
(262, 355, '2025-02-17', 80.25),
(263, 356, '2024-11-25', 913.59),
(264, 357, '2025-05-09', 1886.49),
(265, 358, '2024-09-09', 965.51),
(266, 359, '2025-03-09', 1708.50),
(267, 360, '2024-09-20', 475.06),
(268, 361, '2024-09-23', 1989.93),
(269, 362, '2025-04-13', 1791.81),
(270, 363, '2025-01-30', 411.31),
(271, 364, '2025-04-07', 955.96),
(272, 365, '2025-08-02', 169.99),
(273, 366, '2025-01-17', 926.23),
(274, 367, '2025-05-04', 795.40),
(275, 368, '2024-09-03', 345.64),
(276, 369, '2025-03-27', 806.39),
(277, 370, '2025-03-15', 1236.02),
(278, 371, '2025-02-05', 510.31),
(279, 372, '2025-07-09', 572.91),
(280, 373, '2024-12-14', 187.49),
(281, 374, '2025-02-08', 484.50),
(282, 375, '2025-07-08', 148.38),
(283, 376, '2024-12-16', 1599.28),
(284, 377, '2024-09-21', 1363.81),
(285, 378, '2024-12-19', 1646.15),
(286, 379, '2025-02-02', 546.38),
(287, 380, '2025-06-22', 571.23),
(288, 381, '2025-04-26', 1401.93),
(289, 382, '2025-07-02', 761.68),
(290, 383, '2025-09-03', 773.36),
(291, 384, '2024-12-05', 404.56),
(292, 385, '2024-12-01', 776.00),
(293, 386, '2024-11-06', 1136.93),
(294, 387, '2025-06-05', 1591.98),
(295, 388, '2024-11-16', 1917.44),
(296, 389, '2025-05-05', 503.43),
(297, 390, '2024-09-22', 990.95),
(298, 391, '2025-06-15', 862.53),
(299, 392, '2025-03-21', 67.53),
(300, 393, '2025-03-05', 699.21),
(301, 394, '2025-06-18', 1759.59),
(302, 395, '2025-03-22', 918.19),
(303, 396, '2025-01-04', 1757.82),
(304, 397, '2024-11-29', 1925.09),
(305, 398, '2025-04-26', 1638.99),
(306, 399, '2025-03-02', 1762.43),
(307, 400, '2025-02-06', 1233.75),
(308, 401, '2025-08-07', 1166.51),
(309, 402, '2025-03-23', 1188.19),
(310, 403, '2025-02-03', 621.86),
(311, 404, '2025-05-04', 996.05),
(312, 405, '2025-04-27', 1446.28),
(313, 406, '2025-02-09', 1953.01),
(314, 407, '2025-03-14', 347.06),
(315, 408, '2025-06-02', 777.75),
(316, 409, '2024-12-13', 1279.60),
(317, 410, '2024-11-04', 1431.18),
(318, 411, '2025-06-22', 694.51),
(319, 412, '2024-11-22', 108.17),
(320, 413, '2024-11-28', 70.90);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `idProductos` int(11) NOT NULL,
  `PrecioVenta` decimal(10,2) NOT NULL,
  `Nombre` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`idProductos`, `PrecioVenta`, `Nombre`) VALUES
(1, 35.50, 'Producto 1 Dicta'),
(2, 357.16, 'Producto 2 Modi'),
(3, 220.96, 'Producto 3 Ipsum'),
(4, 478.33, 'Producto 4 Eaque'),
(5, 424.66, 'Producto 5 Quia'),
(6, 258.52, 'Producto 6 Illum'),
(7, 145.33, 'Producto 7 Tempora'),
(8, 48.95, 'Producto 8 Ullam'),
(9, 55.45, 'Producto 9 Necessitatibus'),
(10, 483.05, 'Producto 10 Quod'),
(11, 127.38, 'Producto 11 Eos'),
(12, 105.77, 'Producto 12 Totam'),
(13, 408.23, 'Producto 13 Aliquid'),
(14, 401.79, 'Producto 14 Id'),
(15, 166.31, 'Producto 15 Debitis'),
(16, 87.48, 'Producto 16 Natus'),
(17, 300.01, 'Producto 17 Aliquam'),
(18, 138.53, 'Producto 18 Repudiandae'),
(19, 222.36, 'Producto 19 Adipisci'),
(20, 153.49, 'Producto 20 Libero'),
(21, 105.48, 'Producto 21 Nostrum'),
(22, 273.51, 'Producto 22 Aut'),
(23, 284.92, 'Producto 23 Molestiae'),
(24, 426.57, 'Producto 24 Eveniet'),
(25, 30.95, 'Producto 25 Dolorem'),
(26, 359.48, 'Producto 26 Impedit'),
(27, 243.44, 'Producto 27 Quaerat'),
(28, 74.53, 'Producto 28 Provident'),
(29, 300.07, 'Producto 29 Eos'),
(30, 58.23, 'Producto 30 Nesciunt'),
(31, 479.79, 'Producto 31 Eaque'),
(32, 304.01, 'Producto 32 Adipisci'),
(33, 450.88, 'Producto 33 Laudantium'),
(34, 127.89, 'Producto 34 Iusto'),
(35, 428.12, 'Producto 35 Laborum'),
(36, 296.40, 'Producto 36 Magni'),
(37, 321.16, 'Producto 37 Occaecati'),
(38, 264.35, 'Producto 38 Molestias'),
(39, 190.89, 'Producto 39 Sequi'),
(40, 278.91, 'Producto 40 Nemo'),
(41, 113.18, 'Producto 41 Aliquid'),
(42, 44.49, 'Producto 42 Eius'),
(43, 417.09, 'Producto 43 Ut'),
(44, 345.01, 'Producto 44 Tenetur'),
(45, 150.54, 'Producto 45 Molestiae'),
(46, 148.28, 'Producto 46 Id'),
(47, 290.97, 'Producto 47 Doloribus'),
(48, 257.72, 'Producto 48 Quo'),
(49, 283.36, 'Producto 49 Deserunt'),
(50, 134.06, 'Producto 50 Beatae'),
(51, 134.49, 'Producto 51 Quisquam'),
(52, 97.21, 'Producto 52 Quia'),
(53, 297.50, 'Producto 53 Nihil'),
(54, 356.69, 'Producto 54 Optio'),
(55, 364.95, 'Producto 55 Quas'),
(56, 183.49, 'Producto 56 Iure'),
(57, 16.07, 'Producto 57 Totam'),
(58, 69.75, 'Producto 58 Minima'),
(59, 231.08, 'Producto 59 Eligendi'),
(60, 369.70, 'Producto 60 Numquam'),
(61, 76.35, 'Producto 61 Beatae'),
(62, 322.73, 'Producto 62 Molestiae'),
(63, 330.07, 'Producto 63 Dolor'),
(64, 103.78, 'Producto 64 Ut'),
(65, 235.58, 'Producto 65 Explicabo'),
(66, 402.21, 'Producto 66 Neque'),
(67, 292.71, 'Producto 67 Eaque'),
(68, 205.99, 'Producto 68 Architecto'),
(69, 302.13, 'Producto 69 Atque'),
(70, 86.17, 'Producto 70 Culpa'),
(71, 32.32, 'Producto 71 Repellendus'),
(72, 349.98, 'Producto 72 Ipsam'),
(73, 373.55, 'Producto 73 Repudiandae'),
(74, 44.48, 'Producto 74 Sed'),
(75, 49.61, 'Producto 75 Qui'),
(76, 198.97, 'Producto 76 Amet'),
(77, 467.71, 'Producto 77 Nemo'),
(78, 118.91, 'Producto 78 Eveniet'),
(79, 312.60, 'Producto 79 Repellat'),
(80, 478.11, 'Producto 80 Facilis');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`idCliente`);

--
-- Indices de la tabla `detalles`
--
ALTER TABLE `detalles`
  ADD PRIMARY KEY (`idDetalle`),
  ADD KEY `idFactura` (`idFactura`),
  ADD KEY `idProductos` (`idProductos`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`idFactura`),
  ADD KEY `idCliente` (`idCliente`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`idProductos`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `idCliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=414;

--
-- AUTO_INCREMENT de la tabla `detalles`
--
ALTER TABLE `detalles`
  MODIFY `idDetalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `idFactura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=321;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `idProductos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalles`
--
ALTER TABLE `detalles`
  ADD CONSTRAINT `detalles_ibfk_1` FOREIGN KEY (`idProductos`) REFERENCES `productos` (`idProductos`),
  ADD CONSTRAINT `detalles_ibfk_2` FOREIGN KEY (`idFactura`) REFERENCES `factura` (`idFactura`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`idCliente`) REFERENCES `cliente` (`idCliente`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
