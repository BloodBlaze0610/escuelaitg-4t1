-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-11-2026 a las 15:38:15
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
-- Base de datos: `saeigh`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `matricula_al` varchar(15) DEFAULT NULL,
  `nombre_al` varchar(15) DEFAULT NULL,
  `apaterno_al` varchar(15) DEFAULT NULL,
  `amaterno_al` varchar(15) DEFAULT NULL,
  `dom_al` varchar(80) DEFAULT NULL,
  `mail_al` varchar(50) DEFAULT NULL,
  `tel_al` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`matricula_al`, `nombre_al`, `apaterno_al`, `amaterno_al`, `dom_al`, `mail_al`, `tel_al`) VALUES
('2026001', 'Israel', 'Garduño', 'Heredia', 'Cuauhtemoc', 'isrgarher17@gmail.com', '5561599011'),
('2026001', 'Leonardo', 'Villaseñor', 'Vazquezz', 'tlanepantla', 'dodo2345@gmail.com', '5617066725'),
('2026005', 'Jonathan', 'Ramirez', 'Bautista', 'Guadalupe Chalma', 'jonybram@gmail.com', '5523127890'),
('20260017', 'Ximena', 'Ruiz', 'Hernandez', 'tlanepantla', 'menitarr23@gmail.com', '5531276589'),
('2026009', 'Karen', 'AltaMar', 'Lopez', 'Guadalupe Chalma', 'karitl78@gmail.com', '5589654127');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asigmat`
--

CREATE TABLE `asigmat` (
  `id_asigmat` int(11) NOT NULL,
  `id_mat` varchar(25) NOT NULL,
  `id_alumno` varchar(15) NOT NULL,
  `id_profesor` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asigmat`
--

INSERT INTO `asigmat` (`id_asigmat`, `id_mat`, `id_alumno`, `id_profesor`) VALUES
(1, 'Base de Datos', '2026005', 'PROF001'),
(2, 'Programacionll', '20260017', 'PROF001'),
(3, 'Base de Datos', '2026001', 'PROF001');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `capcal`
--

CREATE TABLE `capcal` (
  `id_capcal` int(11) NOT NULL,
  `id_alumno` varchar(15) NOT NULL,
  `cal` decimal(5,2) NOT NULL,
  `id_unidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `capcal`
--

INSERT INTO `capcal` (`id_capcal`, `id_alumno`, `cal`, `id_unidad`) VALUES
(1, '2026001', 90.35, 1),
(2, '2026001', 80.00, 1),
(3, '2026005', 90.00, 1),
(4, '2026001', 78.50, 1),
(5, '2026009', 87.90, 3),
(6, '2026009', 79.56, 1),
(7, '2026009', 100.00, 1),
(8, '2026001', 95.00, 1),
(9, '2026005', 70.00, 1),
(10, '20260017', 83.45, 1),
(11, '2026001', 67.12, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupo`
--

CREATE TABLE `grupo` (
  `descripcion_grupo` varchar(15) DEFAULT 'ALTA'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `grupo`
--

INSERT INTO `grupo` (`descripcion_grupo`) VALUES
('4T1'),
('1T1'),
('2T1'),
('3T1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `insgrup`
--

CREATE TABLE `insgrup` (
  `id_in` int(11) NOT NULL,
  `id_grupo` varchar(15) NOT NULL,
  `id_alumno` varchar(15) NOT NULL,
  `status_ins` varchar(20) NOT NULL DEFAULT 'Acta'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `insgrup`
--

INSERT INTO `insgrup` (`id_in`, `id_grupo`, `id_alumno`, `status_ins`) VALUES
(1, '4T1', '2026001', 'Acta'),
(2, '2T1', '2026001', 'Acta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `descripcion_mat` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`descripcion_mat`) VALUES
('Base de Datos'),
('Programacionll'),
('Circuitos Electricos y El'),
('Taller de Ingeneria de So');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `profesores`
--

CREATE TABLE `profesores` (
  `nocontrol_prof` varchar(15) DEFAULT NULL,
  `nombre_prof` varchar(15) DEFAULT NULL,
  `apaterno_prof` varchar(15) DEFAULT NULL,
  `amaterno_prof` varchar(15) DEFAULT NULL,
  `dom_prof` varchar(80) DEFAULT NULL,
  `mail_prof` varchar(50) DEFAULT NULL,
  `tel_prof` varchar(35) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `profesores`
--

INSERT INTO `profesores` (`nocontrol_prof`, `nombre_prof`, `apaterno_prof`, `amaterno_prof`, `dom_prof`, `mail_prof`, `tel_prof`) VALUES
('PROF001', 'Carlos', 'Gonzales', 'Hernandez', 'CDMX', 'carlos@gmail.com', '5567231904'),
('PROF002', 'Oscar', 'Marin', 'Kuliger', 'Azcapotzalco', 'kuli7654j@icloud.com', '5634521789'),
('PROF003', 'Olivia', 'Galvan', 'Monroy', 'Tlanepantla', 'oligalmon590@gmail.com', '5590567123'),
('PROF004', 'Abigail', 'Lopez', 'Martinez', 'Venustiano Carranza', 'abilm12@gmail.com', '5589012645');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puesto`
--

CREATE TABLE `puesto` (
  `id_puesto` int(11) NOT NULL,
  `descripcion_puesto` varchar(50) NOT NULL,
  `status_puesto` varchar(10) DEFAULT 'ACTA'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `puesto`
--

INSERT INTO `puesto` (`id_puesto`, `descripcion_puesto`, `status_puesto`) VALUES
(1, 'Administrador', 'ACTA'),
(2, 'Profesor', 'ACTA'),
(3, 'Alumno', 'ACTA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `unidad`
--

CREATE TABLE `unidad` (
  `id_unidad` int(11) NOT NULL,
  `descripcion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `unidad`
--

INSERT INTO `unidad` (`id_unidad`, `descripcion`) VALUES
(1, 'U1'),
(2, 'U2'),
(3, 'U3'),
(4, 'U4'),
(5, 'U5'),
(6, 'U6');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_user` int(11) NOT NULL,
  `nombreuser` varchar(50) NOT NULL,
  `identificador` varchar(50) DEFAULT NULL,
  `pwuser` varchar(255) NOT NULL,
  `puesto` int(11) NOT NULL,
  `status_user` varchar(10) DEFAULT 'ACTA'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_user`, `nombreuser`, `identificador`, `pwuser`, `puesto`, `status_user`) VALUES
(1, 'admin', NULL, '81dc9bdb52d04dc20036dbd8313ed055', 1, 'ACTA'),
(2, 'profesor1', NULL, '81dc9bdb52d04dc20036dbd8313ed055', 2, 'ACTA'),
(3, 'alumno1', NULL, '81dc9bdb52d04dc20036dbd8313ed055', 3, 'ACTA'),
(4, 'admin', 'ADM-001', '81dc9bdb52d04dc20036dbd8313ed055', 1, 'ACTA'),
(5, 'profesor1', '241250352', '81dc9bdb52d04dc20036dbd8313ed055', 2, 'ACTA'),
(6, 'alumno1', '241250351', '81dc9bdb52d04dc20036dbd8313ed055', 3, 'ACTA'),
(7, 'Oscar', 'PROF002', '81dc9bdb52d04dc20036dbd8313ed055', 2, 'ACTA'),
(8, 'Olivia', 'PROF003', '81dc9bdb52d04dc20036dbd8313ed055', 2, 'ACTA'),
(9, 'Abigail', 'PROF004', '81dc9bdb52d04dc20036dbd8313ed055', 2, 'ACTA'),
(10, 'admin', 'ADMIN01', '81dc9bdb52d04dc20036dbd8313ed055', 1, 'ACTA');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asigmat`
--
ALTER TABLE `asigmat`
  ADD PRIMARY KEY (`id_asigmat`);

--
-- Indices de la tabla `capcal`
--
ALTER TABLE `capcal`
  ADD PRIMARY KEY (`id_capcal`);

--
-- Indices de la tabla `insgrup`
--
ALTER TABLE `insgrup`
  ADD PRIMARY KEY (`id_in`);

--
-- Indices de la tabla `puesto`
--
ALTER TABLE `puesto`
  ADD PRIMARY KEY (`id_puesto`);

--
-- Indices de la tabla `unidad`
--
ALTER TABLE `unidad`
  ADD PRIMARY KEY (`id_unidad`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `puesto` (`puesto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asigmat`
--
ALTER TABLE `asigmat`
  MODIFY `id_asigmat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `capcal`
--
ALTER TABLE `capcal`
  MODIFY `id_capcal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `insgrup`
--
ALTER TABLE `insgrup`
  MODIFY `id_in` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `puesto`
--
ALTER TABLE `puesto`
  MODIFY `id_puesto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `unidad`
--
ALTER TABLE `unidad`
  MODIFY `id_unidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`puesto`) REFERENCES `puesto` (`id_puesto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
