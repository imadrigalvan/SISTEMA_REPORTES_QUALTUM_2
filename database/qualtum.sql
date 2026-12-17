-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-12-2026 a las 04:38:09
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `qualtum`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `areas`
--

CREATE TABLE `areas` (
  `id` int(11) NOT NULL,
  `nombre_area` varchar(50) DEFAULT NULL,
  `linea` varchar(20) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `nombre_parte` varchar(100) DEFAULT NULL,
  `numero_parte` varchar(100) DEFAULT NULL,
  `numero_serie` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `motivo` text DEFAULT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `tiene_linea` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `areas`
--

INSERT INTO `areas` (`id`, `nombre_area`, `linea`, `area`, `nombre_parte`, `numero_parte`, `numero_serie`, `descripcion`, `motivo`, `archivo`, `tiene_linea`) VALUES
(4, NULL, '', 'maquinado', 'cylinder with sleeve', '413177,413176,413116', '', 'cylinder with sleeve', 'apoyo en actividades de medición ', 'reporte.jpeg', 'no'),
(5, NULL, 'Línea 4', 'pwc', 'duck support2', '', '', 'duck support2', 'validar falta de componente ', '69e6648d078da.png', 'si'),
(6, NULL, '', 'incoming', 'lavado', '', '', 'lavado ', 'lavado de grasa ', 'reporte.jpeg', 'no'),
(7, NULL, 'Línea 3', 'rotax', 'mono crank case', '12345', '', 'MONO CRANK CASE ', 'LOCTTITE EN TORNILLO', 'Calendario de Estadía 2025 -2026 (1).pdf', 'si');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `condiciones`
--

CREATE TABLE `condiciones` (
  `id` int(11) NOT NULL,
  `reporte_id` int(11) DEFAULT NULL,
  `condicion` varchar(100) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `condiciones`
--

INSERT INTO `condiciones` (`id`, `reporte_id`, `condicion`, `cantidad`) VALUES
(1, 1, 'diametro ', 0),
(2, 2, 'diametro ', 3),
(3, 2, 'porosidad ', 2),
(4, 3, 'diametro ', 3),
(5, 3, 'porosidad ', 2),
(6, 4, 'diametro', 1),
(7, 4, 'porosidad', 1),
(8, 5, 'diametro', 1),
(9, 5, 'porosidad', 1),
(10, 6, 'diametro', 1),
(11, 6, 'porosidad', 1),
(12, 7, 'diametro ', 3),
(13, 7, 'porosidad', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id` int(11) NOT NULL,
  `turno` char(1) DEFAULT NULL,
  `nombre_parte` varchar(100) DEFAULT NULL,
  `folio` varchar(20) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `inspector_id` int(11) DEFAULT NULL,
  `piezas_ok` int(11) DEFAULT NULL,
  `piezas_scrap` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT 0,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `horas_efectivas` int(11) DEFAULT NULL,
  `tiempo_comida` int(11) DEFAULT NULL,
  `area_id` int(11) DEFAULT NULL,
  `linea` varchar(20) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `motivo` text DEFAULT NULL,
  `rebajadas` int(11) DEFAULT NULL,
  `comentarios` text DEFAULT NULL,
  `estado` enum('pendiente','firmado') DEFAULT 'pendiente',
  `firmado_por` int(11) DEFAULT NULL,
  `fecha_firma` datetime DEFAULT NULL,
  `firma_path` varchar(255) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `rol_creador` varchar(20) DEFAULT NULL,
  `firmado` tinyint(4) DEFAULT 0,
  `supervisor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reportes`
--

INSERT INTO `reportes` (`id`, `turno`, `nombre_parte`, `folio`, `fecha`, `inspector_id`, `piezas_ok`, `piezas_scrap`, `cantidad`, `hora_inicio`, `hora_fin`, `horas_efectivas`, `tiempo_comida`, `area_id`, `linea`, `descripcion`, `motivo`, `rebajadas`, `comentarios`, `estado`, `firmado_por`, `fecha_firma`, `firma_path`, `usuario_id`, `rol_creador`, `firmado`, `supervisor_id`) VALUES
(1, 'A', 'cylinder wiht sleeve', '0415B105', '2026-04-10', 1, 120, 20, 0, '00:50:00', '06:50:00', NULL, NULL, 0, NULL, 'cylinder with sleeve', 'apoyo en activades de medición en laboratorio', NULL, NULL, 'firmado', 2, '2026-04-20 07:42:51', NULL, NULL, NULL, 0, NULL),
(2, 'B', 'duck support2', '0415B105', '2026-04-10', 1, 140, 5, 0, '16:00:00', '00:30:00', 8, 45, 5, NULL, 'duck support2', 'validar falta de componente ', 0, 'eef', 'pendiente', NULL, NULL, NULL, 1, 'inspector', 0, NULL),
(3, 'B', 'duck support2', '0415B105', '2026-04-10', 1, 140, 5, 0, '16:00:00', '00:30:00', 8, 45, 5, NULL, 'duck support2', 'validar falta de componente ', 0, 'eef', 'pendiente', NULL, NULL, NULL, 1, 'inspector', 0, NULL),
(4, 'A', 'cylinder with sleeve', '0422A112', '2026-04-22', 1, 78, 2, 0, '06:30:00', '16:30:00', 9, 30, 4, NULL, 'cylinder with sleeve', 'apoyo en actividades de medición ', 0, 'maquina c', 'pendiente', NULL, NULL, NULL, 1, 'inspector', 0, NULL),
(5, 'B', 'cylinder with sleeve', '0422B112', '2026-04-22', 1, 78, 2, 0, '16:00:00', '00:30:00', 8, 45, 4, NULL, 'cylinder with sleeve', 'apoyo en actividades de medición ', 0, 'maquina c', 'pendiente', NULL, NULL, NULL, 1, 'inspector', 0, NULL),
(6, 'C', 'cylinder with sleeve', '0422C112', '2026-04-22', 1, 78, 2, 79, '00:30:00', '06:30:00', 6, 45, 4, '', 'cylinder with sleeve', 'apoyo en actividades de medición ', 0, 'MAQUINA C', 'pendiente', NULL, NULL, NULL, 1, 'inspector', 0, NULL),
(7, 'A', 'cylinder with sleeve', '0415B105', '2026-04-10', 1, 140, 5, 145, '16:00:00', '00:30:00', 8, 45, 4, '', 'cylinder with sleeve', 'apoyo en actividades de medición ', 0, 'DVDV', 'firmado', 2, '2026-04-22 13:52:46', '../assets/firmas/firma_7.png', 1, 'inspector', 0, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte_partes`
--

CREATE TABLE `reporte_partes` (
  `id` int(11) NOT NULL,
  `reporte_id` int(11) DEFAULT NULL,
  `numero_parte` varchar(50) DEFAULT NULL,
  `serie_lote` varchar(50) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `numero_empleado` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `rol` enum('inspector','supervisor') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `numero_empleado`, `password`, `rol`) VALUES
(1, 'Alexis Ramos ', '5517', '12345', 'inspector'),
(2, 'Rodrigo Barragan ', '6517', '12345', 'supervisor'),
(3, 'pedro olea ', '7517', '$2y$10$/uzKJgVQqxbJ2WfOxy/S2u3joFnAJWVrAPf0cR9Zn6R04ef7m7VzC', 'inspector'),
(4, 'adriana barragan galvan ', '4050', '$2y$10$vNBGGzOxZQcss8MI.Lo7E.EWROj02PpZ2oPfTBu5OZ8pr2zImDvgG', 'supervisor'),
(5, 'Isabel Leyva ', '8517', '$2y$10$RvGGAlZsjFtVLz6bTu7xHu1zFUjWnCOhrMDzBLtf2uNByyQuyHnee', 'supervisor');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `areas`
--
ALTER TABLE `areas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `condiciones`
--
ALTER TABLE `condiciones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reporte_partes`
--
ALTER TABLE `reporte_partes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_empleado` (`numero_empleado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `areas`
--
ALTER TABLE `areas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `condiciones`
--
ALTER TABLE `condiciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `reporte_partes`
--
ALTER TABLE `reporte_partes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
