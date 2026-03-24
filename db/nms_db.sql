-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 02-03-2026 a las 00:37:24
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
-- Base de datos: `nms_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alerta`
--

CREATE TABLE `alerta` (
  `id_alerta` bigint(20) NOT NULL,
  `id_evento_origen` bigint(20) NOT NULL,
  `tipo_alerta` varchar(80) NOT NULL,
  `severidad` enum('CRITICAL','MAJOR','MINOR','WARNING','INFO') NOT NULL DEFAULT 'INFO',
  `estado` enum('OPEN','ACK','RESOLVED','CLOSED') NOT NULL DEFAULT 'OPEN',
  `descripcion` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `ack_at` datetime DEFAULT NULL,
  `ack_by` int(11) DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `resolved_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alerta_historial`
--

CREATE TABLE `alerta_historial` (
  `id_historial` bigint(20) NOT NULL,
  `id_alerta` bigint(20) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `accion` enum('CREATED','ACK','COMMENT','RESOLVED','CLOSED','REOPENED') NOT NULL,
  `comentario` text DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudad`
--

CREATE TABLE `ciudad` (
  `id_ciudad` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contacto`
--

CREATE TABLE `contacto` (
  `id_contacto` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `cargo` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `notas` text DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `ruc_nit` varchar(30) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `estado` enum('ACTIVA','SUSPENDIDA') NOT NULL DEFAULT 'ACTIVA',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa_usuario`
--

CREATE TABLE `empresa_usuario` (
  `id_empresa` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `es_admin` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo`
--

CREATE TABLE `equipo` (
  `id_equipo` int(11) NOT NULL,
  `id_nodo` int(11) NOT NULL,
  `hostname` varchar(120) NOT NULL,
  `ip_gestion` varchar(45) NOT NULL,
  `modelo` varchar(120) DEFAULT NULL,
  `serial` varchar(120) DEFAULT NULL,
  `id_marca` int(11) NOT NULL,
  `id_tipo` int(11) NOT NULL,
  `estado_operativo` enum('UP','DOWN','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo_contacto`
--

CREATE TABLE `equipo_contacto` (
  `id_equipo` int(11) NOT NULL,
  `id_contacto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evento`
--

CREATE TABLE `evento` (
  `id_evento` bigint(20) NOT NULL,
  `id_interface` int(11) DEFAULT NULL,
  `id_equipo` int(11) DEFAULT NULL,
  `id_nodo` int(11) DEFAULT NULL,
  `tipo_evento` varchar(80) NOT NULL,
  `severidad` enum('CRITICAL','MAJOR','MINOR','WARNING','INFO') NOT NULL DEFAULT 'INFO',
  `descripcion` text DEFAULT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `origen` enum('SNMP','SYSLOG','PING','AGENT','MANUAL') NOT NULL DEFAULT 'PING'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `interface`
--

CREATE TABLE `interface` (
  `id_interface` int(11) NOT NULL,
  `id_equipo` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `velocidad` varchar(40) DEFAULT NULL,
  `estado` enum('UP','DOWN','ADMIN_DOWN','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
  `last_change` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mapa_red`
--

CREATE TABLE `mapa_red` (
  `id_mapa` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marca`
--

CREATE TABLE `marca` (
  `id_marca` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `marca`
--

INSERT INTO `marca` (`id_marca`, `nombre`) VALUES
(1, 'Cisco'),
(5, 'HP'),
(4, 'Huawei'),
(2, 'Juniper'),
(3, 'MikroTik');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nodo`
--

CREATE TABLE `nodo` (
  `id_nodo` int(11) NOT NULL,
  `id_empresa` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `ip_gestion` varchar(45) DEFAULT NULL,
  `id_ciudad` int(11) NOT NULL,
  `id_mapa` int(11) NOT NULL,
  `id_usuario_responsable` int(11) DEFAULT NULL,
  `ubicacion` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nodo_contacto`
--

CREATE TABLE `nodo_contacto` (
  `id_nodo` int(11) NOT NULL,
  `id_contacto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre`) VALUES
(1, 'ADMIN'),
(3, 'LECTOR'),
(2, 'OPERADOR');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_equipo`
--

CREATE TABLE `tipo_equipo` (
  `id_tipo` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `tipo_equipo`
--

INSERT INTO `tipo_equipo` (`id_tipo`, `nombre`) VALUES
(5, 'AccessPoint'),
(3, 'Firewall'),
(1, 'Router'),
(4, 'Servidor'),
(2, 'Switch');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nombre_completo` varchar(120) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `id_rol` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alerta`
--
ALTER TABLE `alerta`
  ADD PRIMARY KEY (`id_alerta`),
  ADD KEY `fk_alerta_evento_origen` (`id_evento_origen`),
  ADD KEY `fk_alerta_ack_by` (`ack_by`),
  ADD KEY `fk_alerta_resolved_by` (`resolved_by`),
  ADD KEY `idx_alerta_estado` (`estado`),
  ADD KEY `idx_alerta_created` (`created_at`),
  ADD KEY `idx_alerta_severidad` (`severidad`);

--
-- Indices de la tabla `alerta_historial`
--
ALTER TABLE `alerta_historial`
  ADD PRIMARY KEY (`id_historial`),
  ADD KEY `fk_hist_usuario` (`id_usuario`),
  ADD KEY `idx_hist_alerta_fecha` (`id_alerta`,`fecha`);

--
-- Indices de la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD PRIMARY KEY (`id_ciudad`),
  ADD UNIQUE KEY `uk_ciudad_empresa` (`id_empresa`,`nombre`);

--
-- Indices de la tabla `contacto`
--
ALTER TABLE `contacto`
  ADD PRIMARY KEY (`id_contacto`),
  ADD KEY `fk_contacto_empresa` (`id_empresa`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id_empresa`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `empresa_usuario`
--
ALTER TABLE `empresa_usuario`
  ADD PRIMARY KEY (`id_empresa`,`id_usuario`),
  ADD KEY `fk_empusu_usuario` (`id_usuario`);

--
-- Indices de la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD PRIMARY KEY (`id_equipo`),
  ADD UNIQUE KEY `uk_equipo_ip` (`ip_gestion`),
  ADD UNIQUE KEY `uk_equipo_nodo_host` (`id_nodo`,`hostname`),
  ADD KEY `fk_equipo_marca` (`id_marca`),
  ADD KEY `fk_equipo_tipo` (`id_tipo`);

--
-- Indices de la tabla `equipo_contacto`
--
ALTER TABLE `equipo_contacto`
  ADD PRIMARY KEY (`id_equipo`,`id_contacto`),
  ADD KEY `fk_equipocont_contacto` (`id_contacto`);

--
-- Indices de la tabla `evento`
--
ALTER TABLE `evento`
  ADD PRIMARY KEY (`id_evento`),
  ADD KEY `fk_evento_interface` (`id_interface`),
  ADD KEY `fk_evento_equipo` (`id_equipo`),
  ADD KEY `fk_evento_nodo` (`id_nodo`),
  ADD KEY `idx_evento_fecha` (`fecha`),
  ADD KEY `idx_evento_tipo` (`tipo_evento`),
  ADD KEY `idx_evento_severidad` (`severidad`);

--
-- Indices de la tabla `interface`
--
ALTER TABLE `interface`
  ADD PRIMARY KEY (`id_interface`),
  ADD UNIQUE KEY `uk_if_equipo_nombre` (`id_equipo`,`nombre`);

--
-- Indices de la tabla `mapa_red`
--
ALTER TABLE `mapa_red`
  ADD PRIMARY KEY (`id_mapa`),
  ADD UNIQUE KEY `uk_mapa_empresa` (`id_empresa`,`nombre`);

--
-- Indices de la tabla `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`id_marca`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `nodo`
--
ALTER TABLE `nodo`
  ADD PRIMARY KEY (`id_nodo`),
  ADD UNIQUE KEY `uk_nodo_empresa_nombre` (`id_empresa`,`nombre`),
  ADD KEY `fk_nodo_ciudad` (`id_ciudad`),
  ADD KEY `fk_nodo_mapa` (`id_mapa`),
  ADD KEY `fk_nodo_usuario_resp` (`id_usuario_responsable`);

--
-- Indices de la tabla `nodo_contacto`
--
ALTER TABLE `nodo_contacto`
  ADD PRIMARY KEY (`id_nodo`,`id_contacto`),
  ADD KEY `fk_nodocont_contacto` (`id_contacto`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `tipo_equipo`
--
ALTER TABLE `tipo_equipo`
  ADD PRIMARY KEY (`id_tipo`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_usuario_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alerta`
--
ALTER TABLE `alerta`
  MODIFY `id_alerta` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `alerta_historial`
--
ALTER TABLE `alerta_historial`
  MODIFY `id_historial` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ciudad`
--
ALTER TABLE `ciudad`
  MODIFY `id_ciudad` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `contacto`
--
ALTER TABLE `contacto`
  MODIFY `id_contacto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id_empresa` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `equipo`
--
ALTER TABLE `equipo`
  MODIFY `id_equipo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `evento`
--
ALTER TABLE `evento`
  MODIFY `id_evento` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `interface`
--
ALTER TABLE `interface`
  MODIFY `id_interface` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mapa_red`
--
ALTER TABLE `mapa_red`
  MODIFY `id_mapa` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marca`
--
ALTER TABLE `marca`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `nodo`
--
ALTER TABLE `nodo`
  MODIFY `id_nodo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `tipo_equipo`
--
ALTER TABLE `tipo_equipo`
  MODIFY `id_tipo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alerta`
--
ALTER TABLE `alerta`
  ADD CONSTRAINT `fk_alerta_ack_by` FOREIGN KEY (`ack_by`) REFERENCES `usuario` (`id_usuario`),
  ADD CONSTRAINT `fk_alerta_evento_origen` FOREIGN KEY (`id_evento_origen`) REFERENCES `evento` (`id_evento`),
  ADD CONSTRAINT `fk_alerta_resolved_by` FOREIGN KEY (`resolved_by`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `alerta_historial`
--
ALTER TABLE `alerta_historial`
  ADD CONSTRAINT `fk_hist_alerta` FOREIGN KEY (`id_alerta`) REFERENCES `alerta` (`id_alerta`),
  ADD CONSTRAINT `fk_hist_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD CONSTRAINT `fk_ciudad_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`);

--
-- Filtros para la tabla `contacto`
--
ALTER TABLE `contacto`
  ADD CONSTRAINT `fk_contacto_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`);

--
-- Filtros para la tabla `empresa_usuario`
--
ALTER TABLE `empresa_usuario`
  ADD CONSTRAINT `fk_empusu_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  ADD CONSTRAINT `fk_empusu_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD CONSTRAINT `fk_equipo_marca` FOREIGN KEY (`id_marca`) REFERENCES `marca` (`id_marca`),
  ADD CONSTRAINT `fk_equipo_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`),
  ADD CONSTRAINT `fk_equipo_tipo` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_equipo` (`id_tipo`);

--
-- Filtros para la tabla `equipo_contacto`
--
ALTER TABLE `equipo_contacto`
  ADD CONSTRAINT `fk_equipocont_contacto` FOREIGN KEY (`id_contacto`) REFERENCES `contacto` (`id_contacto`),
  ADD CONSTRAINT `fk_equipocont_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`);

--
-- Filtros para la tabla `evento`
--
ALTER TABLE `evento`
  ADD CONSTRAINT `fk_evento_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`),
  ADD CONSTRAINT `fk_evento_interface` FOREIGN KEY (`id_interface`) REFERENCES `interface` (`id_interface`),
  ADD CONSTRAINT `fk_evento_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`);

--
-- Filtros para la tabla `interface`
--
ALTER TABLE `interface`
  ADD CONSTRAINT `fk_interface_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`);

--
-- Filtros para la tabla `mapa_red`
--
ALTER TABLE `mapa_red`
  ADD CONSTRAINT `fk_mapa_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`);

--
-- Filtros para la tabla `nodo`
--
ALTER TABLE `nodo`
  ADD CONSTRAINT `fk_nodo_ciudad` FOREIGN KEY (`id_ciudad`) REFERENCES `ciudad` (`id_ciudad`),
  ADD CONSTRAINT `fk_nodo_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  ADD CONSTRAINT `fk_nodo_mapa` FOREIGN KEY (`id_mapa`) REFERENCES `mapa_red` (`id_mapa`),
  ADD CONSTRAINT `fk_nodo_usuario_resp` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `nodo_contacto`
--
ALTER TABLE `nodo_contacto`
  ADD CONSTRAINT `fk_nodocont_contacto` FOREIGN KEY (`id_contacto`) REFERENCES `contacto` (`id_contacto`),
  ADD CONSTRAINT `fk_nodocont_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
