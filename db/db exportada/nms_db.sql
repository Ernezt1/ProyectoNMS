-- MySQL dump 10.13  Distrib 8.4.8, for Win64 (x86_64)
--
-- Host: localhost    Database: nms_db
-- ------------------------------------------------------
-- Server version	8.4.8

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alerta`
--

DROP TABLE IF EXISTS `alerta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alerta` (
  `id_alerta` bigint NOT NULL AUTO_INCREMENT,
  `id_evento_origen` bigint NOT NULL,
  `tipo_alerta` varchar(80) NOT NULL,
  `severidad` enum('CRITICAL','MAJOR','MINOR','WARNING','INFO') NOT NULL DEFAULT 'INFO',
  `estado` enum('OPEN','ACK','RESOLVED','CLOSED') NOT NULL DEFAULT 'OPEN',
  `descripcion` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ack_at` datetime DEFAULT NULL,
  `ack_by` int DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `resolved_by` int DEFAULT NULL,
  PRIMARY KEY (`id_alerta`),
  KEY `fk_alerta_evento_origen` (`id_evento_origen`),
  KEY `fk_alerta_ack_by` (`ack_by`),
  KEY `fk_alerta_resolved_by` (`resolved_by`),
  KEY `idx_alerta_estado` (`estado`),
  KEY `idx_alerta_created` (`created_at`),
  KEY `idx_alerta_severidad` (`severidad`),
  CONSTRAINT `fk_alerta_ack_by` FOREIGN KEY (`ack_by`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_alerta_evento_origen` FOREIGN KEY (`id_evento_origen`) REFERENCES `evento` (`id_evento`),
  CONSTRAINT `fk_alerta_resolved_by` FOREIGN KEY (`resolved_by`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alerta`
--

LOCK TABLES `alerta` WRITE;
/*!40000 ALTER TABLE `alerta` DISABLE KEYS */;
/*!40000 ALTER TABLE `alerta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alerta_historial`
--

DROP TABLE IF EXISTS `alerta_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alerta_historial` (
  `id_historial` bigint NOT NULL AUTO_INCREMENT,
  `id_alerta` bigint NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `accion` enum('CREATED','ACK','COMMENT','RESOLVED','CLOSED','REOPENED') NOT NULL,
  `comentario` text,
  `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_historial`),
  KEY `fk_hist_usuario` (`id_usuario`),
  KEY `idx_hist_alerta_fecha` (`id_alerta`,`fecha`),
  CONSTRAINT `fk_hist_alerta` FOREIGN KEY (`id_alerta`) REFERENCES `alerta` (`id_alerta`),
  CONSTRAINT `fk_hist_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alerta_historial`
--

LOCK TABLES `alerta_historial` WRITE;
/*!40000 ALTER TABLE `alerta_historial` DISABLE KEYS */;
/*!40000 ALTER TABLE `alerta_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ciudad`
--

DROP TABLE IF EXISTS `ciudad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ciudad` (
  `id_ciudad` int NOT NULL AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  PRIMARY KEY (`id_ciudad`),
  UNIQUE KEY `uk_ciudad_empresa` (`id_empresa`,`nombre`),
  CONSTRAINT `fk_ciudad_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ciudad`
--

LOCK TABLES `ciudad` WRITE;
/*!40000 ALTER TABLE `ciudad` DISABLE KEYS */;
INSERT INTO `ciudad` VALUES (2,1,'El Progreso'),(1,1,'San Pedro Sula');
/*!40000 ALTER TABLE `ciudad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacto`
--

DROP TABLE IF EXISTS `contacto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacto` (
  `id_contacto` int NOT NULL AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `cargo` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `notas` text,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_contacto`),
  KEY `fk_contacto_empresa` (`id_empresa`),
  CONSTRAINT `fk_contacto_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacto`
--

LOCK TABLES `contacto` WRITE;
/*!40000 ALTER TABLE `contacto` DISABLE KEYS */;
/*!40000 ALTER TABLE `contacto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa`
--

DROP TABLE IF EXISTS `empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa` (
  `id_empresa` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `ruc_nit` varchar(30) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `estado` enum('ACTIVA','SUSPENDIDA') NOT NULL DEFAULT 'ACTIVA',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_empresa`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa`
--

LOCK TABLES `empresa` WRITE;
/*!40000 ALTER TABLE `empresa` DISABLE KEYS */;
INSERT INTO `empresa` VALUES (1,'Empresa Demo',NULL,NULL,NULL,NULL,'ACTIVA','2026-03-02 16:32:01');
/*!40000 ALTER TABLE `empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa_usuario`
--

DROP TABLE IF EXISTS `empresa_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa_usuario` (
  `id_empresa` int NOT NULL,
  `id_usuario` int NOT NULL,
  `estado` enum('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `es_admin` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_empresa`,`id_usuario`),
  KEY `fk_empusu_usuario` (`id_usuario`),
  CONSTRAINT `fk_empusu_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `fk_empusu_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa_usuario`
--

LOCK TABLES `empresa_usuario` WRITE;
/*!40000 ALTER TABLE `empresa_usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `empresa_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `id_equipo` int NOT NULL AUTO_INCREMENT,
  `id_nodo` int NOT NULL,
  `hostname` varchar(120) NOT NULL,
  `ip_gestion` varchar(45) NOT NULL,
  `modelo` varchar(120) DEFAULT NULL,
  `serial` varchar(120) DEFAULT NULL,
  `id_marca` int NOT NULL,
  `id_tipo` int NOT NULL,
  `estado_operativo` enum('UP','DOWN','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_equipo`),
  UNIQUE KEY `uk_equipo_ip` (`ip_gestion`),
  UNIQUE KEY `uk_equipo_nodo_host` (`id_nodo`,`hostname`),
  KEY `fk_equipo_marca` (`id_marca`),
  KEY `fk_equipo_tipo` (`id_tipo`),
  CONSTRAINT `fk_equipo_marca` FOREIGN KEY (`id_marca`) REFERENCES `marca` (`id_marca`),
  CONSTRAINT `fk_equipo_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`),
  CONSTRAINT `fk_equipo_tipo` FOREIGN KEY (`id_tipo`) REFERENCES `tipo_equipo` (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,1,'rou','aa',NULL,NULL,1,5,'UP','2026-03-02 19:08:41');
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo_contacto`
--

DROP TABLE IF EXISTS `equipo_contacto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo_contacto` (
  `id_equipo` int NOT NULL,
  `id_contacto` int NOT NULL,
  PRIMARY KEY (`id_equipo`,`id_contacto`),
  KEY `fk_equipocont_contacto` (`id_contacto`),
  CONSTRAINT `fk_equipocont_contacto` FOREIGN KEY (`id_contacto`) REFERENCES `contacto` (`id_contacto`),
  CONSTRAINT `fk_equipocont_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo_contacto`
--

LOCK TABLES `equipo_contacto` WRITE;
/*!40000 ALTER TABLE `equipo_contacto` DISABLE KEYS */;
/*!40000 ALTER TABLE `equipo_contacto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id_evento` bigint NOT NULL AUTO_INCREMENT,
  `id_interface` int DEFAULT NULL,
  `id_equipo` int DEFAULT NULL,
  `id_nodo` int DEFAULT NULL,
  `tipo_evento` varchar(80) NOT NULL,
  `severidad` enum('CRITICAL','MAJOR','MINOR','WARNING','INFO') NOT NULL DEFAULT 'INFO',
  `descripcion` text,
  `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `origen` enum('SNMP','SYSLOG','PING','AGENT','MANUAL') NOT NULL DEFAULT 'PING',
  PRIMARY KEY (`id_evento`),
  KEY `fk_evento_interface` (`id_interface`),
  KEY `fk_evento_equipo` (`id_equipo`),
  KEY `fk_evento_nodo` (`id_nodo`),
  KEY `idx_evento_fecha` (`fecha`),
  KEY `idx_evento_tipo` (`tipo_evento`),
  KEY `idx_evento_severidad` (`severidad`),
  CONSTRAINT `fk_evento_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`),
  CONSTRAINT `fk_evento_interface` FOREIGN KEY (`id_interface`) REFERENCES `network_interface` (`id_interface`),
  CONSTRAINT `fk_evento_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapa_red`
--

DROP TABLE IF EXISTS `mapa_red`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapa_red` (
  `id_mapa` int NOT NULL AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` text,
  `imagen_url` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_mapa`),
  UNIQUE KEY `uk_mapa_empresa` (`id_empresa`,`nombre`),
  CONSTRAINT `fk_mapa_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapa_red`
--

LOCK TABLES `mapa_red` WRITE;
/*!40000 ALTER TABLE `mapa_red` DISABLE KEYS */;
INSERT INTO `mapa_red` VALUES (1,1,'Mapa Principal',NULL,NULL,'2026-03-02 16:32:39'),(2,1,'Mapa Core','ave1',NULL,'2026-03-02 18:48:56'),(3,1,'Mapa Norte','ave3',NULL,'2026-03-02 18:49:11');
/*!40000 ALTER TABLE `mapa_red` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marca`
--

DROP TABLE IF EXISTS `marca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marca` (
  `id_marca` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  PRIMARY KEY (`id_marca`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marca`
--

LOCK TABLES `marca` WRITE;
/*!40000 ALTER TABLE `marca` DISABLE KEYS */;
INSERT INTO `marca` VALUES (1,'Cisco'),(5,'HP'),(4,'Huawei'),(2,'Juniper'),(3,'MikroTik');
/*!40000 ALTER TABLE `marca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `network_interface`
--

DROP TABLE IF EXISTS `network_interface`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `network_interface` (
  `id_interface` int NOT NULL AUTO_INCREMENT,
  `id_equipo` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `velocidad` varchar(40) DEFAULT NULL,
  `estado` enum('UP','DOWN','ADMIN_DOWN','UNKNOWN') NOT NULL DEFAULT 'UNKNOWN',
  `last_change` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_interface`),
  UNIQUE KEY `uk_if_equipo_nombre` (`id_equipo`,`nombre`),
  CONSTRAINT `fk_interface_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `network_interface`
--

LOCK TABLES `network_interface` WRITE;
/*!40000 ALTER TABLE `network_interface` DISABLE KEYS */;
/*!40000 ALTER TABLE `network_interface` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nodo`
--

DROP TABLE IF EXISTS `nodo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nodo` (
  `id_nodo` int NOT NULL AUTO_INCREMENT,
  `id_empresa` int NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `ip_gestion` varchar(45) DEFAULT NULL,
  `id_ciudad` int NOT NULL,
  `id_mapa` int NOT NULL,
  `id_usuario_responsable` int DEFAULT NULL,
  `ubicacion` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_nodo`),
  UNIQUE KEY `uk_nodo_empresa_nombre` (`id_empresa`,`nombre`),
  KEY `fk_nodo_ciudad` (`id_ciudad`),
  KEY `fk_nodo_mapa` (`id_mapa`),
  KEY `fk_nodo_usuario_resp` (`id_usuario_responsable`),
  CONSTRAINT `fk_nodo_ciudad` FOREIGN KEY (`id_ciudad`) REFERENCES `ciudad` (`id_ciudad`),
  CONSTRAINT `fk_nodo_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `empresa` (`id_empresa`),
  CONSTRAINT `fk_nodo_mapa` FOREIGN KEY (`id_mapa`) REFERENCES `mapa_red` (`id_mapa`),
  CONSTRAINT `fk_nodo_usuario_resp` FOREIGN KEY (`id_usuario_responsable`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nodo`
--

LOCK TABLES `nodo` WRITE;
/*!40000 ALTER TABLE `nodo` DISABLE KEYS */;
INSERT INTO `nodo` VALUES (1,1,'Nodo Central',NULL,1,1,NULL,NULL,'2026-03-02 16:33:17'),(2,1,'Nodo Sur','Cortes',1,1,NULL,'Mapa Principal','2026-03-02 18:00:45'),(3,1,'Nodo Este','El Progreso',1,1,NULL,'Mapra Principal','2026-03-02 18:01:31'),(4,1,'Noso2','La Paz',1,1,NULL,'aaaa','2026-03-02 18:03:14'),(8,1,'aaaa','aaa',2,2,NULL,'aaaa','2026-03-02 18:55:11');
/*!40000 ALTER TABLE `nodo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nodo_contacto`
--

DROP TABLE IF EXISTS `nodo_contacto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nodo_contacto` (
  `id_nodo` int NOT NULL,
  `id_contacto` int NOT NULL,
  PRIMARY KEY (`id_nodo`,`id_contacto`),
  KEY `fk_nodocont_contacto` (`id_contacto`),
  CONSTRAINT `fk_nodocont_contacto` FOREIGN KEY (`id_contacto`) REFERENCES `contacto` (`id_contacto`),
  CONSTRAINT `fk_nodocont_nodo` FOREIGN KEY (`id_nodo`) REFERENCES `nodo` (`id_nodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nodo_contacto`
--

LOCK TABLES `nodo_contacto` WRITE;
/*!40000 ALTER TABLE `nodo_contacto` DISABLE KEYS */;
/*!40000 ALTER TABLE `nodo_contacto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'ADMIN'),(3,'LECTOR'),(2,'OPERADOR');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_equipo`
--

DROP TABLE IF EXISTS `tipo_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_equipo` (
  `id_tipo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  PRIMARY KEY (`id_tipo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_equipo`
--

LOCK TABLES `tipo_equipo` WRITE;
/*!40000 ALTER TABLE `tipo_equipo` DISABLE KEYS */;
INSERT INTO `tipo_equipo` VALUES (5,'AccessPoint'),(3,'Firewall'),(1,'Router'),(4,'Servidor'),(2,'Switch');
/*!40000 ALTER TABLE `tipo_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `nombre_completo` varchar(120) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  `id_rol` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_usuario_rol` (`id_rol`),
  CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-02 19:21:22
