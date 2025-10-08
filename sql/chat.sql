-- phpMyAdmin SQL Dump
-- version 4.8.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-11-2018 a las 22:29:18
-- Versión del servidor: 10.1.34-MariaDB
-- Versión de PHP: 7.2.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `chatt`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `chat`
--

CREATE TABLE `chat` (
  `ID` int(11) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Mensaje` varchar(255) NOT NULL,
  `Actividad` varchar(15) NOT NULL,
  `Fecha` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Volcado de datos para la tabla `chat`
--

INSERT INTO `chat` (`ID`, `Nombre`, `Mensaje`, `Actividad`, `Fecha`) VALUES
(1, 'Arturo', 'Hola', 'Actividad 1', '2018-11-26 21:16:10'),
(2, 'Arturo', 'Hola', 'Actividad 1', '2018-11-26 21:16:33'),
(3, 'Yo', 'Hola x2', 'Actividad 10', '2018-11-26 21:21:44'),
(4, 'Yo', 'Hola x2', 'Actividad 10', '2018-11-26 21:21:47'),
(5, 'Yox2', 'Hola x2', 'Actividad 9', '2018-11-26 21:22:36'),
(6, 'Yo x3', 'Hola x3', '1', '2018-11-26 21:25:11'),
(7, '', '', 'Actividad 1', '2018-11-26 21:26:20'),
(8, '', '', 'Actividad 1', '2018-11-26 21:26:20'),
(9, '', '', 'Actividad 1', '2018-11-26 21:26:20'),
(10, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:34'),
(11, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:40'),
(12, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:40'),
(13, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:41'),
(14, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:41'),
(15, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:41'),
(16, 'SAsaf', 'asfa', 'Actividad 8', '2018-11-26 21:26:41');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `chat`
--
ALTER TABLE `chat`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `chat`
--
ALTER TABLE `chat`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
