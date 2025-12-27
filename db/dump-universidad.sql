LOCK TABLES `asignaciones` WRITE;
/*!40000 ALTER TABLE `asignaciones` DISABLE KEYS */;
INSERT INTO `asignaciones` VALUES (1,1,1,'02-2024'),(2,1,2,'02-2024');
/*!40000 ALTER TABLE `asignaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asistencias`
--

DROP TABLE IF EXISTS `asistencias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asistencias` (
  `id_asistencia` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int DEFAULT NULL,
  `id_evento` int DEFAULT NULL,
  `estado` enum('presente','ausente','tarde') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_asistencia`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_evento` (`id_evento`),
  CONSTRAINT `asistencias_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`),
  CONSTRAINT `asistencias_ibfk_2` FOREIGN KEY (`id_evento`) REFERENCES `eventosasistencia` (`id_evento`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asistencias`
--

LOCK TABLES `aulas` WRITE;
/*!40000 ALTER TABLE `aulas` DISABLE KEYS */;
INSERT INTO `aulas` VALUES (1,'A 43-44',60),(2,'B 33-34',60),(3,'Cómputo 1',50),(4,'Cómputo especializado',35);
/*!40000 ALTER TABLE `aulas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carreras`
--

DROP TABLE IF EXISTS `carreras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carreras` (
  `id_carrera` int NOT NULL AUTO_INCREMENT,
  `nombre_carrera` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `id_facultad` int DEFAULT NULL,
  `duracion` int DEFAULT NULL,
  PRIMARY KEY (`id_carrera`),
  KEY `id_facultad` (`id_facultad`),
  CONSTRAINT `carreras_ibfk_1` FOREIGN KEY (`id_facultad`) REFERENCES `facultades` (`id_facultad`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carreras`
--

LOCK TABLES `carreras` WRITE;
/*!40000 ALTER TABLE `carreras` DISABLE KEYS */;
INSERT INTO `carreras` VALUES (1,'Ingeniería en Ciencias de la Computación',5,NULL),(2,'Ingeniería Industrial',5,NULL),(3,'Ingeniería en Inteligencia Artificial y Robótica',5,NULL);
LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES (1,'HII0','Herramientas de Informática para Ingeniería',4,5),(2,'PRG4','Programación IV',4,5);
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estudiantes`
--

DROP TABLE IF EXISTS `estudiantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estudiantes` (
  `id_estudiante` int NOT NULL AUTO_INCREMENT,
  `carnet` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nombre` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `apellido` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_carrera` int DEFAULT NULL,
  `fecha_ingreso` datetime DEFAULT CURRENT_TIMESTAMP,
  `imagen` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_estudiante`),
  UNIQUE KEY `email` (`email`),
  KEY `id_carrera` (`id_carrera`),
  CONSTRAINT `estudiantes_ibfk_1` FOREIGN KEY (`id_carrera`) REFERENCES `carreras` (`id_carrera`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estudiantes`
--

LOCK TABLES `estudiantes` WRITE;
/*!40000 ALTER TABLE `estudiantes` DISABLE KEYS */;
INSERT INTO `estudiantes` VALUES (1,'AM100919','CRISTIAN ALBERTO','ALVARENGA MELÉNDEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:44','AM100919.jpg'),(2,'AS101020','JOSE ROBERTO','ALVARENGA SOMOZA',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:49','AS101020.jpg'),(3,'BS100418','OSWALDO ELISEO','BENITEZ SOLIS',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:53','BS100418.jpg'),(4,'CM100121','RODRIGO ERNESTO','CAMPOS MEJIA',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:56','CM100121.jpg'),(5,'CR103519','JONATHAN ALEXANDER','CANALES ROMERO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:57','CR103519.jpg'),(6,'CS103014','CARLOS MANUEL','CÁRCAMO SEGOVIA',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:39:58','CS103014.jpg'),(7,'CD100220','DAVID GONZALO','CASTILLO DIMAS',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:00',NULL),(8,'CA102918','JERRY ALEXANDER','CRUZ ALFARO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:01','CA102918.jpg'),(9,'FF100421','EDWIN ERNESTO','FLAMENCO FLORES',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:03','FF100421.jpg'),(10,'GM101622','CESAR ARTURO','GAVIDIA MONTANO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:04','GM101622.jpg'),(11,'GN100418','MARIO ALFONSO','GONZALEZ NIETO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:05','GN100418.jpg'),(12,'GH100323','ERICK MAURICIO','GUARDADO HERNANDEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:07','GH100323.png'),(13,'HT100223','CARLOS ALBERTO','HERNANDEZ TREJO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:08','HT100223.png'),(14,'HG100123','JEREMY JAFET','HURTADO GALDAMEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:12','HG100123.jpg'),(15,'MG100922','EDWARD ALONSO','MACHUCA GALVEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:14','MG100922.jpg'),(16,'MM100522','DENNYS EMANUEL','MALDONADO MALDONADO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:16','MM100522.jpg'),(17,'MH100722','DARVIN ANTONIO','MARTINEZ HERNANDEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:17','MH100722.jpg'),(18,'MP100319','SAUL FERNANDO','MEJÍA PORTILLO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:19','MP100319.jpg'),(19,'MG100923','DIEGO GILBERTO','MELGAR GUARDADO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:20','MG100923.jpg'),(20,'MB100423','JONATHAN ISAAC','MINERO BONILLA',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:22','MB100423.jpg'),(21,'MC100316','RENE ALFREDO','MONTOYA CORNEJO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:23','MC100316.jpg'),(22,'NM200114','JOSE MIGUEL','NAVAS MEJIA',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:25','NM200114.jpg'),(23,'OM100423','RICARDO ANDRES','ORELLANA MACHADO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:26','OM100423.jpg'),(24,'RC101111','GABRIELA ANDREA','RECINOS CARCAMO',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:28','RC101111.jpg'),(25,'TM100322','JOSE GEOVANNI','TRUJILLO MENJIVAR',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:30','TM100322.jpg'),(26,'TM100518','ERICK ALEXANDER','TURCIOS MELENDEZ',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:31','TM100518.jpg'),(27,'VF100719','GERARDO DANIEL','VENTURA FUENTES',NULL,NULL,NULL,NULL,NULL,'2024-08-09 22:40:34','VF100719.jpg');
LOCK TABLES `eventosasistencia` WRITE;
/*!40000 ALTER TABLE `eventosasistencia` DISABLE KEYS */;
INSERT INTO `eventosasistencia` VALUES (1,2,'2024-08-12','18:30:00','20:10:00','1214'),(2,2,'2024-08-12','18:30:00','20:10:00','9380');
/*!40000 ALTER TABLE `eventosasistencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facultades`
--

DROP TABLE IF EXISTS `facultades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facultades` (
  `id_facultad` int NOT NULL AUTO_INCREMENT,
  `nombre_facultad` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `direccion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `siglas` varchar(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_facultad`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facultades`
--

/*!40000 ALTER TABLE `facultades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupos`
--

DROP TABLE IF EXISTS `grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupos` (
  `id_grupo` int NOT NULL AUTO_INCREMENT,
  `id_curso` int DEFAULT NULL,
  `id_profesor` int DEFAULT NULL,
  `codigo` varchar(6) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `semestre` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_grupo`),
  KEY `id_curso` (`id_curso`),
  KEY `id_profesor` (`id_profesor`),
  CONSTRAINT `grupos_ibfk_1` FOREIGN KEY (`id_curso`) REFERENCES `cursos` (`id_curso`),
  CONSTRAINT `grupos_ibfk_2` FOREIGN KEY (`id_profesor`) REFERENCES `profesores` (`id_profesor`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupos`
--

LOCK TABLES `grupos` WRITE;
/*!40000 ALTER TABLE `grupos` DISABLE KEYS */;
INSERT INTO `grupos` VALUES (1,1,1,'S01','02-2024'),(2,2,1,'01','02-2024');
LOCK TABLES `horarios` WRITE;
/*!40000 ALTER TABLE `horarios` DISABLE KEYS */;
INSERT INTO `horarios` VALUES (1,1,'2','16:50:00','18:30:00',1),(2,1,'4','16:50:00','18:30:00',3),(3,2,'1','18:30:00','20:10:00',2),(4,2,'3','18:30:00','20:10:00',4);
/*!40000 ALTER TABLE `horarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripciones`
--

DROP TABLE IF EXISTS `inscripciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripciones` (
  `id_inscripcion` int NOT NULL AUTO_INCREMENT,
  `id_estudiante` int DEFAULT NULL,
  `id_grupo` int DEFAULT NULL,
  `fecha_inscripcion` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_inscripcion`),
  KEY `id_estudiante` (`id_estudiante`),
  KEY `id_grupo` (`id_grupo`),
  CONSTRAINT `inscripciones_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiantes` (`id_estudiante`),
  CONSTRAINT `inscripciones_ibfk_2` FOREIGN KEY (`id_grupo`) REFERENCES `grupos` (`id_grupo`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripciones`
--

LOCK TABLES `inscripciones` WRITE;
/*!40000 ALTER TABLE `inscripciones` DISABLE KEYS */;
INSERT INTO `inscripciones` VALUES (1,1,2,'2024-08-09 22:51:34'),(2,2,2,'2024-08-09 22:51:34'),(3,3,2,'2024-08-09 22:51:34'),(4,4,2,'2024-08-09 22:51:34'),(5,5,2,'2024-08-09 22:51:34'),(6,6,2,'2024-08-09 22:51:34'),(7,7,2,'2024-08-09 22:51:34'),(8,8,2,'2024-08-09 22:51:34'),(9,9,2,'2024-08-09 22:51:34'),(10,10,2,'2024-08-09 22:51:34'),(11,11,2,'2024-08-09 22:51:34'),(12,12,2,'2024-08-09 22:51:34'),(13,13,2,'2024-08-09 22:51:34'),(14,14,2,'2024-08-09 22:51:34'),(15,15,2,'2024-08-09 22:51:34'),(16,16,2,'2024-08-09 22:51:34'),(17,17,2,'2024-08-09 22:51:34'),(18,18,2,'2024-08-09 22:51:34'),(19,19,2,'2024-08-09 22:51:34'),(20,20,2,'2024-08-09 22:51:34'),(21,21,2,'2024-08-09 22:51:34'),(22,22,2,'2024-08-09 22:51:34'),(23,23,2,'2024-08-09 22:51:34'),(24,24,2,'2024-08-09 22:51:34'),(25,25,2,'2024-08-09 22:51:34'),(26,26,2,'2024-08-09 22:51:34'),(27,27,2,'2024-08-09 22:51:34');
LOCK TABLES `logs` WRITE;
/*!40000 ALTER TABLE `logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notas`
--

DROP TABLE IF EXISTS `notas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notas` (
  `id_nota` int NOT NULL AUTO_INCREMENT,
  `id_inscripcion` int DEFAULT NULL,
  `nota` decimal(5,2) DEFAULT NULL,
  `fecha_registro` date DEFAULT NULL,
  PRIMARY KEY (`id_nota`),
  KEY `id_inscripcion` (`id_inscripcion`),
  CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`id_inscripcion`) REFERENCES `inscripciones` (`id_inscripcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notas`
--

/*!40000 ALTER TABLE `notas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permisos`
--

DROP TABLE IF EXISTS `permisos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permisos` (
  `id_permiso` int NOT NULL AUTO_INCREMENT,
  `nombre_permiso` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_permiso`),
  UNIQUE KEY `nombre_permiso` (`nombre_permiso`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permisos`
--

LOCK TABLES `permisos` WRITE;
/*!40000 ALTER TABLE `permisos` DISABLE KEYS */;
LOCK TABLES `profesores` WRITE;
/*!40000 ALTER TABLE `profesores` DISABLE KEYS */;
INSERT INTO `profesores` VALUES (1,'030358','Rodrigo','Ortiz','d.rortiz@ufg.edu.sv',NULL,5,'2015-07-01');
/*!40000 ALTER TABLE `profesores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre_rol` (`nombre_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','Administrador de la aplicación');
LOCK TABLES `rolespermisos` WRITE;
/*!40000 ALTER TABLE `rolespermisos` DISABLE KEYS */;
/*!40000 ALTER TABLE `rolespermisos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `contrasena` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `id_rol` int DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('activo','inactivo') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'activo',
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  UNIQUE KEY `email` (`email`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'universidad'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-09-03 22:41:39
