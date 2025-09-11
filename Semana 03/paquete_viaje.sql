-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-09-2025 a las 17:35:20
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
-- Base de datos: `paquete_viaje`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `COD_CLIE` char(6) NOT NULL,
  `NOMBRE_CLIE` varchar(30) NOT NULL,
  `APELLIDO_CLIE` varchar(30) NOT NULL,
  `NRO_DNI_CLIE` char(8) NOT NULL,
  `TELEFONO_CLIE` char(9) NOT NULL,
  `EMAIL_CLIE` varchar(50) NOT NULL,
  `EDAD_CLIE` char(2) DEFAULT NULL,
  `FECHA_NACIMIENTO` char(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cronograma_actividad`
--

CREATE TABLE `cronograma_actividad` (
  `NRO_CRONOG_ACT` int(11) NOT NULL,
  `COD_PAQUETE_V` char(5) NOT NULL,
  `FECHA_EMISION` date NOT NULL,
  `SITUACION_CRONOG` varchar(50) NOT NULL,
  `FECHA_SALIDA` date NOT NULL,
  `HORA_SALIDA` time NOT NULL,
  `FECHA_RETORNO` date NOT NULL,
  `HORA_RETORNO` time NOT NULL,
  `NRO_LISTA` char(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `destino`
--

CREATE TABLE `destino` (
  `COD_DESTINO` char(6) NOT NULL,
  `NOMBRE_DESTINO` varchar(50) NOT NULL,
  `PROVINCIA` varchar(50) NOT NULL,
  `DISTANCIA_KM` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lista_viaje`
--

CREATE TABLE `lista_viaje` (
  `NRO_LISTA` char(6) NOT NULL,
  `FECHA_REGISTO` char(10) NOT NULL,
  `FECHA_CADUCIDAD` char(10) NOT NULL,
  `NRO_CRONOG_ACT` int(11) NOT NULL,
  `COD_PAQUETE_V` char(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lista_viaje_cliente`
--

CREATE TABLE `lista_viaje_cliente` (
  `NRO_LISTA` char(6) NOT NULL,
  `COD_CLIE` char(6) NOT NULL,
  `NOMBRE_CLIE` char(18) DEFAULT NULL,
  `APELLIDO_CLIE` char(18) DEFAULT NULL,
  `VIAJE_EFECTIVO` char(18) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lista_viaje_personal_viaje`
--

CREATE TABLE `lista_viaje_personal_viaje` (
  `NRO_LISTA` char(6) NOT NULL,
  `COD_PRES_V` char(5) NOT NULL,
  `NOMBRE_PERS_V` char(18) DEFAULT NULL,
  `APELLIDOS_PERS_V` char(18) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes_viaje`
--

CREATE TABLE `paquetes_viaje` (
  `COD_PAQUETE_V` char(5) NOT NULL,
  `DENOMINACION` varchar(50) NOT NULL,
  `DURACION_TOUR` time NOT NULL,
  `TIPO_TOUR` varchar(18) NOT NULL,
  `COSTO_PAQUETE_ADULTO` decimal(19,4) NOT NULL,
  `COSTO_PAQUETE_NIÑOS` decimal(19,4) NOT NULL,
  `HOSPEDAJE` tinyint(1) NOT NULL,
  `DESAYUNO` tinyint(1) NOT NULL,
  `ALMUERZO` tinyint(1) NOT NULL,
  `CENA` tinyint(1) NOT NULL,
  `CUPOS_DISPONIBLES` tinyint(1) NOT NULL,
  `TIPO_BUS` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes_viaje_destino`
--

CREATE TABLE `paquetes_viaje_destino` (
  `COD_PAQUETE_V` char(5) NOT NULL,
  `COD_DESTINO` char(6) NOT NULL,
  `NOMBRE_DESTINO` varchar(50) DEFAULT NULL,
  `DENOMINACION` varchar(50) NOT NULL,
  `ESTADIA_DESTINO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_viaje`
--

CREATE TABLE `personal_viaje` (
  `NOMBRE_PERS_V` varchar(50) NOT NULL,
  `APELLIDO_PERS_V` varchar(50) NOT NULL,
  `CARGO_PERS_V` varchar(20) NOT NULL,
  `NRO_DNI_PERS_V` char(8) NOT NULL,
  `TELEFONO_PERS_V` char(9) NOT NULL,
  `DISPONIBILIDAD_PERS_V` tinyint(1) NOT NULL,
  `COD_PRES_V` char(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `zonas_turisticas`
--

CREATE TABLE `zonas_turisticas` (
  `COD_ZONA_TUR` varchar(5) NOT NULL,
  `NOMBRE_ZONA_TUR` varchar(50) NOT NULL,
  `TIPO_ZONA_TUR` varchar(20) NOT NULL,
  `COD_DESTINO` char(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`COD_CLIE`);

--
-- Indices de la tabla `cronograma_actividad`
--
ALTER TABLE `cronograma_actividad`
  ADD PRIMARY KEY (`COD_PAQUETE_V`,`NRO_CRONOG_ACT`),
  ADD KEY `R_10` (`NRO_LISTA`);

--
-- Indices de la tabla `destino`
--
ALTER TABLE `destino`
  ADD PRIMARY KEY (`COD_DESTINO`);

--
-- Indices de la tabla `lista_viaje`
--
ALTER TABLE `lista_viaje`
  ADD PRIMARY KEY (`NRO_LISTA`);

--
-- Indices de la tabla `lista_viaje_cliente`
--
ALTER TABLE `lista_viaje_cliente`
  ADD PRIMARY KEY (`NRO_LISTA`,`COD_CLIE`),
  ADD KEY `R_7` (`COD_CLIE`);

--
-- Indices de la tabla `lista_viaje_personal_viaje`
--
ALTER TABLE `lista_viaje_personal_viaje`
  ADD PRIMARY KEY (`NRO_LISTA`,`COD_PRES_V`),
  ADD KEY `R_14` (`COD_PRES_V`);

--
-- Indices de la tabla `paquetes_viaje`
--
ALTER TABLE `paquetes_viaje`
  ADD PRIMARY KEY (`COD_PAQUETE_V`);

--
-- Indices de la tabla `paquetes_viaje_destino`
--
ALTER TABLE `paquetes_viaje_destino`
  ADD PRIMARY KEY (`COD_PAQUETE_V`,`COD_DESTINO`),
  ADD KEY `R_13` (`COD_DESTINO`);

--
-- Indices de la tabla `personal_viaje`
--
ALTER TABLE `personal_viaje`
  ADD PRIMARY KEY (`COD_PRES_V`);

--
-- Indices de la tabla `zonas_turisticas`
--
ALTER TABLE `zonas_turisticas`
  ADD PRIMARY KEY (`COD_ZONA_TUR`),
  ADD KEY `R_15` (`COD_DESTINO`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cronograma_actividad`
--
ALTER TABLE `cronograma_actividad`
  ADD CONSTRAINT `R_10` FOREIGN KEY (`NRO_LISTA`) REFERENCES `lista_viaje` (`NRO_LISTA`),
  ADD CONSTRAINT `R_11` FOREIGN KEY (`COD_PAQUETE_V`) REFERENCES `paquetes_viaje` (`COD_PAQUETE_V`);

--
-- Filtros para la tabla `lista_viaje_cliente`
--
ALTER TABLE `lista_viaje_cliente`
  ADD CONSTRAINT `R_7` FOREIGN KEY (`COD_CLIE`) REFERENCES `cliente` (`COD_CLIE`),
  ADD CONSTRAINT `R_8` FOREIGN KEY (`NRO_LISTA`) REFERENCES `lista_viaje` (`NRO_LISTA`);

--
-- Filtros para la tabla `lista_viaje_personal_viaje`
--
ALTER TABLE `lista_viaje_personal_viaje`
  ADD CONSTRAINT `R_14` FOREIGN KEY (`COD_PRES_V`) REFERENCES `personal_viaje` (`COD_PRES_V`),
  ADD CONSTRAINT `R_9` FOREIGN KEY (`NRO_LISTA`) REFERENCES `lista_viaje` (`NRO_LISTA`);

--
-- Filtros para la tabla `paquetes_viaje_destino`
--
ALTER TABLE `paquetes_viaje_destino`
  ADD CONSTRAINT `R_12` FOREIGN KEY (`COD_PAQUETE_V`) REFERENCES `paquetes_viaje` (`COD_PAQUETE_V`),
  ADD CONSTRAINT `R_13` FOREIGN KEY (`COD_DESTINO`) REFERENCES `destino` (`COD_DESTINO`);

--
-- Filtros para la tabla `zonas_turisticas`
--
ALTER TABLE `zonas_turisticas`
  ADD CONSTRAINT `R_15` FOREIGN KEY (`COD_DESTINO`) REFERENCES `destino` (`COD_DESTINO`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
