-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-09-2025 a las 18:03:17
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
-- Base de datos: `ventas_bd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boleta`
--

CREATE TABLE `boleta` (
  `num_boleta` char(7) NOT NULL,
  `fech_emision` date NOT NULL,
  `id_cliente` char(6) DEFAULT NULL,
  `cod_empleado` char(5) DEFAULT NULL,
  `estado_boleta` varchar(20) NOT NULL,
  `total` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `boleta`
--

INSERT INTO `boleta` (`num_boleta`, `fech_emision`, `id_cliente`, `cod_empleado`, `estado_boleta`, `total`) VALUES
('B000001', '2024-01-10', 'C00001', 'E0001', 'Pagado', 150.00),
('B000002', '2024-01-11', 'C00002', 'E0002', 'Pendiente', 200.50),
('B000003', '2024-01-12', 'C00003', 'E0003', 'Pagado', 320.75),
('B000004', '2024-01-13', 'C00004', 'E0004', 'Cancelado', 100.00),
('B000005', '2024-01-14', 'C00005', 'E0005', 'Pagado', 450.20),
('B000006', '2024-01-15', 'C00006', 'E0006', 'Pendiente', 220.00),
('B000007', '2024-01-16', 'C00007', 'E0007', 'Pagado', 180.40),
('B000008', '2024-01-17', 'C00008', 'E0008', 'Pagado', 275.30);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cargo`
--

CREATE TABLE `cargo` (
  `cod_cargo` char(3) NOT NULL,
  `nombre_cargo` varchar(20) NOT NULL,
  `sueldo_basico` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cargo`
--

INSERT INTO `cargo` (`cod_cargo`, `nombre_cargo`, `sueldo_basico`) VALUES
('001', 'Gerente', 5000.00),
('002', 'Vendedor', 1500.00),
('003', 'Cajero', 1200.00),
('004', 'Almacenero', 1300.00),
('005', 'Supervisor', 2000.00),
('006', 'Analista', 2500.00),
('007', 'Chofer', 1100.00),
('008', 'Personal Limpieza', 900.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `cod_categoria` char(6) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`cod_categoria`, `nombre`) VALUES
('CAT001', 'Electrónica'),
('CAT002', 'Ropa'),
('CAT003', 'Alimentos'),
('CAT004', 'Hogar'),
('CAT005', 'Deportes'),
('CAT006', 'Juguetes'),
('CAT007', 'Libros'),
('CAT008', 'Belleza');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` char(6) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `apellido` varchar(30) NOT NULL,
  `fono` char(9) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `id_direccion` char(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre`, `apellido`, `fono`, `email`, `id_direccion`) VALUES
('C00001', 'Ana', 'Pérez', '987654321', 'ana.perez@mail.com', 'D001'),
('C00002', 'Luis', 'Gómez', '987654322', 'luis.gomez@mail.com', 'D002'),
('C00003', 'María', 'Lopez', '987654323', 'maria.lopez@mail.com', 'D003'),
('C00004', 'Jorge', 'Ramírez', '987654324', 'jorge.ramirez@mail.com', 'D004'),
('C00005', 'Sofía', 'Martínez', '987654325', 'sofia.martinez@mail.com', 'D005'),
('C00006', 'Carlos', 'Díaz', '987654326', 'carlos.diaz@mail.com', 'D006'),
('C00007', 'Elena', 'Torres', '987654327', 'elena.torres@mail.com', 'D007'),
('C00008', 'Pedro', 'Vargas', '987654328', 'pedro.vargas@mail.com', 'D008');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_boleta`
--

CREATE TABLE `detalle_boleta` (
  `num_boleta` char(7) NOT NULL,
  `id_producto` char(6) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `importe` decimal(15,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_boleta`
--

INSERT INTO `detalle_boleta` (`num_boleta`, `id_producto`, `cantidad`, `importe`, `igv`) VALUES
('B000001', 'P00001', 1, 999.99, 18.00),
('B000001', 'P00002', 2, 99.98, 18.00),
('B000002', 'P00003', 10, 35.00, 18.00),
('B000003', 'P00004', 1, 350.00, 18.00),
('B000004', 'P00005', 3, 75.00, 18.00),
('B000005', 'P00006', 5, 75.00, 18.00),
('B000006', 'P00007', 2, 40.00, 18.00),
('B000007', 'P00008', 4, 74.00, 18.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direccion`
--

CREATE TABLE `direccion` (
  `id_direccion` char(5) NOT NULL,
  `distrito` varchar(50) NOT NULL,
  `provincia` varchar(50) NOT NULL,
  `departamento` varchar(50) NOT NULL,
  `detalle_dirc` varchar(50) NOT NULL,
  `referencia` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direccion`
--

INSERT INTO `direccion` (`id_direccion`, `distrito`, `provincia`, `departamento`, `detalle_dirc`, `referencia`) VALUES
('D001', 'Miraflores', 'Lima', 'Lima', 'Av. Larco 123', 'Frente al parque'),
('D002', 'San Isidro', 'Lima', 'Lima', 'Calle Las Begonias 45', 'Cerca a la iglesia'),
('D003', 'Barranco', 'Lima', 'Lima', 'Av. Grau 89', 'Al lado del museo'),
('D004', 'Surco', 'Lima', 'Lima', 'Calle Los Álamos 32', 'Junto a la universidad'),
('D005', 'San Miguel', 'Lima', 'Lima', 'Av. La Marina 100', 'Cerca al centro comercial'),
('D006', 'La Molina', 'Lima', 'Lima', 'Av. La Fontana 210', 'Frente al hospital'),
('D007', 'Jesús María', 'Lima', 'Lima', 'Av. San Felipe 76', 'Cerca al mercado'),
('D008', 'Lince', 'Lima', 'Lima', 'Jr. Los Eucaliptos 54', 'Junto a la comisaría');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `direccion_cliente`
--

CREATE TABLE `direccion_cliente` (
  `id_cliente` char(6) NOT NULL,
  `id_direccion` char(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `direccion_cliente`
--

INSERT INTO `direccion_cliente` (`id_cliente`, `id_direccion`) VALUES
('C00001', 'D001'),
('C00002', 'D002'),
('C00003', 'D003'),
('C00004', 'D004'),
('C00005', 'D005'),
('C00006', 'D006'),
('C00007', 'D007'),
('C00008', 'D008');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `cod_empleado` char(5) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `apellido` varchar(30) NOT NULL,
  `dni_empl` char(8) NOT NULL,
  `est_civil` char(1) DEFAULT NULL,
  `nivel_educa` varchar(100) DEFAULT NULL,
  `telefono` char(9) NOT NULL,
  `email` varchar(50) NOT NULL,
  `fec_ingreso` date NOT NULL,
  `id_direccion` char(5) DEFAULT NULL,
  `cod_cargo` char(3) DEFAULT NULL,
  `id_sede` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`cod_empleado`, `nombre`, `apellido`, `dni_empl`, `est_civil`, `nivel_educa`, `telefono`, `email`, `fec_ingreso`, `id_direccion`, `cod_cargo`, `id_sede`) VALUES
('E0001', 'Juan', 'Lopez', '12345678', 'S', 'Universitario', '987111111', 'juan.lopez@mail.com', '2020-01-15', 'D001', '001', 'S001'),
('E0002', 'Marta', 'Gomez', '87654321', 'C', 'Secundaria', '987222222', 'marta.gomez@mail.com', '2019-03-10', 'D002', '002', 'S002'),
('E0003', 'Pedro', 'Ramirez', '23456789', 'S', 'Técnico', '987333333', 'pedro.ramirez@mail.com', '2021-07-22', 'D003', '003', 'S003'),
('E0004', 'Lucía', 'Fernandez', '98765432', 'C', 'Universitario', '987444444', 'lucia.fernandez@mail.com', '2018-11-05', 'D004', '004', 'S004'),
('E0005', 'Carlos', 'Diaz', '34567890', 'S', 'Secundaria', '987555555', 'carlos.diaz@mail.com', '2020-06-18', 'D005', '005', 'S005'),
('E0006', 'Elena', 'Torres', '45678901', 'C', 'Universitario', '987666666', 'elena.torres@mail.com', '2017-08-30', 'D006', '006', 'S006'),
('E0007', 'Mario', 'Vargas', '56789012', 'S', 'Secundaria', '987777777', 'mario.vargas@mail.com', '2019-12-12', 'D007', '007', 'S007'),
('E0008', 'Sofia', 'Martinez', '67890123', 'C', 'Universitario', '987888888', 'sofia.martinez@mail.com', '2021-04-25', 'D008', '008', 'S008');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` char(6) NOT NULL,
  `descripcion` varchar(100) NOT NULL,
  `precio_venta` decimal(10,2) NOT NULL,
  `stock_minimo` int(11) DEFAULT NULL,
  `stock_actual` int(11) NOT NULL,
  `cod_categoria` char(6) DEFAULT NULL,
  `id_sede` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `descripcion`, `precio_venta`, `stock_minimo`, `stock_actual`, `cod_categoria`, `id_sede`) VALUES
('P00001', 'Smartphone XYZ', 999.99, 5, 20, 'CAT001', 'S001'),
('P00002', 'Jeans Azul', 49.99, 10, 50, 'CAT002', 'S002'),
('P00003', 'Arroz Integral 1kg', 3.50, 15, 100, 'CAT003', 'S003'),
('P00004', 'Sofá 3 plazas', 350.00, 2, 5, 'CAT004', 'S004'),
('P00005', 'Balón de fútbol', 25.00, 8, 30, 'CAT005', 'S005'),
('P00006', 'Muñeca Barbie', 15.00, 10, 40, 'CAT006', 'S006'),
('P00007', 'Libro de cocina', 20.00, 3, 25, 'CAT007', 'S007'),
('P00008', 'Crema facial', 18.50, 12, 60, 'CAT008', 'S008');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sede`
--

CREATE TABLE `sede` (
  `id_sede` varchar(4) NOT NULL,
  `m2` decimal(10,2) NOT NULL,
  `aforo` char(5) NOT NULL,
  `pisos` char(2) DEFAULT NULL,
  `ubicacion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `sede`
--

INSERT INTO `sede` (`id_sede`, `m2`, `aforo`, `pisos`, `ubicacion`) VALUES
('S001', 500.00, '100', '2', 'Av. Principal 123, Ciudad A'),
('S002', 750.00, '150', '3', 'Calle Secundaria 45, Ciudad B'),
('S003', 300.00, '80', '1', 'Av. Central 67, Ciudad C'),
('S004', 600.00, '120', '2', 'Paseo Verde 78, Ciudad D'),
('S005', 450.00, '90', '1', 'Plaza Mayor 12, Ciudad E'),
('S006', 800.00, '200', '4', 'Av. Sol 34, Ciudad F'),
('S007', 550.00, '110', '2', 'Calle Luna 56, Ciudad G'),
('S008', 400.00, '95', '1', 'Av. Estrella 89, Ciudad H');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `boleta`
--
ALTER TABLE `boleta`
  ADD PRIMARY KEY (`num_boleta`),
  ADD KEY `fk_boleta_cliente` (`id_cliente`),
  ADD KEY `fk_boleta_empleado` (`cod_empleado`);

--
-- Indices de la tabla `cargo`
--
ALTER TABLE `cargo`
  ADD PRIMARY KEY (`cod_cargo`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`cod_categoria`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD KEY `fk_cliente_direccion` (`id_direccion`);

--
-- Indices de la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  ADD PRIMARY KEY (`num_boleta`,`id_producto`),
  ADD KEY `fk_detalle_boleta_producto` (`id_producto`);

--
-- Indices de la tabla `direccion`
--
ALTER TABLE `direccion`
  ADD PRIMARY KEY (`id_direccion`);

--
-- Indices de la tabla `direccion_cliente`
--
ALTER TABLE `direccion_cliente`
  ADD PRIMARY KEY (`id_cliente`,`id_direccion`),
  ADD KEY `fk_dir_cli_direccion` (`id_direccion`);

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`cod_empleado`),
  ADD KEY `fk_empleado_direccion` (`id_direccion`),
  ADD KEY `fk_empleado_cargo` (`cod_cargo`),
  ADD KEY `fk_empleado_sede` (`id_sede`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `fk_producto_categoria` (`cod_categoria`),
  ADD KEY `fk_producto_sede` (`id_sede`);

--
-- Indices de la tabla `sede`
--
ALTER TABLE `sede`
  ADD PRIMARY KEY (`id_sede`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `boleta`
--
ALTER TABLE `boleta`
  ADD CONSTRAINT `fk_boleta_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  ADD CONSTRAINT `fk_boleta_empleado` FOREIGN KEY (`cod_empleado`) REFERENCES `empleado` (`cod_empleado`);

--
-- Filtros para la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `fk_cliente_direccion` FOREIGN KEY (`id_direccion`) REFERENCES `direccion` (`id_direccion`);

--
-- Filtros para la tabla `detalle_boleta`
--
ALTER TABLE `detalle_boleta`
  ADD CONSTRAINT `fk_detalle_boleta_boleta` FOREIGN KEY (`num_boleta`) REFERENCES `boleta` (`num_boleta`),
  ADD CONSTRAINT `fk_detalle_boleta_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`);

--
-- Filtros para la tabla `direccion_cliente`
--
ALTER TABLE `direccion_cliente`
  ADD CONSTRAINT `fk_dir_cli_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  ADD CONSTRAINT `fk_dir_cli_direccion` FOREIGN KEY (`id_direccion`) REFERENCES `direccion` (`id_direccion`);

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `fk_empleado_cargo` FOREIGN KEY (`cod_cargo`) REFERENCES `cargo` (`cod_cargo`),
  ADD CONSTRAINT `fk_empleado_direccion` FOREIGN KEY (`id_direccion`) REFERENCES `direccion` (`id_direccion`),
  ADD CONSTRAINT `fk_empleado_sede` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`);

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `fk_producto_categoria` FOREIGN KEY (`cod_categoria`) REFERENCES `categorias` (`cod_categoria`),
  ADD CONSTRAINT `fk_producto_sede` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
