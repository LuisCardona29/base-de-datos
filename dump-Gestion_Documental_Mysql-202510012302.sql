-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: Gestion_Documental_Mysq
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `approval_flows`
--

DROP TABLE IF EXISTS `approval_flows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_flows` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_flows`
--

LOCK TABLES `approval_flows` WRITE;
/*!40000 ALTER TABLE `approval_flows` DISABLE KEYS */;
INSERT INTO `approval_flows` VALUES (1,'Flujo Estándar de Compras #1','Proceso de aprobación para Legal. Versión 1.',1),(2,'Flujo Rápido de Contratos #1','Proceso de aprobación para Compras. Versión 2.',2),(3,'Flujo de Facturación #1','Proceso de aprobación para Recursos Humanos. Versión 3.',3),(4,'Flujo de Aprobación de Gastos #1','Proceso de aprobación para Legal. Versión 4.',4),(5,'Flujo de Política Interna #1','Proceso de aprobación para Compras. Versión 5.',5),(6,'Flujo de Revisión Legal #1','Proceso de aprobación para Logística. Versión 1.',1),(7,'Flujo de Alta Prioridad #1','Proceso de aprobación para Legal. Versión 2.',2),(8,'Flujo de Contratación #1','Proceso de aprobación para Calidad. Versión 3.',3),(9,'Flujo de Proveedores #1','Proceso de aprobación para Recursos Humanos. Versión 4.',4),(10,'Flujo de Auditoría #1','Proceso de aprobación para Operaciones. Versión 5.',5),(11,'Flujo Estándar de Compras #2','Proceso de aprobación para Comercial. Versión 1.',1),(12,'Flujo Rápido de Contratos #2','Proceso de aprobación para Recursos Humanos. Versión 2.',2),(13,'Flujo de Facturación #2','Proceso de aprobación para Calidad. Versión 3.',3),(14,'Flujo de Aprobación de Gastos #2','Proceso de aprobación para Finanzas. Versión 4.',4),(15,'Flujo de Política Interna #2','Proceso de aprobación para Soporte. Versión 5.',5),(16,'Flujo de Revisión Legal #2','Proceso de aprobación para Soporte. Versión 1.',1),(17,'Flujo de Alta Prioridad #2','Proceso de aprobación para Comercial. Versión 2.',2),(18,'Flujo de Contratación #2','Proceso de aprobación para Recursos Humanos. Versión 3.',3),(19,'Flujo de Proveedores #2','Proceso de aprobación para Comercial. Versión 4.',4),(20,'Flujo de Auditoría #2','Proceso de aprobación para Tecnología. Versión 5.',5),(21,'Flujo Estándar de Compras #3','Proceso de aprobación para Recursos Humanos. Versión 1.',1),(22,'Flujo Rápido de Contratos #3','Proceso de aprobación para Legal. Versión 2.',2),(23,'Flujo de Facturación #3','Proceso de aprobación para Legal. Versión 3.',3),(24,'Flujo de Aprobación de Gastos #3','Proceso de aprobación para Tecnología. Versión 4.',4),(25,'Flujo de Política Interna #3','Proceso de aprobación para Logística. Versión 5.',5),(26,'Flujo de Revisión Legal #3','Proceso de aprobación para Tecnología. Versión 1.',1),(27,'Flujo de Alta Prioridad #3','Proceso de aprobación para Tecnología. Versión 2.',2),(28,'Flujo de Contratación #3','Proceso de aprobación para Comercial. Versión 3.',3),(29,'Flujo de Proveedores #3','Proceso de aprobación para Compras. Versión 4.',4),(30,'Flujo de Auditoría #3','Proceso de aprobación para Legal. Versión 5.',5),(31,'Flujo Estándar de Compras #4','Proceso de aprobación para Compras. Versión 1.',1),(32,'Flujo Rápido de Contratos #4','Proceso de aprobación para Tecnología. Versión 2.',2),(33,'Flujo de Facturación #4','Proceso de aprobación para Logística. Versión 3.',3),(34,'Flujo de Aprobación de Gastos #4','Proceso de aprobación para Legal. Versión 4.',4),(35,'Flujo de Política Interna #4','Proceso de aprobación para Recursos Humanos. Versión 5.',5),(36,'Flujo de Revisión Legal #4','Proceso de aprobación para Recursos Humanos. Versión 1.',1),(37,'Flujo de Alta Prioridad #4','Proceso de aprobación para Recursos Humanos. Versión 2.',2),(38,'Flujo de Contratación #4','Proceso de aprobación para Calidad. Versión 3.',3),(39,'Flujo de Proveedores #4','Proceso de aprobación para Comercial. Versión 4.',4),(40,'Flujo de Auditoría #4','Proceso de aprobación para Finanzas. Versión 5.',5),(41,'Flujo Estándar de Compras #5','Proceso de aprobación para Tecnología. Versión 1.',1),(42,'Flujo Rápido de Contratos #5','Proceso de aprobación para Finanzas. Versión 2.',2),(43,'Flujo de Facturación #5','Proceso de aprobación para Operaciones. Versión 3.',3),(44,'Flujo de Aprobación de Gastos #5','Proceso de aprobación para Comercial. Versión 4.',4),(45,'Flujo de Política Interna #5','Proceso de aprobación para Recursos Humanos. Versión 5.',5),(46,'Flujo de Revisión Legal #5','Proceso de aprobación para Legal. Versión 1.',1),(47,'Flujo de Alta Prioridad #5','Proceso de aprobación para Comercial. Versión 2.',2),(48,'Flujo de Contratación #5','Proceso de aprobación para Calidad. Versión 3.',3),(49,'Flujo de Proveedores #5','Proceso de aprobación para Legal. Versión 4.',4),(50,'Flujo de Auditoría #5','Proceso de aprobación para Compras. Versión 5.',5),(51,'Flujo Estándar de Compras #6','Proceso de aprobación para Calidad. Versión 1.',1),(52,'Flujo Rápido de Contratos #6','Proceso de aprobación para Compras. Versión 2.',2),(53,'Flujo de Facturación #6','Proceso de aprobación para Legal. Versión 3.',3),(54,'Flujo de Aprobación de Gastos #6','Proceso de aprobación para Recursos Humanos. Versión 4.',4),(55,'Flujo de Política Interna #6','Proceso de aprobación para Finanzas. Versión 5.',5),(56,'Flujo de Revisión Legal #6','Proceso de aprobación para Tecnología. Versión 1.',1),(57,'Flujo de Alta Prioridad #6','Proceso de aprobación para Comercial. Versión 2.',2),(58,'Flujo de Contratación #6','Proceso de aprobación para Comercial. Versión 3.',3),(59,'Flujo de Proveedores #6','Proceso de aprobación para Recursos Humanos. Versión 4.',4),(60,'Flujo de Auditoría #6','Proceso de aprobación para Tecnología. Versión 5.',5),(61,'Flujo Estándar de Compras #7','Proceso de aprobación para Compras. Versión 1.',1),(62,'Flujo Rápido de Contratos #7','Proceso de aprobación para Finanzas. Versión 2.',2),(63,'Flujo de Facturación #7','Proceso de aprobación para Tecnología. Versión 3.',3),(64,'Flujo de Aprobación de Gastos #7','Proceso de aprobación para Compras. Versión 4.',4),(65,'Flujo de Política Interna #7','Proceso de aprobación para Tecnología. Versión 5.',5),(66,'Flujo de Revisión Legal #7','Proceso de aprobación para Operaciones. Versión 1.',1),(67,'Flujo de Alta Prioridad #7','Proceso de aprobación para Comercial. Versión 2.',2),(68,'Flujo de Contratación #7','Proceso de aprobación para Operaciones. Versión 3.',3),(69,'Flujo de Proveedores #7','Proceso de aprobación para Tecnología. Versión 4.',4),(70,'Flujo de Auditoría #7','Proceso de aprobación para Calidad. Versión 5.',5),(71,'Flujo Estándar de Compras #8','Proceso de aprobación para Comercial. Versión 1.',1),(72,'Flujo Rápido de Contratos #8','Proceso de aprobación para Finanzas. Versión 2.',2),(73,'Flujo de Facturación #8','Proceso de aprobación para Recursos Humanos. Versión 3.',3),(74,'Flujo de Aprobación de Gastos #8','Proceso de aprobación para Operaciones. Versión 4.',4),(75,'Flujo de Política Interna #8','Proceso de aprobación para Recursos Humanos. Versión 5.',5),(76,'Flujo de Revisión Legal #8','Proceso de aprobación para Compras. Versión 1.',1),(77,'Flujo de Alta Prioridad #8','Proceso de aprobación para Soporte. Versión 2.',2),(78,'Flujo de Contratación #8','Proceso de aprobación para Calidad. Versión 3.',3),(79,'Flujo de Proveedores #8','Proceso de aprobación para Compras. Versión 4.',4),(80,'Flujo de Auditoría #8','Proceso de aprobación para Logística. Versión 5.',5),(81,'Flujo Estándar de Compras #9','Proceso de aprobación para Compras. Versión 1.',1),(82,'Flujo Rápido de Contratos #9','Proceso de aprobación para Compras. Versión 2.',2),(83,'Flujo de Facturación #9','Proceso de aprobación para Soporte. Versión 3.',3),(84,'Flujo de Aprobación de Gastos #9','Proceso de aprobación para Comercial. Versión 4.',4),(85,'Flujo de Política Interna #9','Proceso de aprobación para Calidad. Versión 5.',5),(86,'Flujo de Revisión Legal #9','Proceso de aprobación para Calidad. Versión 1.',1),(87,'Flujo de Alta Prioridad #9','Proceso de aprobación para Finanzas. Versión 2.',2),(88,'Flujo de Contratación #9','Proceso de aprobación para Compras. Versión 3.',3),(89,'Flujo de Proveedores #9','Proceso de aprobación para Calidad. Versión 4.',4),(90,'Flujo de Auditoría #9','Proceso de aprobación para Legal. Versión 5.',5),(91,'Flujo Estándar de Compras #10','Proceso de aprobación para Finanzas. Versión 1.',1),(92,'Flujo Rápido de Contratos #10','Proceso de aprobación para Legal. Versión 2.',2),(93,'Flujo de Facturación #10','Proceso de aprobación para Soporte. Versión 3.',3),(94,'Flujo de Aprobación de Gastos #10','Proceso de aprobación para Legal. Versión 4.',4),(95,'Flujo de Política Interna #10','Proceso de aprobación para Recursos Humanos. Versión 5.',5),(96,'Flujo de Revisión Legal #10','Proceso de aprobación para Tecnología. Versión 1.',1),(97,'Flujo de Alta Prioridad #10','Proceso de aprobación para Legal. Versión 2.',2),(98,'Flujo de Contratación #10','Proceso de aprobación para Soporte. Versión 3.',3),(99,'Flujo de Proveedores #10','Proceso de aprobación para Recursos Humanos. Versión 4.',4),(100,'Flujo de Auditoría #10','Proceso de aprobación para Soporte. Versión 5.',5);
/*!40000 ALTER TABLE `approval_flows` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_approval_flows_audit` AFTER INSERT ON `approval_flows` FOR EACH ROW BEGIN
  SET @from_approval_flows_trigger = 1;
  INSERT INTO `approval_flows_audit` (`approval_flows_pk`, `action_approval_flows`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'name', NEW.`name`,
      'description', NEW.`description`,
      'version', NEW.`version`
    )
  );
  SET @from_approval_flows_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_approval_flows_audit` AFTER UPDATE ON `approval_flows` FOR EACH ROW BEGIN
  SET @from_approval_flows_trigger = 1;
  INSERT INTO `approval_flows_audit` (`approval_flows_pk`, `action_approval_flows`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'name', OLD.`name`,
      'description', OLD.`description`,
      'version', OLD.`version`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'name', NEW.`name`,
      'description', NEW.`description`,
      'version', NEW.`version`
    )
  );
  SET @from_approval_flows_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_approval_flows_audit` AFTER DELETE ON `approval_flows` FOR EACH ROW BEGIN
  SET @from_approval_flows_trigger = 1;
  INSERT INTO `approval_flows_audit` (`approval_flows_pk`, `action_approval_flows`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'name', OLD.`name`,
      'description', OLD.`description`,
      'version', OLD.`version`
    ),
    NULL
  );
  SET @from_approval_flows_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `approval_flows_audit`
--

DROP TABLE IF EXISTS `approval_flows_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_flows_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `approval_flows_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_approval_flows` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_flows_audit`
--

LOCK TABLES `approval_flows_audit` WRITE;
/*!40000 ALTER TABLE `approval_flows_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `approval_flows_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_approval_flows_audit_guard_insert` BEFORE INSERT ON `approval_flows_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_approval_flows_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en approval_flows_audit solo permitido desde triggers de approval_flows.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_approval_flows_audit_block_update` BEFORE UPDATE ON `approval_flows_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'approval_flows_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_approval_flows_audit_block_delete` BEFORE DELETE ON `approval_flows_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'approval_flows_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `approval_steps`
--

DROP TABLE IF EXISTS `approval_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_steps` (
  `id` int NOT NULL AUTO_INCREMENT,
  `document_id` int NOT NULL,
  `step_order` int NOT NULL,
  `approver` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `decided_at` datetime DEFAULT NULL,
  `comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `document_id` (`document_id`),
  CONSTRAINT `approval_steps_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_steps`
--

LOCK TABLES `approval_steps` WRITE;
/*!40000 ALTER TABLE `approval_steps` DISABLE KEYS */;
INSERT INTO `approval_steps` VALUES (1,1,1,'daniela.cortez@corp.local','approved','2025-08-27 10:00:00','Aprobado según políticas vigentes.'),(2,2,1,'luis.ramirez@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(3,3,1,'gabriela.flores@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(4,4,1,'luis.rojas@empresa.com','pending',NULL,'Pendiente por revisión del área responsable.'),(5,5,1,'ricardo.cortez@empresa.com','rejected','2025-08-30 10:00:00','Observaciones: información incompleta.'),(6,6,1,'ricardo.flores@empresa.com','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(7,7,1,'isabela.rodriguez@acme.com','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(8,8,1,'valentina.gonzalez@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(9,9,1,'valentina.cruz@negocio.co','approved','2025-08-30 10:00:00','Aprobado según políticas vigentes.'),(10,10,1,'laura.martinez@corp.local','rejected','2025-08-27 10:00:00','Observaciones: información incompleta.'),(11,11,1,'diana.ramirez@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(12,12,1,'carlos.ramirez@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(13,13,1,'andrés.jimenez@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(14,14,1,'juan.valencia@ejemplo.org','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(15,15,1,'carolina.perez@empresa.com','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(16,16,1,'miguel.flores@negocio.co','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(17,17,1,'andrés.jimenez@acme.com','approved','2025-08-28 10:00:00','Aprobado según políticas vigentes.'),(18,18,1,'lucía.herrera@empresa.com','approved','2025-08-28 10:00:00','Aprobado según políticas vigentes.'),(19,19,1,'miguel.castro@corp.local','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(20,20,1,'sofía.garcia@negocio.co','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(21,21,1,'juan.cruz@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(22,22,1,'maría.suarez@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(23,23,1,'daniela.figueroa@acme.com','approved','2025-08-27 10:00:00','Aprobado según políticas vigentes.'),(24,24,1,'isabela.castro@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(25,25,1,'jorge.mendoza@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(26,26,1,'manuel.ibarra@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(27,27,1,'hernán.gonzalez@negocio.co','approved','2025-08-26 10:00:00','Aprobado según políticas vigentes.'),(28,28,1,'alejandro.rodriguez@acme.com','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(29,29,1,'miguel.castro@negocio.co','approved','2025-08-31 10:00:00','Aprobado según políticas vigentes.'),(30,30,1,'gabriela.flores@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(31,31,1,'valentina.perez@compania.co','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(32,32,1,'carolina.valencia@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(33,33,1,'pedro.suarez@acme.com','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(34,34,1,'gabriela.figueroa@ejemplo.org','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(35,35,1,'lucía.vargas@empresa.com','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(36,36,1,'carlos.chavez@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(37,37,1,'juliana.ortega@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(38,38,1,'camila.martinez@ejemplo.org','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(39,39,1,'carolina.lopez@ejemplo.org','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(40,40,1,'juliana.ortega@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(41,41,1,'felipe.figueroa@negocio.co','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(42,42,1,'diana.ramirez@ejemplo.org','approved','2025-08-27 10:00:00','Aprobado según políticas vigentes.'),(43,43,1,'sebastián.reyes@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(44,44,1,'paula.salazar@empresa.com','pending',NULL,'Pendiente por revisión del área responsable.'),(45,45,1,'hernán.jimenez@negocio.co','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(46,46,1,'valentina.lopez@compania.co','approved','2025-08-31 10:00:00','Aprobado según políticas vigentes.'),(47,47,1,'sofía.herrera@empresa.com','approved','2025-08-30 10:00:00','Aprobado según políticas vigentes.'),(48,48,1,'sebastián.reyes@compania.co','rejected','2025-08-28 10:00:00','Observaciones: información incompleta.'),(49,49,1,'camila.ortega@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(50,50,1,'carolina.rojas@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(51,51,1,'juliana.gonzalez@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(52,52,1,'ana.figueroa@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(53,53,1,'valentina.torres@empresa.com','pending',NULL,'Pendiente por revisión del área responsable.'),(54,54,1,'camila.sanchez@ejemplo.org','rejected','2025-08-30 10:00:00','Observaciones: información incompleta.'),(55,55,1,'lucía.castro@empresa.com','pending',NULL,'Pendiente por revisión del área responsable.'),(56,56,1,'camila.reyes@negocio.co','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(57,57,1,'felipe.torres@compania.co','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(58,58,1,'hernán.jimenez@empresa.com','pending',NULL,'Pendiente por revisión del área responsable.'),(59,59,1,'jorge.salazar@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(60,60,1,'juan.rodriguez@acme.com','approved','2025-08-30 10:00:00','Aprobado según políticas vigentes.'),(61,61,1,'isabela.cruz@compania.co','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(62,62,1,'manuel.reyes@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(63,63,1,'jorge.figueroa@compania.co','rejected','2025-08-25 10:00:00','Observaciones: información incompleta.'),(64,64,1,'carlos.navarro@corp.local','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(65,65,1,'lucía.gonzalez@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(66,66,1,'andrés.navarro@compania.co','approved','2025-08-26 10:00:00','Aprobado según políticas vigentes.'),(67,67,1,'lucía.garcia@compania.co','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(68,68,1,'isabela.navarro@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(69,69,1,'diego.garcia@compania.co','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(70,70,1,'carlos.ibarra@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(71,71,1,'ana.ibarra@empresa.com','rejected','2025-08-28 10:00:00','Observaciones: información incompleta.'),(72,72,1,'manuel.castro@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(73,73,1,'ana.jimenez@corp.local','approved','2025-08-27 10:00:00','Aprobado según políticas vigentes.'),(74,74,1,'maría.ibarra@negocio.co','pending',NULL,'Pendiente por revisión del área responsable.'),(75,75,1,'sofía.jimenez@negocio.co','approved','2025-08-31 10:00:00','Aprobado según políticas vigentes.'),(76,76,1,'daniela.cortez@ejemplo.org','rejected','2025-08-26 10:00:00','Observaciones: información incompleta.'),(77,77,1,'ana.herrera@negocio.co','rejected','2025-08-31 10:00:00','Observaciones: información incompleta.'),(78,78,1,'sebastián.martinez@acme.com','pending',NULL,'Pendiente por revisión del área responsable.'),(79,79,1,'carlos.martinez@compania.co','rejected','2025-08-27 10:00:00','Observaciones: información incompleta.'),(80,80,1,'alejandro.cruz@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(81,81,1,'diego.morales@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(82,82,1,'sofía.jimenez@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(83,83,1,'valentina.lopez@negocio.co','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(84,84,1,'alejandro.salazar@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(85,85,1,'lucía.sanchez@ejemplo.org','rejected','2025-08-30 10:00:00','Observaciones: información incompleta.'),(86,86,1,'valentina.vargas@ejemplo.org','rejected','2025-08-28 10:00:00','Observaciones: información incompleta.'),(87,87,1,'juliana.lopez@acme.com','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(88,88,1,'diana.torres@acme.com','approved','2025-08-26 10:00:00','Aprobado según políticas vigentes.'),(89,89,1,'gabriela.herrera@empresa.com','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(90,90,1,'luis.martinez@ejemplo.org','approved','2025-08-26 10:00:00','Aprobado según políticas vigentes.'),(91,91,1,'juliana.castro@compania.co','pending',NULL,'Pendiente por revisión del área responsable.'),(92,92,1,'maría.cruz@corp.local','pending',NULL,'Pendiente por revisión del área responsable.'),(93,93,1,'diego.ortega@empresa.com','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(94,94,1,'lucía.ortega@ejemplo.org','pending',NULL,'Pendiente por revisión del área responsable.'),(95,95,1,'maría.flores@corp.local','rejected','2025-08-29 10:00:00','Observaciones: información incompleta.'),(96,96,1,'ana.cruz@corp.local','approved','2025-08-30 10:00:00','Aprobado según políticas vigentes.'),(97,97,1,'diana.herrera@compania.co','approved','2025-08-29 10:00:00','Aprobado según políticas vigentes.'),(98,98,1,'lucía.reyes@acme.com','approved','2025-08-25 10:00:00','Aprobado según políticas vigentes.'),(99,99,1,'andrés.cruz@compania.co','rejected','2025-08-25 10:00:00','Observaciones: información incompleta.'),(100,100,1,'carolina.chavez@corp.local','pending',NULL,'Pendiente por revisión del área responsable.');
/*!40000 ALTER TABLE `approval_steps` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_approval_steps_audit` AFTER INSERT ON `approval_steps` FOR EACH ROW BEGIN
  SET @from_approval_steps_trigger = 1;
  INSERT INTO `approval_steps_audit` (`approval_steps_pk`, `action_approval_steps`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'step_order', NEW.`step_order`,
      'approver', NEW.`approver`,
      'status', NEW.`status`,
      'decided_at', NEW.`decided_at`,
      'comment', NEW.`comment`
    )
  );
  SET @from_approval_steps_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_approval_steps_audit` AFTER UPDATE ON `approval_steps` FOR EACH ROW BEGIN
  SET @from_approval_steps_trigger = 1;
  INSERT INTO `approval_steps_audit` (`approval_steps_pk`, `action_approval_steps`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'step_order', OLD.`step_order`,
      'approver', OLD.`approver`,
      'status', OLD.`status`,
      'decided_at', OLD.`decided_at`,
      'comment', OLD.`comment`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'step_order', NEW.`step_order`,
      'approver', NEW.`approver`,
      'status', NEW.`status`,
      'decided_at', NEW.`decided_at`,
      'comment', NEW.`comment`
    )
  );
  SET @from_approval_steps_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_approval_steps_audit` AFTER DELETE ON `approval_steps` FOR EACH ROW BEGIN
  SET @from_approval_steps_trigger = 1;
  INSERT INTO `approval_steps_audit` (`approval_steps_pk`, `action_approval_steps`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'step_order', OLD.`step_order`,
      'approver', OLD.`approver`,
      'status', OLD.`status`,
      'decided_at', OLD.`decided_at`,
      'comment', OLD.`comment`
    ),
    NULL
  );
  SET @from_approval_steps_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `approval_steps_audit`
--

DROP TABLE IF EXISTS `approval_steps_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_steps_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `approval_steps_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_approval_steps` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_steps_audit`
--

LOCK TABLES `approval_steps_audit` WRITE;
/*!40000 ALTER TABLE `approval_steps_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `approval_steps_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_approval_steps_audit_guard_insert` BEFORE INSERT ON `approval_steps_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_approval_steps_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en approval_steps_audit solo permitido desde triggers de approval_steps.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_approval_steps_audit_block_update` BEFORE UPDATE ON `approval_steps_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'approval_steps_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_approval_steps_audit_block_delete` BEFORE DELETE ON `approval_steps_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'approval_steps_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `document_id` int NOT NULL,
  `author` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `document_id` (`document_id`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (1,1,'Diana Salazar <diana.salazar@corp.local>','Revisado por Diana Salazar. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(2,2,'Gabriela Ortega <gabriela.ortega@negocio.co>','Revisado por Gabriela Ortega. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(3,3,'Laura Torres <laura.torres@negocio.co>','Revisado por Laura Torres. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-30 10:00:00'),(4,4,'Camila García <camila.garcía@compania.co>','Revisado por Camila García. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-28 10:00:00'),(5,5,'Diana Morales <diana.morales@empresa.com>','Revisado por Diana Morales. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-27 10:00:00'),(6,6,'Alejandro García <alejandro.garcía@empresa.com>','Revisado por Alejandro García. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-29 10:00:00'),(7,7,'Valentina Jiménez <valentina.jiménez@acme.com>','Revisado por Valentina Jiménez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(8,8,'Sofía Ibarra <sofía.ibarra@acme.com>','Revisado por Sofía Ibarra. Todo en orden, se sugiere adjuntar soporte de pago.','2025-09-01 10:00:00'),(9,9,'Carlos Pérez <carlos.pérez@corp.local>','Revisado por Carlos Pérez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-27 10:00:00'),(10,10,'Luis Torres <luis.torres@ejemplo.org>','Revisado por Luis Torres. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-29 10:00:00'),(11,11,'Natalia Jiménez <natalia.jiménez@ejemplo.org>','Revisado por Natalia Jiménez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(12,12,'Manuel Cárdenas <manuel.cárdenas@empresa.com>','Revisado por Manuel Cárdenas. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-29 10:00:00'),(13,13,'Ana Flores <ana.flores@negocio.co>','Revisado por Ana Flores. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-28 10:00:00'),(14,14,'Diana Flores <diana.flores@empresa.com>','Revisado por Diana Flores. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-29 10:00:00'),(15,15,'Natalia Rodríguez <natalia.rodríguez@empresa.com>','Revisado por Natalia Rodríguez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(16,16,'Jorge Chávez <jorge.chávez@compania.co>','Revisado por Jorge Chávez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-30 10:00:00'),(17,17,'Diego López <diego.lópez@empresa.com>','Revisado por Diego López. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-27 10:00:00'),(18,18,'Valentina Pérez <valentina.pérez@compania.co>','Revisado por Valentina Pérez. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-28 10:00:00'),(19,19,'Ricardo Ramírez <ricardo.ramírez@corp.local>','Revisado por Ricardo Ramírez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(20,20,'Felipe Cortez <felipe.cortez@negocio.co>','Revisado por Felipe Cortez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-29 10:00:00'),(21,21,'Juan Jiménez <juan.jiménez@empresa.com>','Revisado por Juan Jiménez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-28 10:00:00'),(22,22,'Valentina Cruz <valentina.cruz@ejemplo.org>','Revisado por Valentina Cruz. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-30 10:00:00'),(23,23,'Ana Morales <ana.morales@empresa.com>','Revisado por Ana Morales. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(24,24,'Isabela Mendoza <isabela.mendoza@ejemplo.org>','Revisado por Isabela Mendoza. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(25,25,'Valentina Cortez <valentina.cortez@empresa.com>','Revisado por Valentina Cortez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-29 10:00:00'),(26,26,'Miguel Morales <miguel.morales@corp.local>','Revisado por Miguel Morales. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-29 10:00:00'),(27,27,'Lucía Flores <lucía.flores@negocio.co>','Revisado por Lucía Flores. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(28,28,'Diego Chávez <diego.chávez@compania.co>','Revisado por Diego Chávez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(29,29,'Alejandro López <alejandro.lópez@corp.local>','Revisado por Alejandro López. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(30,30,'Camila Ibarra <camila.ibarra@negocio.co>','Revisado por Camila Ibarra. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-31 10:00:00'),(31,31,'Ana González <ana.gonzález@acme.com>','Revisado por Ana González. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-31 10:00:00'),(32,32,'Natalia González <natalia.gonzález@negocio.co>','Revisado por Natalia González. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-31 10:00:00'),(33,33,'Manuel Salazar <manuel.salazar@ejemplo.org>','Revisado por Manuel Salazar. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-28 10:00:00'),(34,34,'Manuel Cruz <manuel.cruz@ejemplo.org>','Revisado por Manuel Cruz. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-27 10:00:00'),(35,35,'Diego González <diego.gonzález@ejemplo.org>','Revisado por Diego González. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-29 10:00:00'),(36,36,'Santiago Salazar <santiago.salazar@acme.com>','Revisado por Santiago Salazar. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-28 10:00:00'),(37,37,'María Castro <maría.castro@corp.local>','Revisado por María Castro. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(38,38,'Santiago Jiménez <santiago.jiménez@empresa.com>','Revisado por Santiago Jiménez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(39,39,'Hernán Flores <hernán.flores@empresa.com>','Revisado por Hernán Flores. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(40,40,'Natalia Cárdenas <natalia.cárdenas@ejemplo.org>','Revisado por Natalia Cárdenas. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-28 10:00:00'),(41,41,'Carolina Navarro <carolina.navarro@negocio.co>','Revisado por Carolina Navarro. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-29 10:00:00'),(42,42,'Gabriela Navarro <gabriela.navarro@corp.local>','Revisado por Gabriela Navarro. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(43,43,'Natalia Herrera <natalia.herrera@corp.local>','Revisado por Natalia Herrera. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-09-01 10:00:00'),(44,44,'Santiago López <santiago.lópez@acme.com>','Revisado por Santiago López. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(45,45,'Alejandro Pérez <alejandro.pérez@empresa.com>','Revisado por Alejandro Pérez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-27 10:00:00'),(46,46,'Santiago Jiménez <santiago.jiménez@corp.local>','Revisado por Santiago Jiménez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(47,47,'Camila Suárez <camila.suárez@acme.com>','Revisado por Camila Suárez. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-29 10:00:00'),(48,48,'Manuel Vargas <manuel.vargas@negocio.co>','Revisado por Manuel Vargas. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-27 10:00:00'),(49,49,'Alejandro Vargas <alejandro.vargas@empresa.com>','Revisado por Alejandro Vargas. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(50,50,'Carolina Ortega <carolina.ortega@ejemplo.org>','Revisado por Carolina Ortega. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-30 10:00:00'),(51,51,'Juliana Cortez <juliana.cortez@negocio.co>','Revisado por Juliana Cortez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(52,52,'Luis Cruz <luis.cruz@negocio.co>','Revisado por Luis Cruz. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(53,53,'Sofía Salazar <sofía.salazar@negocio.co>','Revisado por Sofía Salazar. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-31 10:00:00'),(54,54,'Natalia Guerrero <natalia.guerrero@empresa.com>','Revisado por Natalia Guerrero. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-28 10:00:00'),(55,55,'Felipe Salazar <felipe.salazar@acme.com>','Revisado por Felipe Salazar. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-27 10:00:00'),(56,56,'Ricardo Figueroa <ricardo.figueroa@negocio.co>','Revisado por Ricardo Figueroa. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-27 10:00:00'),(57,57,'Diana Rojas <diana.rojas@corp.local>','Revisado por Diana Rojas. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(58,58,'Camila Flores <camila.flores@compania.co>','Revisado por Camila Flores. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(59,59,'Manuel Herrera <manuel.herrera@compania.co>','Revisado por Manuel Herrera. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-31 10:00:00'),(60,60,'Carlos Martínez <carlos.martínez@acme.com>','Revisado por Carlos Martínez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(61,61,'Manuel Reyes <manuel.reyes@negocio.co>','Revisado por Manuel Reyes. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-27 10:00:00'),(62,62,'Diego Valencia <diego.valencia@corp.local>','Revisado por Diego Valencia. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-28 10:00:00'),(63,63,'Felipe González <felipe.gonzález@compania.co>','Revisado por Felipe González. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-27 10:00:00'),(64,64,'Manuel Mendoza <manuel.mendoza@compania.co>','Revisado por Manuel Mendoza. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-09-01 10:00:00'),(65,65,'Valentina Castro <valentina.castro@negocio.co>','Revisado por Valentina Castro. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-29 10:00:00'),(66,66,'Natalia Flores <natalia.flores@negocio.co>','Revisado por Natalia Flores. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-31 10:00:00'),(67,67,'Carolina Ramírez <carolina.ramírez@acme.com>','Revisado por Carolina Ramírez. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-31 10:00:00'),(68,68,'Camila Ortega <camila.ortega@corp.local>','Revisado por Camila Ortega. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-29 10:00:00'),(69,69,'Manuel Flores <manuel.flores@ejemplo.org>','Revisado por Manuel Flores. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-31 10:00:00'),(70,70,'Hernán Sánchez <hernán.sánchez@corp.local>','Revisado por Hernán Sánchez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(71,71,'María Salazar <maría.salazar@ejemplo.org>','Revisado por María Salazar. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-28 10:00:00'),(72,72,'Gabriela López <gabriela.lópez@negocio.co>','Revisado por Gabriela López. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(73,73,'Luis Chávez <luis.chávez@compania.co>','Revisado por Luis Chávez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-29 10:00:00'),(74,74,'Sebastián Cárdenas <sebastián.cárdenas@compania.co>','Revisado por Sebastián Cárdenas. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-09-01 10:00:00'),(75,75,'Gabriela Ramírez <gabriela.ramírez@ejemplo.org>','Revisado por Gabriela Ramírez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(76,76,'Valentina Rodríguez <valentina.rodríguez@ejemplo.org>','Revisado por Valentina Rodríguez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(77,77,'Felipe Martínez <felipe.martínez@acme.com>','Revisado por Felipe Martínez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-09-01 10:00:00'),(78,78,'Diego Suárez <diego.suárez@empresa.com>','Revisado por Diego Suárez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(79,79,'Carlos Rodríguez <carlos.rodríguez@acme.com>','Revisado por Carlos Rodríguez. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-27 10:00:00'),(80,80,'Hernán González <hernán.gonzález@negocio.co>','Revisado por Hernán González. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-29 10:00:00'),(81,81,'Natalia García <natalia.garcía@empresa.com>','Revisado por Natalia García. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(82,82,'Jorge Figueroa <jorge.figueroa@compania.co>','Revisado por Jorge Figueroa. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-09-01 10:00:00'),(83,83,'Manuel Flores <manuel.flores@compania.co>','Revisado por Manuel Flores. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(84,84,'María Ramírez <maría.ramírez@ejemplo.org>','Revisado por María Ramírez. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-09-01 10:00:00'),(85,85,'Ana Figueroa <ana.figueroa@ejemplo.org>','Revisado por Ana Figueroa. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-27 10:00:00'),(86,86,'Pedro Cruz <pedro.cruz@compania.co>','Revisado por Pedro Cruz. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(87,87,'Valentina García <valentina.garcía@corp.local>','Revisado por Valentina García. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-31 10:00:00'),(88,88,'Miguel Rojas <miguel.rojas@compania.co>','Revisado por Miguel Rojas. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(89,89,'Camila Martínez <camila.martínez@corp.local>','Revisado por Camila Martínez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-29 10:00:00'),(90,90,'Lucía Herrera <lucía.herrera@empresa.com>','Revisado por Lucía Herrera. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-30 10:00:00'),(91,91,'Andrés Ibarra <andrés.ibarra@empresa.com>','Revisado por Andrés Ibarra. Todo en orden, se sugiere adjuntar soporte de firma.','2025-09-01 10:00:00'),(92,92,'Camila Ramírez <camila.ramírez@negocio.co>','Revisado por Camila Ramírez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-28 10:00:00'),(93,93,'Juliana Chávez <juliana.chávez@acme.com>','Revisado por Juliana Chávez. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-09-01 10:00:00'),(94,94,'Camila Reyes <camila.reyes@acme.com>','Revisado por Camila Reyes. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-27 10:00:00'),(95,95,'Santiago Guerrero <santiago.guerrero@ejemplo.org>','Revisado por Santiago Guerrero. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-31 10:00:00'),(96,96,'Luis Guerrero <luis.guerrero@ejemplo.org>','Revisado por Luis Guerrero. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(97,97,'Jorge Rodríguez <jorge.rodríguez@compania.co>','Revisado por Jorge Rodríguez. Todo en orden, se sugiere adjuntar soporte de pago.','2025-08-30 10:00:00'),(98,98,'Gabriela Flores <gabriela.flores@corp.local>','Revisado por Gabriela Flores. Todo en orden, se sugiere adjuntar soporte de cotización.','2025-08-28 10:00:00'),(99,99,'Daniela Torres <daniela.torres@empresa.com>','Revisado por Daniela Torres. Todo en orden, se sugiere adjuntar soporte de entrega.','2025-08-30 10:00:00'),(100,100,'Camila Cortez <camila.cortez@empresa.com>','Revisado por Camila Cortez. Todo en orden, se sugiere adjuntar soporte de firma.','2025-08-30 10:00:00');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_comments_audit` AFTER INSERT ON `comments` FOR EACH ROW BEGIN
  SET @from_comments_trigger = 1;
  INSERT INTO `comments_audit` (`comments_pk`, `action_comments`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'author', NEW.`author`,
      'content', NEW.`content`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_comments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_comments_audit` AFTER UPDATE ON `comments` FOR EACH ROW BEGIN
  SET @from_comments_trigger = 1;
  INSERT INTO `comments_audit` (`comments_pk`, `action_comments`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'author', OLD.`author`,
      'content', OLD.`content`,
      'created_at', OLD.`created_at`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'author', NEW.`author`,
      'content', NEW.`content`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_comments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_comments_audit` AFTER DELETE ON `comments` FOR EACH ROW BEGIN
  SET @from_comments_trigger = 1;
  INSERT INTO `comments_audit` (`comments_pk`, `action_comments`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'author', OLD.`author`,
      'content', OLD.`content`,
      'created_at', OLD.`created_at`
    ),
    NULL
  );
  SET @from_comments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `comments_audit`
--

DROP TABLE IF EXISTS `comments_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comments_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_comments` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments_audit`
--

LOCK TABLES `comments_audit` WRITE;
/*!40000 ALTER TABLE `comments_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_comments_audit_guard_insert` BEFORE INSERT ON `comments_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_comments_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en comments_audit solo permitido desde triggers de comments.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_comments_audit_block_update` BEFORE UPDATE ON `comments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'comments_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_comments_audit_block_delete` BEFORE DELETE ON `comments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'comments_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `document_types`
--

DROP TABLE IF EXISTS `document_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_types`
--

LOCK TABLES `document_types` WRITE;
/*!40000 ALTER TABLE `document_types` DISABLE KEYS */;
INSERT INTO `document_types` VALUES (1,'Factura','Factura utilizado por el área de Legal.'),(2,'Orden de Compra','Orden de Compra utilizado por el área de Compras.'),(3,'Contrato de Servicios','Contrato de Servicios utilizado por el área de Operaciones.'),(4,'Memorando','Memorando utilizado por el área de Recursos Humanos.'),(5,'Política de Seguridad','Política de Seguridad utilizado por el área de Recursos Humanos.'),(6,'Acta de Reunión','Acta de Reunión utilizado por el área de Finanzas.'),(7,'Informe Mensual','Informe Mensual utilizado por el área de Legal.'),(8,'Manual de Usuario','Manual de Usuario utilizado por el área de Calidad.'),(9,'Requisición','Requisición utilizado por el área de Legal.'),(10,'Nota de Crédito','Nota de Crédito utilizado por el área de Soporte.'),(11,'Plan de Proyecto','Plan de Proyecto utilizado por el área de Tecnología.'),(12,'Especificación Técnica','Especificación Técnica utilizado por el área de Compras.'),(13,'Evaluación de Proveedor','Evaluación de Proveedor utilizado por el área de Compras.'),(14,'Solicitud de Cambio','Solicitud de Cambio utilizado por el área de Legal.'),(15,'Acuerdo de Confidencialidad','Acuerdo de Confidencialidad utilizado por el área de Recursos Humanos.'),(16,'Cotización','Cotización utilizado por el área de Recursos Humanos.'),(17,'Balance General','Balance General utilizado por el área de Calidad.'),(18,'Estado de Resultados','Estado de Resultados utilizado por el área de Soporte.'),(19,'Factura Proforma','Factura Proforma utilizado por el área de Compras.'),(20,'Convenio','Convenio utilizado por el área de Calidad.'),(21,'Carta de Intención','Carta de Intención utilizado por el área de Recursos Humanos.'),(22,'Procedimiento Operativo','Procedimiento Operativo utilizado por el área de Calidad.'),(23,'Checklist de Auditoría','Checklist de Auditoría utilizado por el área de Tecnología.'),(24,'Anexo','Anexo utilizado por el área de Recursos Humanos.'),(25,'Rescisión de Contrato','Rescisión de Contrato utilizado por el área de Comercial.'),(26,'Plan de Continuidad','Plan de Continuidad utilizado por el área de Soporte.'),(27,'Matriz de Riesgos','Matriz de Riesgos utilizado por el área de Operaciones.'),(28,'Plan de Capacitación','Plan de Capacitación utilizado por el área de Compras.'),(29,'Reporte de Incidente','Reporte de Incidente utilizado por el área de Finanzas.'),(30,'Minuta','Minuta utilizado por el área de Tecnología.'),(31,'Factura - Variante 1','Factura utilizado por el área de Logística.'),(32,'Orden de Compra - Variante 2','Orden de Compra utilizado por el área de Operaciones.'),(33,'Contrato de Servicios - Variante 3','Contrato de Servicios utilizado por el área de Finanzas.'),(34,'Memorando - Variante 4','Memorando utilizado por el área de Recursos Humanos.'),(35,'Política de Seguridad - Variante 5','Política de Seguridad utilizado por el área de Logística.'),(36,'Acta de Reunión - Variante 6','Acta de Reunión utilizado por el área de Legal.'),(37,'Informe Mensual - Variante 7','Informe Mensual utilizado por el área de Legal.'),(38,'Manual de Usuario - Variante 8','Manual de Usuario utilizado por el área de Tecnología.'),(39,'Requisición - Variante 9','Requisición utilizado por el área de Legal.'),(40,'Nota de Crédito - Variante 10','Nota de Crédito utilizado por el área de Logística.'),(41,'Plan de Proyecto - Variante 11','Plan de Proyecto utilizado por el área de Logística.'),(42,'Especificación Técnica - Variante 12','Especificación Técnica utilizado por el área de Soporte.'),(43,'Evaluación de Proveedor - Variante 13','Evaluación de Proveedor utilizado por el área de Operaciones.'),(44,'Solicitud de Cambio - Variante 14','Solicitud de Cambio utilizado por el área de Compras.'),(45,'Acuerdo de Confidencialidad - Variante 15','Acuerdo de Confidencialidad utilizado por el área de Comercial.'),(46,'Cotización - Variante 16','Cotización utilizado por el área de Calidad.'),(47,'Balance General - Variante 17','Balance General utilizado por el área de Legal.'),(48,'Estado de Resultados - Variante 18','Estado de Resultados utilizado por el área de Tecnología.'),(49,'Factura Proforma - Variante 19','Factura Proforma utilizado por el área de Legal.'),(50,'Convenio - Variante 20','Convenio utilizado por el área de Calidad.'),(51,'Carta de Intención - Variante 21','Carta de Intención utilizado por el área de Operaciones.'),(52,'Procedimiento Operativo - Variante 22','Procedimiento Operativo utilizado por el área de Soporte.'),(53,'Checklist de Auditoría - Variante 23','Checklist de Auditoría utilizado por el área de Logística.'),(54,'Anexo - Variante 24','Anexo utilizado por el área de Soporte.'),(55,'Rescisión de Contrato - Variante 25','Rescisión de Contrato utilizado por el área de Recursos Humanos.'),(56,'Plan de Continuidad - Variante 26','Plan de Continuidad utilizado por el área de Legal.'),(57,'Matriz de Riesgos - Variante 27','Matriz de Riesgos utilizado por el área de Compras.'),(58,'Plan de Capacitación - Variante 28','Plan de Capacitación utilizado por el área de Recursos Humanos.'),(59,'Reporte de Incidente - Variante 29','Reporte de Incidente utilizado por el área de Operaciones.'),(60,'Minuta - Variante 30','Minuta utilizado por el área de Legal.'),(61,'Factura - Variante 31','Factura utilizado por el área de Recursos Humanos.'),(62,'Orden de Compra - Variante 32','Orden de Compra utilizado por el área de Legal.'),(63,'Contrato de Servicios - Variante 33','Contrato de Servicios utilizado por el área de Tecnología.'),(64,'Memorando - Variante 34','Memorando utilizado por el área de Operaciones.'),(65,'Política de Seguridad - Variante 35','Política de Seguridad utilizado por el área de Comercial.'),(66,'Acta de Reunión - Variante 36','Acta de Reunión utilizado por el área de Logística.'),(67,'Informe Mensual - Variante 37','Informe Mensual utilizado por el área de Finanzas.'),(68,'Manual de Usuario - Variante 38','Manual de Usuario utilizado por el área de Logística.'),(69,'Requisición - Variante 39','Requisición utilizado por el área de Logística.'),(70,'Nota de Crédito - Variante 40','Nota de Crédito utilizado por el área de Recursos Humanos.'),(71,'Plan de Proyecto - Variante 41','Plan de Proyecto utilizado por el área de Operaciones.'),(72,'Especificación Técnica - Variante 42','Especificación Técnica utilizado por el área de Legal.'),(73,'Evaluación de Proveedor - Variante 43','Evaluación de Proveedor utilizado por el área de Soporte.'),(74,'Solicitud de Cambio - Variante 44','Solicitud de Cambio utilizado por el área de Finanzas.'),(75,'Acuerdo de Confidencialidad - Variante 45','Acuerdo de Confidencialidad utilizado por el área de Calidad.'),(76,'Cotización - Variante 46','Cotización utilizado por el área de Recursos Humanos.'),(77,'Balance General - Variante 47','Balance General utilizado por el área de Finanzas.'),(78,'Estado de Resultados - Variante 48','Estado de Resultados utilizado por el área de Comercial.'),(79,'Factura Proforma - Variante 49','Factura Proforma utilizado por el área de Tecnología.'),(80,'Convenio - Variante 50','Convenio utilizado por el área de Operaciones.'),(81,'Carta de Intención - Variante 51','Carta de Intención utilizado por el área de Calidad.'),(82,'Procedimiento Operativo - Variante 52','Procedimiento Operativo utilizado por el área de Recursos Humanos.'),(83,'Checklist de Auditoría - Variante 53','Checklist de Auditoría utilizado por el área de Logística.'),(84,'Anexo - Variante 54','Anexo utilizado por el área de Compras.'),(85,'Rescisión de Contrato - Variante 55','Rescisión de Contrato utilizado por el área de Recursos Humanos.'),(86,'Plan de Continuidad - Variante 56','Plan de Continuidad utilizado por el área de Compras.'),(87,'Matriz de Riesgos - Variante 57','Matriz de Riesgos utilizado por el área de Logística.'),(88,'Plan de Capacitación - Variante 58','Plan de Capacitación utilizado por el área de Tecnología.'),(89,'Reporte de Incidente - Variante 59','Reporte de Incidente utilizado por el área de Operaciones.'),(90,'Minuta - Variante 60','Minuta utilizado por el área de Legal.'),(91,'Factura - Variante 61','Factura utilizado por el área de Recursos Humanos.'),(92,'Orden de Compra - Variante 62','Orden de Compra utilizado por el área de Soporte.'),(93,'Contrato de Servicios - Variante 63','Contrato de Servicios utilizado por el área de Logística.'),(94,'Memorando - Variante 64','Memorando utilizado por el área de Recursos Humanos.'),(95,'Política de Seguridad - Variante 65','Política de Seguridad utilizado por el área de Comercial.'),(96,'Acta de Reunión - Variante 66','Acta de Reunión utilizado por el área de Tecnología.'),(97,'Informe Mensual - Variante 67','Informe Mensual utilizado por el área de Comercial.'),(98,'Manual de Usuario - Variante 68','Manual de Usuario utilizado por el área de Finanzas.'),(99,'Requisición - Variante 69','Requisición utilizado por el área de Operaciones.'),(100,'Nota de Crédito - Variante 70','Nota de Crédito utilizado por el área de Finanzas.');
/*!40000 ALTER TABLE `document_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `document_type_id` int NOT NULL,
  `approval_flow_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `document_type_id` (`document_type_id`),
  KEY `approval_flow_id` (`approval_flow_id`),
  CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`),
  CONSTRAINT `documents_ibfk_2` FOREIGN KEY (`approval_flow_id`) REFERENCES `approval_flows` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents`
--

LOCK TABLES `documents` WRITE;
/*!40000 ALTER TABLE `documents` DISABLE KEYS */;
INSERT INTO `documents` VALUES (1,'Factura 1000-Ibagué - Proveedora Andina','Documento generado por el área de Calidad para Proveedora Andina en Ibagué.',1,1),(2,'Orden de Compra OC-2001 - Invercol SAS','Documento generado por el área de Finanzas para Invercol SAS en Pereira.',2,2),(3,'Contrato de Servicios con ACME S.A. (Cartagena)','Documento generado por el área de Logística para ACME S.A. en Cartagena.',3,3),(4,'Memorando - ACME S.A. (Bucaramanga)','Documento generado por el área de Recursos Humanos para ACME S.A. en Bucaramanga.',4,4),(5,'Política de Seguridad - Soluciones XYZ','Documento generado por el área de Logística para Soluciones XYZ en Medellín.',5,5),(6,'Acta de Reunión - Proyecto Orion (Pereira)','Documento generado por el área de Recursos Humanos para Agrocampo Ltda. en Pereira.',6,6),(7,'Informe Mensual Cali - Invercol SAS','Documento generado por el área de Tecnología para Invercol SAS en Cali.',7,7),(8,'Manual de Usuario - ACME S.A. (Cali)','Documento generado por el área de Logística para ACME S.A. en Cali.',8,8),(9,'Requisición - Servicios Integrales del Norte (Barranquilla)','Documento generado por el área de Operaciones para Servicios Integrales del Norte en Barranquilla.',9,9),(10,'Nota de Crédito - Invercol SAS (Medellín)','Documento generado por el área de Tecnología para Invercol SAS en Medellín.',10,10),(11,'Plan de Proyecto - ACME S.A. (Manizales)','Documento generado por el área de Recursos Humanos para ACME S.A. en Manizales.',11,11),(12,'Especificación Técnica - Soluciones XYZ (Manizales)','Documento generado por el área de Logística para Soluciones XYZ en Manizales.',12,12),(13,'Evaluación de Proveedor - TechNova S.A.S. (Barranquilla)','Documento generado por el área de Recursos Humanos para TechNova S.A.S. en Barranquilla.',13,13),(14,'Solicitud de Cambio - ACME S.A. (Barranquilla)','Documento generado por el área de Tecnología para ACME S.A. en Barranquilla.',14,14),(15,'Acuerdo de Confidencialidad - Proveedora Andina (Cartagena)','Documento generado por el área de Legal para Proveedora Andina en Cartagena.',15,15),(16,'Cotización - TechNova S.A.S. (Bucaramanga)','Documento generado por el área de Calidad para TechNova S.A.S. en Bucaramanga.',16,16),(17,'Balance General - Servicios Integrales del Norte (Cúcuta)','Documento generado por el área de Logística para Servicios Integrales del Norte en Cúcuta.',17,17),(18,'Estado de Resultados - ACME S.A. (Medellín)','Documento generado por el área de Operaciones para ACME S.A. en Medellín.',18,18),(19,'Factura 1018-Ibagué - Invercol SAS','Documento generado por el área de Operaciones para Invercol SAS en Ibagué.',19,19),(20,'Convenio - ACME S.A. (Medellín)','Documento generado por el área de Soporte para ACME S.A. en Medellín.',20,20),(21,'Carta de Intención - Servicios Integrales del Norte (Bucaramanga)','Documento generado por el área de Logística para Servicios Integrales del Norte en Bucaramanga.',21,21),(22,'Procedimiento Operativo - Servicios Integrales del Norte (Ibagué)','Documento generado por el área de Calidad para Servicios Integrales del Norte en Ibagué.',22,22),(23,'Checklist de Auditoría - Globex Ltda. (Pereira)','Documento generado por el área de Soporte para Globex Ltda. en Pereira.',23,23),(24,'Anexo - Soluciones XYZ (Cartagena)','Documento generado por el área de Compras para Soluciones XYZ en Cartagena.',24,24),(25,'Contrato de Servicios con Servicios Integrales del Norte (Bogotá)','Documento generado por el área de Calidad para Servicios Integrales del Norte en Bogotá.',25,25),(26,'Plan de Continuidad - Agrocampo Ltda. (Barranquilla)','Documento generado por el área de Logística para Agrocampo Ltda. en Barranquilla.',26,26),(27,'Matriz de Riesgos - Servicios Integrales del Norte (Medellín)','Documento generado por el área de Logística para Servicios Integrales del Norte en Medellín.',27,27),(28,'Plan de Capacitación - Distribuciones Delta (Bucaramanga)','Documento generado por el área de Legal para Distribuciones Delta en Bucaramanga.',28,28),(29,'Reporte de Incidente - TechNova S.A.S. (Cúcuta)','Documento generado por el área de Operaciones para TechNova S.A.S. en Cúcuta.',29,29),(30,'Acta de Reunión - Proyecto Andes (Bucaramanga)','Documento generado por el área de Operaciones para Servicios Integrales del Norte en Bucaramanga.',30,30),(31,'Factura 1030-Cali - Agrocampo Ltda.','Documento generado por el área de Recursos Humanos para Agrocampo Ltda. en Cali.',31,31),(32,'Orden de Compra OC-2031 - Servicios Integrales del Norte','Documento generado por el área de Finanzas para Servicios Integrales del Norte en Pereira.',32,32),(33,'Contrato de Servicios con Distribuciones Delta (Ibagué)','Documento generado por el área de Operaciones para Distribuciones Delta en Ibagué.',33,33),(34,'Memorando - Variante 4 - Servicios Integrales del Norte (Cúcuta)','Documento generado por el área de Compras para Servicios Integrales del Norte en Cúcuta.',34,34),(35,'Política de Seguridad - TechNova S.A.S.','Documento generado por el área de Recursos Humanos para TechNova S.A.S. en Cartagena.',35,35),(36,'Acta de Reunión - Proyecto Puma (Ibagué)','Documento generado por el área de Comercial para Servicios Integrales del Norte en Ibagué.',36,36),(37,'Informe Mensual Manizales - Constructora El Roble','Documento generado por el área de Recursos Humanos para Constructora El Roble en Manizales.',37,37),(38,'Manual de Usuario - Variante 8 - Agrocampo Ltda. (Manizales)','Documento generado por el área de Finanzas para Agrocampo Ltda. en Manizales.',38,38),(39,'Requisición - Variante 9 - Globex Ltda. (Cartagena)','Documento generado por el área de Calidad para Globex Ltda. en Cartagena.',39,39),(40,'Nota de Crédito - Variante 10 - Distribuciones Delta (Bucaramanga)','Documento generado por el área de Legal para Distribuciones Delta en Bucaramanga.',40,40),(41,'Plan de Proyecto - Variante 11 - Soluciones XYZ (Cartagena)','Documento generado por el área de Recursos Humanos para Soluciones XYZ en Cartagena.',41,41),(42,'Especificación Técnica - Variante 12 - Soluciones XYZ (Cali)','Documento generado por el área de Compras para Soluciones XYZ en Cali.',42,42),(43,'Evaluación de Proveedor - Variante 13 - ACME S.A. (Barranquilla)','Documento generado por el área de Comercial para ACME S.A. en Barranquilla.',43,43),(44,'Solicitud de Cambio - Variante 14 - Distribuciones Delta (Medellín)','Documento generado por el área de Comercial para Distribuciones Delta en Medellín.',44,44),(45,'Acuerdo de Confidencialidad - Variante 15 - Servicios Integrales del Norte (Ibagué)','Documento generado por el área de Recursos Humanos para Servicios Integrales del Norte en Ibagué.',45,45),(46,'Cotización - Variante 16 - Servicios Integrales del Norte (Manizales)','Documento generado por el área de Tecnología para Servicios Integrales del Norte en Manizales.',46,46),(47,'Balance General - Variante 17 - Soluciones XYZ (Cali)','Documento generado por el área de Compras para Soluciones XYZ en Cali.',47,47),(48,'Estado de Resultados - Variante 18 - Globex Ltda. (Pereira)','Documento generado por el área de Recursos Humanos para Globex Ltda. en Pereira.',48,48),(49,'Factura 1048-Cúcuta - Invercol SAS','Documento generado por el área de Comercial para Invercol SAS en Cúcuta.',49,49),(50,'Convenio - Variante 20 - ACME S.A. (Cúcuta)','Documento generado por el área de Recursos Humanos para ACME S.A. en Cúcuta.',50,50),(51,'Carta de Intención - Variante 21 - Globex Ltda. (Manizales)','Documento generado por el área de Finanzas para Globex Ltda. en Manizales.',51,51),(52,'Procedimiento Operativo - Variante 22 - Constructora El Roble (Cúcuta)','Documento generado por el área de Calidad para Constructora El Roble en Cúcuta.',52,52),(53,'Checklist de Auditoría - Variante 23 - Distribuciones Delta (Bucaramanga)','Documento generado por el área de Comercial para Distribuciones Delta en Bucaramanga.',53,53),(54,'Anexo - Variante 24 - Distribuciones Delta (Cúcuta)','Documento generado por el área de Tecnología para Distribuciones Delta en Cúcuta.',54,54),(55,'Contrato de Servicios con Agrocampo Ltda. (Manizales)','Documento generado por el área de Finanzas para Agrocampo Ltda. en Manizales.',55,55),(56,'Plan de Continuidad - Variante 26 - Constructora El Roble (Manizales)','Documento generado por el área de Operaciones para Constructora El Roble en Manizales.',56,56),(57,'Matriz de Riesgos - Variante 27 - Soluciones XYZ (Cartagena)','Documento generado por el área de Calidad para Soluciones XYZ en Cartagena.',57,57),(58,'Plan de Capacitación - Variante 28 - Constructora El Roble (Barranquilla)','Documento generado por el área de Operaciones para Constructora El Roble en Barranquilla.',58,58),(59,'Reporte de Incidente - Variante 29 - Constructora El Roble (Medellín)','Documento generado por el área de Operaciones para Constructora El Roble en Medellín.',59,59),(60,'Acta de Reunión - Proyecto Puma (Cartagena)','Documento generado por el área de Logística para Soluciones XYZ en Cartagena.',60,60),(61,'Factura 1060-Medellín - Agrocampo Ltda.','Documento generado por el área de Finanzas para Agrocampo Ltda. en Medellín.',61,61),(62,'Orden de Compra OC-2061 - Invercol SAS','Documento generado por el área de Tecnología para Invercol SAS en Barranquilla.',62,62),(63,'Contrato de Servicios con Invercol SAS (Barranquilla)','Documento generado por el área de Legal para Invercol SAS en Barranquilla.',63,63),(64,'Memorando - Variante 34 - Servicios Integrales del Norte (Pereira)','Documento generado por el área de Logística para Servicios Integrales del Norte en Pereira.',64,64),(65,'Política de Seguridad - Agrocampo Ltda.','Documento generado por el área de Tecnología para Agrocampo Ltda. en Manizales.',65,65),(66,'Acta de Reunión - Proyecto Andes (Barranquilla)','Documento generado por el área de Tecnología para ACME S.A. en Barranquilla.',66,66),(67,'Informe Mensual Bogotá - Distribuciones Delta','Documento generado por el área de Soporte para Distribuciones Delta en Bogotá.',67,67),(68,'Manual de Usuario - Variante 38 - Servicios Integrales del Norte (Manizales)','Documento generado por el área de Compras para Servicios Integrales del Norte en Manizales.',68,68),(69,'Requisición - Variante 39 - Proveedora Andina (Cartagena)','Documento generado por el área de Tecnología para Proveedora Andina en Cartagena.',69,69),(70,'Nota de Crédito - Variante 40 - Servicios Integrales del Norte (Cúcuta)','Documento generado por el área de Calidad para Servicios Integrales del Norte en Cúcuta.',70,70),(71,'Plan de Proyecto - Variante 41 - Distribuciones Delta (Barranquilla)','Documento generado por el área de Comercial para Distribuciones Delta en Barranquilla.',71,71),(72,'Especificación Técnica - Variante 42 - Soluciones XYZ (Cartagena)','Documento generado por el área de Tecnología para Soluciones XYZ en Cartagena.',72,72),(73,'Evaluación de Proveedor - Variante 43 - Constructora El Roble (Bogotá)','Documento generado por el área de Tecnología para Constructora El Roble en Bogotá.',73,73),(74,'Solicitud de Cambio - Variante 44 - Proveedora Andina (Pereira)','Documento generado por el área de Finanzas para Proveedora Andina en Pereira.',74,74),(75,'Acuerdo de Confidencialidad - Variante 45 - Constructora El Roble (Cali)','Documento generado por el área de Soporte para Constructora El Roble en Cali.',75,75),(76,'Cotización - Variante 46 - Agrocampo Ltda. (Bogotá)','Documento generado por el área de Tecnología para Agrocampo Ltda. en Bogotá.',76,76),(77,'Balance General - Variante 47 - Distribuciones Delta (Ibagué)','Documento generado por el área de Compras para Distribuciones Delta en Ibagué.',77,77),(78,'Estado de Resultados - Variante 48 - Globex Ltda. (Pereira)','Documento generado por el área de Finanzas para Globex Ltda. en Pereira.',78,78),(79,'Factura 1078-Cali - Constructora El Roble','Documento generado por el área de Compras para Constructora El Roble en Cali.',79,79),(80,'Convenio - Variante 50 - TechNova S.A.S. (Pereira)','Documento generado por el área de Logística para TechNova S.A.S. en Pereira.',80,80),(81,'Carta de Intención - Variante 51 - Soluciones XYZ (Manizales)','Documento generado por el área de Logística para Soluciones XYZ en Manizales.',81,81),(82,'Procedimiento Operativo - Variante 52 - Proveedora Andina (Pereira)','Documento generado por el área de Operaciones para Proveedora Andina en Pereira.',82,82),(83,'Checklist de Auditoría - Variante 53 - Servicios Integrales del Norte (Cartagena)','Documento generado por el área de Legal para Servicios Integrales del Norte en Cartagena.',83,83),(84,'Anexo - Variante 54 - Constructora El Roble (Bogotá)','Documento generado por el área de Calidad para Constructora El Roble en Bogotá.',84,84),(85,'Contrato de Servicios con ACME S.A. (Bucaramanga)','Documento generado por el área de Recursos Humanos para ACME S.A. en Bucaramanga.',85,85),(86,'Plan de Continuidad - Variante 56 - Globex Ltda. (Bogotá)','Documento generado por el área de Compras para Globex Ltda. en Bogotá.',86,86),(87,'Matriz de Riesgos - Variante 57 - Soluciones XYZ (Barranquilla)','Documento generado por el área de Compras para Soluciones XYZ en Barranquilla.',87,87),(88,'Plan de Capacitación - Variante 58 - Distribuciones Delta (Cali)','Documento generado por el área de Recursos Humanos para Distribuciones Delta en Cali.',88,88),(89,'Reporte de Incidente - Variante 59 - Invercol SAS (Manizales)','Documento generado por el área de Legal para Invercol SAS en Manizales.',89,89),(90,'Acta de Reunión - Proyecto Andes (Barranquilla)','Documento generado por el área de Operaciones para Distribuciones Delta en Barranquilla.',90,90),(91,'Factura 1090-Cali - Proveedora Andina','Documento generado por el área de Soporte para Proveedora Andina en Cali.',91,91),(92,'Orden de Compra OC-2091 - Distribuciones Delta','Documento generado por el área de Finanzas para Distribuciones Delta en Medellín.',92,92),(93,'Contrato de Servicios con TechNova S.A.S. (Medellín)','Documento generado por el área de Soporte para TechNova S.A.S. en Medellín.',93,93),(94,'Memorando - Variante 64 - ACME S.A. (Cartagena)','Documento generado por el área de Soporte para ACME S.A. en Cartagena.',94,94),(95,'Política de Seguridad - Servicios Integrales del Norte','Documento generado por el área de Recursos Humanos para Servicios Integrales del Norte en Pereira.',95,95),(96,'Acta de Reunión - Proyecto Orion (Ibagué)','Documento generado por el área de Legal para Globex Ltda. en Ibagué.',96,96),(97,'Informe Mensual Ibagué - TechNova S.A.S.','Documento generado por el área de Legal para TechNova S.A.S. en Ibagué.',97,97),(98,'Manual de Usuario - Variante 68 - Distribuciones Delta (Bogotá)','Documento generado por el área de Logística para Distribuciones Delta en Bogotá.',98,98),(99,'Requisición - Variante 69 - Agrocampo Ltda. (Pereira)','Documento generado por el área de Logística para Agrocampo Ltda. en Pereira.',99,99),(100,'Nota de Crédito - Variante 70 - Globex Ltda. (Cúcuta)','Documento generado por el área de Logística para Globex Ltda. en Cúcuta.',100,100);
/*!40000 ALTER TABLE `documents` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_documents_audit` AFTER INSERT ON `documents` FOR EACH ROW BEGIN
  SET @from_documents_trigger = 1;
  INSERT INTO `documents_audit` (`documents_pk`, `action_documents`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'title', NEW.`title`,
      'description', NEW.`description`,
      'document_type_id', NEW.`document_type_id`,
      'approval_flow_id', NEW.`approval_flow_id`
    )
  );
  SET @from_documents_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_documents_audit` AFTER UPDATE ON `documents` FOR EACH ROW BEGIN
  SET @from_documents_trigger = 1;
  INSERT INTO `documents_audit` (`documents_pk`, `action_documents`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'title', OLD.`title`,
      'description', OLD.`description`,
      'document_type_id', OLD.`document_type_id`,
      'approval_flow_id', OLD.`approval_flow_id`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'title', NEW.`title`,
      'description', NEW.`description`,
      'document_type_id', NEW.`document_type_id`,
      'approval_flow_id', NEW.`approval_flow_id`
    )
  );
  SET @from_documents_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_documents_audit` AFTER DELETE ON `documents` FOR EACH ROW BEGIN
  SET @from_documents_trigger = 1;
  INSERT INTO `documents_audit` (`documents_pk`, `action_documents`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'title', OLD.`title`,
      'description', OLD.`description`,
      'document_type_id', OLD.`document_type_id`,
      'approval_flow_id', OLD.`approval_flow_id`
    ),
    NULL
  );
  SET @from_documents_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `documents_audit`
--

DROP TABLE IF EXISTS `documents_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `documents_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_documents` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents_audit`
--

LOCK TABLES `documents_audit` WRITE;
/*!40000 ALTER TABLE `documents_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `documents_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_documents_audit_guard_insert` BEFORE INSERT ON `documents_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_documents_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en documents_audit solo permitido desde triggers de documents.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_documents_audit_block_update` BEFORE UPDATE ON `documents_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'documents_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_documents_audit_block_delete` BEFORE DELETE ON `documents_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'documents_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `documents_indices`
--

DROP TABLE IF EXISTS `documents_indices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents_indices` (
  `document_id` int NOT NULL,
  `index_id` int NOT NULL,
  PRIMARY KEY (`document_id`,`index_id`),
  KEY `index_id` (`index_id`),
  CONSTRAINT `documents_indices_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`),
  CONSTRAINT `documents_indices_ibfk_2` FOREIGN KEY (`index_id`) REFERENCES `indices` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents_indices`
--

LOCK TABLES `documents_indices` WRITE;
/*!40000 ALTER TABLE `documents_indices` DISABLE KEYS */;
INSERT INTO `documents_indices` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20),(21,21),(22,22),(23,23),(24,24),(25,25),(26,26),(27,27),(28,28),(29,29),(30,30),(31,31),(32,32),(33,33),(34,34),(35,35),(36,36),(37,37),(38,38),(39,39),(40,40),(41,41),(42,42),(43,43),(44,44),(45,45),(46,46),(47,47),(48,48),(49,49),(50,50),(51,51),(52,52),(53,53),(54,54),(55,55),(56,56),(57,57),(58,58),(59,59),(60,60),(61,61),(62,62),(63,63),(64,64),(65,65),(66,66),(67,67),(68,68),(69,69),(70,70),(71,71),(72,72),(73,73),(74,74),(75,75),(76,76),(77,77),(78,78),(79,79),(80,80),(81,81),(82,82),(83,83),(84,84),(85,85),(86,86),(87,87),(88,88),(89,89),(90,90),(91,91),(92,92),(93,93),(94,94),(95,95),(96,96),(97,97),(98,98),(99,99),(100,100);
/*!40000 ALTER TABLE `documents_indices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documents_tags`
--

DROP TABLE IF EXISTS `documents_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documents_tags` (
  `document_id` int NOT NULL,
  `tag_id` int NOT NULL,
  PRIMARY KEY (`document_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `documents_tags_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`),
  CONSTRAINT `documents_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents_tags`
--

LOCK TABLES `documents_tags` WRITE;
/*!40000 ALTER TABLE `documents_tags` DISABLE KEYS */;
INSERT INTO `documents_tags` VALUES (1,4),(79,4),(3,5),(25,5),(69,5),(85,5),(32,6),(60,6),(92,6),(33,9),(93,9),(63,10),(31,13),(61,13),(74,13),(76,13),(19,14),(49,14),(91,14),(55,15),(2,17),(62,17),(70,17),(24,18),(18,19),(81,19),(5,20),(40,20),(67,20),(84,20),(20,25),(52,25),(57,30),(54,31),(15,32),(87,34),(11,35),(26,36),(8,38),(35,39),(97,41),(51,42),(45,43),(73,43),(29,44),(88,44),(44,45),(96,49),(56,50),(64,50),(59,53),(82,53),(12,54),(28,54),(75,57),(41,58),(16,59),(50,59),(78,59),(14,61),(86,61),(13,62),(43,62),(39,63),(6,64),(68,64),(30,65),(71,65),(9,66),(22,66),(77,68),(42,69),(95,69),(48,70),(17,71),(46,71),(37,75),(36,76),(72,76),(21,77),(89,80),(98,81),(4,83),(66,84),(83,84),(38,85),(65,85),(94,87),(90,89),(53,90),(10,91),(7,92),(99,92),(34,93),(80,93),(23,96),(47,98),(100,98),(27,99),(58,100);
/*!40000 ALTER TABLE `documents_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `histories`
--

DROP TABLE IF EXISTS `histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `histories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `version_id` int NOT NULL,
  `change_log` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_histories_version_id` (`version_id`),
  CONSTRAINT `histories_ibfk_1` FOREIGN KEY (`version_id`) REFERENCES `versions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `histories`
--

LOCK TABLES `histories` WRITE;
/*!40000 ALTER TABLE `histories` DISABLE KEYS */;
INSERT INTO `histories` VALUES (1,1,'Registro de creación por Santiago Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:01:30'),(2,2,'Registro de creación por Lucía Cruz. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:02:30'),(3,3,'Registro de creación por Valentina Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:03:30'),(4,4,'Registro de creación por Miguel Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:04:30'),(5,5,'Registro de creación por María Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:05:30'),(6,6,'Registro de creación por Juliana López. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:06:30'),(7,7,'Registro de creación por Manuel Sánchez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:07:30'),(8,8,'Registro de creación por Alejandro Sánchez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:08:30'),(9,9,'Registro de creación por Andrés Ortega. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:09:30'),(10,10,'Registro de creación por Luis Pérez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:10:30'),(11,11,'Registro de creación por Paula Pérez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:11:30'),(12,12,'Registro de creación por Carolina Martínez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:12:30'),(13,13,'Registro de creación por Laura García. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:13:30'),(14,14,'Registro de creación por Valentina Jiménez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:14:30'),(15,15,'Registro de creación por Ricardo Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:15:30'),(16,16,'Registro de creación por Daniela Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:16:30'),(17,17,'Registro de creación por María Ramírez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:17:30'),(18,18,'Registro de creación por Sofía Guerrero. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:18:30'),(19,19,'Registro de creación por Sofía Guerrero. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:19:30'),(20,20,'Registro de creación por Lucía Jiménez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:20:30'),(21,21,'Registro de creación por Luis Ortega. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:21:30'),(22,22,'Registro de creación por Paula Suárez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:22:30'),(23,23,'Registro de creación por Andrés Navarro. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:23:30'),(24,24,'Registro de creación por Isabela Salazar. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:24:30'),(25,25,'Registro de creación por Miguel Ortega. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:25:30'),(26,26,'Registro de creación por Isabela Suárez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:26:30'),(27,27,'Registro de creación por Jorge Rojas. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:27:30'),(28,28,'Registro de creación por Ana Reyes. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:28:30'),(29,29,'Registro de creación por Paula Salazar. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:29:30'),(30,30,'Registro de creación por Carlos Suárez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:30:30'),(31,31,'Registro de creación por Andrés Figueroa. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:31:30'),(32,32,'Registro de creación por Carlos Martínez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:32:30'),(33,33,'Registro de creación por María Pérez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:33:30'),(34,34,'Registro de creación por Isabela Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:34:30'),(35,35,'Registro de creación por Natalia Ibarra. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:35:30'),(36,36,'Registro de creación por Hernán Cruz. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:36:30'),(37,37,'Registro de creación por Gabriela Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:37:30'),(38,38,'Registro de creación por Santiago López. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:38:30'),(39,39,'Registro de creación por Santiago Guerrero. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:39:30'),(40,40,'Registro de creación por Sofía Guerrero. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:40:30'),(41,41,'Registro de creación por Felipe Torres. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:41:30'),(42,42,'Registro de creación por Pedro Reyes. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:42:30'),(43,43,'Registro de creación por Daniela Jiménez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:43:30'),(44,44,'Registro de creación por Luis Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:44:30'),(45,45,'Registro de creación por María Valencia. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:45:30'),(46,46,'Registro de creación por Valentina Ibarra. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:46:30'),(47,47,'Registro de creación por Diego Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:47:30'),(48,48,'Registro de creación por Andrés García. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:48:30'),(49,49,'Registro de creación por Luis Ramírez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:49:30'),(50,50,'Registro de creación por Diana Figueroa. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:50:30'),(51,51,'Registro de creación por Lucía Cruz. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:51:30'),(52,52,'Registro de creación por Miguel García. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:52:30'),(53,53,'Registro de creación por Manuel Ortega. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:53:30'),(54,54,'Registro de creación por Hernán Torres. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:54:30'),(55,55,'Registro de creación por Miguel Rodríguez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:55:30'),(56,56,'Registro de creación por Manuel Chávez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:56:30'),(57,57,'Registro de creación por Laura Herrera. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:57:30'),(58,58,'Registro de creación por Pedro Salazar. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:58:30'),(59,59,'Registro de creación por Santiago Suárez. Se cargó archivo y se asignaron metadatos.','2025-09-01 10:59:30'),(60,60,'Registro de creación por Andrés Pérez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:00:30'),(61,61,'Registro de creación por Miguel Rojas. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:01:30'),(62,62,'Registro de creación por Alejandro Figueroa. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:02:30'),(63,63,'Registro de creación por Daniela Martínez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:03:30'),(64,64,'Registro de creación por Daniela Castro. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:04:30'),(65,65,'Registro de creación por Valentina Vargas. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:05:30'),(66,66,'Registro de creación por Diego Ortega. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:06:30'),(67,67,'Registro de creación por Ana Cortez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:07:30'),(68,68,'Registro de creación por Laura Vargas. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:08:30'),(69,69,'Registro de creación por Valentina Guerrero. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:09:30'),(70,70,'Registro de creación por Daniela Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:10:30'),(71,71,'Registro de creación por Diana Morales. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:11:30'),(72,72,'Registro de creación por Hernán Chávez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:12:30'),(73,73,'Registro de creación por Carolina Rodríguez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:13:30'),(74,74,'Registro de creación por Santiago Martínez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:14:30'),(75,75,'Registro de creación por Diego Torres. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:15:30'),(76,76,'Registro de creación por Diego López. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:16:30'),(77,77,'Registro de creación por Manuel Morales. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:17:30'),(78,78,'Registro de creación por Lucía Cárdenas. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:18:30'),(79,79,'Registro de creación por Hernán García. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:19:30'),(80,80,'Registro de creación por Diana Cortez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:20:30'),(81,81,'Registro de creación por Carolina Jiménez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:21:30'),(82,82,'Registro de creación por Valentina Rodríguez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:22:30'),(83,83,'Registro de creación por Jorge Cárdenas. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:23:30'),(84,84,'Registro de creación por Camila Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:24:30'),(85,85,'Registro de creación por Manuel Herrera. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:25:30'),(86,86,'Registro de creación por Alejandro Jiménez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:26:30'),(87,87,'Registro de creación por Manuel Rodríguez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:27:30'),(88,88,'Registro de creación por Jorge Torres. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:28:30'),(89,89,'Registro de creación por Carolina González. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:29:30'),(90,90,'Registro de creación por Gabriela Flores. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:30:30'),(91,91,'Registro de creación por Santiago Valencia. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:31:30'),(92,92,'Registro de creación por Ricardo Herrera. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:32:30'),(93,93,'Registro de creación por Ana García. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:33:30'),(94,94,'Registro de creación por Alejandro Mendoza. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:34:30'),(95,95,'Registro de creación por Isabela Ramírez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:35:30'),(96,96,'Registro de creación por Ricardo Pérez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:36:30'),(97,97,'Registro de creación por Sofía Reyes. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:37:30'),(98,98,'Registro de creación por Juan Reyes. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:38:30'),(99,99,'Registro de creación por Valentina Martínez. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:39:30'),(100,100,'Registro de creación por Paula Figueroa. Se cargó archivo y se asignaron metadatos.','2025-09-01 11:40:30');
/*!40000 ALTER TABLE `histories` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_histories_audit` AFTER INSERT ON `histories` FOR EACH ROW BEGIN
  SET @from_histories_trigger = 1;
  INSERT INTO `histories_audit` (`histories_pk`, `action_histories`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'version_id', NEW.`version_id`,
      'change_log', NEW.`change_log`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_histories_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_histories_audit` AFTER UPDATE ON `histories` FOR EACH ROW BEGIN
  SET @from_histories_trigger = 1;
  INSERT INTO `histories_audit` (`histories_pk`, `action_histories`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'version_id', OLD.`version_id`,
      'change_log', OLD.`change_log`,
      'created_at', OLD.`created_at`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'version_id', NEW.`version_id`,
      'change_log', NEW.`change_log`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_histories_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_histories_audit` AFTER DELETE ON `histories` FOR EACH ROW BEGIN
  SET @from_histories_trigger = 1;
  INSERT INTO `histories_audit` (`histories_pk`, `action_histories`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'version_id', OLD.`version_id`,
      'change_log', OLD.`change_log`,
      'created_at', OLD.`created_at`
    ),
    NULL
  );
  SET @from_histories_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `histories_audit`
--

DROP TABLE IF EXISTS `histories_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `histories_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `histories_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_histories` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `histories_audit`
--

LOCK TABLES `histories_audit` WRITE;
/*!40000 ALTER TABLE `histories_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `histories_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_histories_audit_guard_insert` BEFORE INSERT ON `histories_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_histories_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en histories_audit solo permitido desde triggers de histories.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_histories_audit_block_update` BEFORE UPDATE ON `histories_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'histories_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_histories_audit_block_delete` BEFORE DELETE ON `histories_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'histories_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `indices`
--

DROP TABLE IF EXISTS `indices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `indices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `indices`
--

LOCK TABLES `indices` WRITE;
/*!40000 ALTER TABLE `indices` DISABLE KEYS */;
INSERT INTO `indices` VALUES (1,'IND-2025-0001','Índice de clasificación Operaciones.'),(2,'IND-2025-0002','Índice de clasificación Compras.'),(3,'IND-2025-0003','Índice de clasificación Operaciones.'),(4,'IND-2025-0004','Índice de clasificación Compras.'),(5,'IND-2025-0005','Índice de clasificación RRHH.'),(6,'IND-2025-0006','Índice de clasificación Tecnología.'),(7,'IND-2025-0007','Índice de clasificación Operaciones.'),(8,'IND-2025-0008','Índice de clasificación Operaciones.'),(9,'IND-2025-0009','Índice de clasificación Operaciones.'),(10,'IND-2025-0010','Índice de clasificación Finanzas.'),(11,'IND-2025-0011','Índice de clasificación Finanzas.'),(12,'IND-2025-0012','Índice de clasificación Legal.'),(13,'IND-2025-0013','Índice de clasificación Tecnología.'),(14,'IND-2025-0014','Índice de clasificación Tecnología.'),(15,'IND-2025-0015','Índice de clasificación Finanzas.'),(16,'IND-2025-0016','Índice de clasificación Legal.'),(17,'IND-2025-0017','Índice de clasificación Finanzas.'),(18,'IND-2025-0018','Índice de clasificación RRHH.'),(19,'IND-2025-0019','Índice de clasificación Legal.'),(20,'IND-2025-0020','Índice de clasificación Tecnología.'),(21,'IND-2025-0021','Índice de clasificación Tecnología.'),(22,'IND-2025-0022','Índice de clasificación Finanzas.'),(23,'IND-2025-0023','Índice de clasificación RRHH.'),(24,'IND-2025-0024','Índice de clasificación Finanzas.'),(25,'IND-2025-0025','Índice de clasificación Compras.'),(26,'IND-2025-0026','Índice de clasificación Compras.'),(27,'IND-2025-0027','Índice de clasificación RRHH.'),(28,'IND-2025-0028','Índice de clasificación Operaciones.'),(29,'IND-2025-0029','Índice de clasificación Operaciones.'),(30,'IND-2025-0030','Índice de clasificación Compras.'),(31,'IND-2025-0031','Índice de clasificación Compras.'),(32,'IND-2025-0032','Índice de clasificación Operaciones.'),(33,'IND-2025-0033','Índice de clasificación Legal.'),(34,'IND-2025-0034','Índice de clasificación Operaciones.'),(35,'IND-2025-0035','Índice de clasificación Finanzas.'),(36,'IND-2025-0036','Índice de clasificación Legal.'),(37,'IND-2025-0037','Índice de clasificación Finanzas.'),(38,'IND-2025-0038','Índice de clasificación Compras.'),(39,'IND-2025-0039','Índice de clasificación Legal.'),(40,'IND-2025-0040','Índice de clasificación Finanzas.'),(41,'IND-2025-0041','Índice de clasificación Finanzas.'),(42,'IND-2025-0042','Índice de clasificación Legal.'),(43,'IND-2025-0043','Índice de clasificación RRHH.'),(44,'IND-2025-0044','Índice de clasificación Operaciones.'),(45,'IND-2025-0045','Índice de clasificación Tecnología.'),(46,'IND-2025-0046','Índice de clasificación Finanzas.'),(47,'IND-2025-0047','Índice de clasificación Operaciones.'),(48,'IND-2025-0048','Índice de clasificación Tecnología.'),(49,'IND-2025-0049','Índice de clasificación Operaciones.'),(50,'IND-2025-0050','Índice de clasificación Compras.'),(51,'IND-2025-0051','Índice de clasificación Tecnología.'),(52,'IND-2025-0052','Índice de clasificación Operaciones.'),(53,'IND-2025-0053','Índice de clasificación Finanzas.'),(54,'IND-2025-0054','Índice de clasificación Tecnología.'),(55,'IND-2025-0055','Índice de clasificación Compras.'),(56,'IND-2025-0056','Índice de clasificación Legal.'),(57,'IND-2025-0057','Índice de clasificación Finanzas.'),(58,'IND-2025-0058','Índice de clasificación Compras.'),(59,'IND-2025-0059','Índice de clasificación Compras.'),(60,'IND-2025-0060','Índice de clasificación Tecnología.'),(61,'IND-2025-0061','Índice de clasificación Operaciones.'),(62,'IND-2025-0062','Índice de clasificación Legal.'),(63,'IND-2025-0063','Índice de clasificación Finanzas.'),(64,'IND-2025-0064','Índice de clasificación Finanzas.'),(65,'IND-2025-0065','Índice de clasificación Operaciones.'),(66,'IND-2025-0066','Índice de clasificación Legal.'),(67,'IND-2025-0067','Índice de clasificación Tecnología.'),(68,'IND-2025-0068','Índice de clasificación Finanzas.'),(69,'IND-2025-0069','Índice de clasificación Legal.'),(70,'IND-2025-0070','Índice de clasificación Tecnología.'),(71,'IND-2025-0071','Índice de clasificación Tecnología.'),(72,'IND-2025-0072','Índice de clasificación Finanzas.'),(73,'IND-2025-0073','Índice de clasificación Operaciones.'),(74,'IND-2025-0074','Índice de clasificación RRHH.'),(75,'IND-2025-0075','Índice de clasificación Finanzas.'),(76,'IND-2025-0076','Índice de clasificación Compras.'),(77,'IND-2025-0077','Índice de clasificación Compras.'),(78,'IND-2025-0078','Índice de clasificación Tecnología.'),(79,'IND-2025-0079','Índice de clasificación RRHH.'),(80,'IND-2025-0080','Índice de clasificación Finanzas.'),(81,'IND-2025-0081','Índice de clasificación Compras.'),(82,'IND-2025-0082','Índice de clasificación Compras.'),(83,'IND-2025-0083','Índice de clasificación Finanzas.'),(84,'IND-2025-0084','Índice de clasificación Legal.'),(85,'IND-2025-0085','Índice de clasificación Tecnología.'),(86,'IND-2025-0086','Índice de clasificación Finanzas.'),(87,'IND-2025-0087','Índice de clasificación Legal.'),(88,'IND-2025-0088','Índice de clasificación Tecnología.'),(89,'IND-2025-0089','Índice de clasificación RRHH.'),(90,'IND-2025-0090','Índice de clasificación Operaciones.'),(91,'IND-2025-0091','Índice de clasificación Tecnología.'),(92,'IND-2025-0092','Índice de clasificación RRHH.'),(93,'IND-2025-0093','Índice de clasificación Operaciones.'),(94,'IND-2025-0094','Índice de clasificación Compras.'),(95,'IND-2025-0095','Índice de clasificación Compras.'),(96,'IND-2025-0096','Índice de clasificación Compras.'),(97,'IND-2025-0097','Índice de clasificación Tecnología.'),(98,'IND-2025-0098','Índice de clasificación Legal.'),(99,'IND-2025-0099','Índice de clasificación Operaciones.'),(100,'IND-2025-0100','Índice de clasificación Compras.');
/*!40000 ALTER TABLE `indices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,'Urgente','Tag para clasificar documentos relacionados con Recursos Humanos.','#0181CD'),(2,'Alta Prioridad','Tag para clasificar documentos relacionados con Calidad.','#03039A'),(3,'Baja Prioridad','Tag para clasificar documentos relacionados con Calidad.','#048567'),(4,'Finanzas','Tag para clasificar documentos relacionados con Operaciones.','#060734'),(5,'Legal','Tag para clasificar documentos relacionados con Soporte.','#078901'),(6,'Proveedor','Tag para clasificar documentos relacionados con Tecnología.','#090ACE'),(7,'Cliente','Tag para clasificar documentos relacionados con Soporte.','#0A8C9B'),(8,'Confidencial','Tag para clasificar documentos relacionados con Tecnología.','#0C0E68'),(9,'Revisión','Tag para clasificar documentos relacionados con Logística.','#0D9035'),(10,'Aprobado','Tag para clasificar documentos relacionados con Recursos Humanos.','#0F1202'),(11,'Pendiente','Tag para clasificar documentos relacionados con Finanzas.','#1093CF'),(12,'Pagado','Tag para clasificar documentos relacionados con Calidad.','#12159C'),(13,'Por Pagar','Tag para clasificar documentos relacionados con Comercial.','#139769'),(14,'Facturación','Tag para clasificar documentos relacionados con Legal.','#151936'),(15,'Contrato','Tag para clasificar documentos relacionados con Compras.','#169B03'),(16,'Entrega','Tag para clasificar documentos relacionados con Legal.','#181CD0'),(17,'Compras','Tag para clasificar documentos relacionados con Finanzas.','#199E9D'),(18,'Ventas','Tag para clasificar documentos relacionados con Finanzas.','#1B206A'),(19,'Soporte','Tag para clasificar documentos relacionados con Tecnología.','#1CA237'),(20,'Operaciones','Tag para clasificar documentos relacionados con Soporte.','#1E2404'),(21,'Auditoría','Tag para clasificar documentos relacionados con Legal.','#1FA5D1'),(22,'RRHH','Tag para clasificar documentos relacionados con Tecnología.','#21279E'),(23,'Sistemas','Tag para clasificar documentos relacionados con Tecnología.','#22A96B'),(24,'Logística','Tag para clasificar documentos relacionados con Soporte.','#242B38'),(25,'Impuestos','Tag para clasificar documentos relacionados con Comercial.','#25AD05'),(26,'Propuesta','Tag para clasificar documentos relacionados con Calidad.','#272ED2'),(27,'Licencia','Tag para clasificar documentos relacionados con Operaciones.','#28B09F'),(28,'Seguridad','Tag para clasificar documentos relacionados con Calidad.','#2A326C'),(29,'Calidad','Tag para clasificar documentos relacionados con Compras.','#2BB439'),(30,'Garantía','Tag para clasificar documentos relacionados con Legal.','#2D3606'),(31,'SLA','Tag para clasificar documentos relacionados con Calidad.','#2EB7D3'),(32,'Penalidades','Tag para clasificar documentos relacionados con Operaciones.','#3039A0'),(33,'Viajes','Tag para clasificar documentos relacionados con Logística.','#31BB6D'),(34,'Reembolso','Tag para clasificar documentos relacionados con Legal.','#333D3A'),(35,'Inventario','Tag para clasificar documentos relacionados con Operaciones.','#34BF07'),(36,'Producción','Tag para clasificar documentos relacionados con Tecnología.','#3640D4'),(37,'Marketing','Tag para clasificar documentos relacionados con Finanzas.','#37C2A1'),(38,'Publicidad','Tag para clasificar documentos relacionados con Comercial.','#39446E'),(39,'Campaña','Tag para clasificar documentos relacionados con Compras.','#3AC63B'),(40,'Estrategia','Tag para clasificar documentos relacionados con Operaciones.','#3C4808'),(41,'KPIs','Tag para clasificar documentos relacionados con Calidad.','#3DC9D5'),(42,'Presupuesto','Tag para clasificar documentos relacionados con Finanzas.','#3F4BA2'),(43,'Tesorería','Tag para clasificar documentos relacionados con Calidad.','#40CD6F'),(44,'Cartera','Tag para clasificar documentos relacionados con Legal.','#424F3C'),(45,'Cobranza','Tag para clasificar documentos relacionados con Operaciones.','#43D109'),(46,'Caja','Tag para clasificar documentos relacionados con Calidad.','#4552D6'),(47,'Conciliación','Tag para clasificar documentos relacionados con Soporte.','#46D4A3'),(48,'Bancario','Tag para clasificar documentos relacionados con Recursos Humanos.','#485670'),(49,'Proyección','Tag para clasificar documentos relacionados con Finanzas.','#49D83D'),(50,'Planeación','Tag para clasificar documentos relacionados con Logística.','#4B5A0A'),(51,'Etiqueta 51','Tag para clasificar documentos relacionados con Finanzas.','#4CDBD7'),(52,'Etiqueta 52','Tag para clasificar documentos relacionados con Calidad.','#4E5DA4'),(53,'Etiqueta 53','Tag para clasificar documentos relacionados con Calidad.','#4FDF71'),(54,'Etiqueta 54','Tag para clasificar documentos relacionados con Compras.','#51613E'),(55,'Etiqueta 55','Tag para clasificar documentos relacionados con Soporte.','#52E30B'),(56,'Etiqueta 56','Tag para clasificar documentos relacionados con Logística.','#5464D8'),(57,'Etiqueta 57','Tag para clasificar documentos relacionados con Comercial.','#55E6A5'),(58,'Etiqueta 58','Tag para clasificar documentos relacionados con Compras.','#576872'),(59,'Etiqueta 59','Tag para clasificar documentos relacionados con Legal.','#58EA3F'),(60,'Etiqueta 60','Tag para clasificar documentos relacionados con Logística.','#5A6C0C'),(61,'Etiqueta 61','Tag para clasificar documentos relacionados con Operaciones.','#5BEDD9'),(62,'Etiqueta 62','Tag para clasificar documentos relacionados con Recursos Humanos.','#5D6FA6'),(63,'Etiqueta 63','Tag para clasificar documentos relacionados con Compras.','#5EF173'),(64,'Etiqueta 64','Tag para clasificar documentos relacionados con Recursos Humanos.','#607340'),(65,'Etiqueta 65','Tag para clasificar documentos relacionados con Soporte.','#61F50D'),(66,'Etiqueta 66','Tag para clasificar documentos relacionados con Legal.','#6376DA'),(67,'Etiqueta 67','Tag para clasificar documentos relacionados con Legal.','#64F8A7'),(68,'Etiqueta 68','Tag para clasificar documentos relacionados con Comercial.','#667A74'),(69,'Etiqueta 69','Tag para clasificar documentos relacionados con Legal.','#67FC41'),(70,'Etiqueta 70','Tag para clasificar documentos relacionados con Calidad.','#697E0E'),(71,'Etiqueta 71','Tag para clasificar documentos relacionados con Finanzas.','#6AFFDB'),(72,'Etiqueta 72','Tag para clasificar documentos relacionados con Finanzas.','#6C81A8'),(73,'Etiqueta 73','Tag para clasificar documentos relacionados con Comercial.','#6E0375'),(74,'Etiqueta 74','Tag para clasificar documentos relacionados con Calidad.','#6F8542'),(75,'Etiqueta 75','Tag para clasificar documentos relacionados con Finanzas.','#71070F'),(76,'Etiqueta 76','Tag para clasificar documentos relacionados con Operaciones.','#7288DC'),(77,'Etiqueta 77','Tag para clasificar documentos relacionados con Calidad.','#740AA9'),(78,'Etiqueta 78','Tag para clasificar documentos relacionados con Soporte.','#758C76'),(79,'Etiqueta 79','Tag para clasificar documentos relacionados con Tecnología.','#770E43'),(80,'Etiqueta 80','Tag para clasificar documentos relacionados con Recursos Humanos.','#789010'),(81,'Etiqueta 81','Tag para clasificar documentos relacionados con Calidad.','#7A11DD'),(82,'Etiqueta 82','Tag para clasificar documentos relacionados con Recursos Humanos.','#7B93AA'),(83,'Etiqueta 83','Tag para clasificar documentos relacionados con Operaciones.','#7D1577'),(84,'Etiqueta 84','Tag para clasificar documentos relacionados con Tecnología.','#7E9744'),(85,'Etiqueta 85','Tag para clasificar documentos relacionados con Logística.','#801911'),(86,'Etiqueta 86','Tag para clasificar documentos relacionados con Comercial.','#819ADE'),(87,'Etiqueta 87','Tag para clasificar documentos relacionados con Calidad.','#831CAB'),(88,'Etiqueta 88','Tag para clasificar documentos relacionados con Comercial.','#849E78'),(89,'Etiqueta 89','Tag para clasificar documentos relacionados con Legal.','#862045'),(90,'Etiqueta 90','Tag para clasificar documentos relacionados con Recursos Humanos.','#87A212'),(91,'Etiqueta 91','Tag para clasificar documentos relacionados con Recursos Humanos.','#8923DF'),(92,'Etiqueta 92','Tag para clasificar documentos relacionados con Legal.','#8AA5AC'),(93,'Etiqueta 93','Tag para clasificar documentos relacionados con Logística.','#8C2779'),(94,'Etiqueta 94','Tag para clasificar documentos relacionados con Compras.','#8DA946'),(95,'Etiqueta 95','Tag para clasificar documentos relacionados con Soporte.','#8F2B13'),(96,'Etiqueta 96','Tag para clasificar documentos relacionados con Calidad.','#90ACE0'),(97,'Etiqueta 97','Tag para clasificar documentos relacionados con Recursos Humanos.','#922EAD'),(98,'Etiqueta 98','Tag para clasificar documentos relacionados con Soporte.','#93B07A'),(99,'Etiqueta 99','Tag para clasificar documentos relacionados con Recursos Humanos.','#953247'),(100,'Etiqueta 100','Tag para clasificar documentos relacionados con Compras.','#96B414');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `versions`
--

DROP TABLE IF EXISTS `versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `versions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `document_id` int NOT NULL,
  `version_number` int NOT NULL,
  `file_uri` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `document_id` (`document_id`),
  CONSTRAINT `versions_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `versions`
--

LOCK TABLES `versions` WRITE;
/*!40000 ALTER TABLE `versions` DISABLE KEYS */;
INSERT INTO `versions` VALUES (1,1,1,'s3://repo-documental/001/1_v1.pdf','Versión inicial subida por Juan Cortez.','2025-09-01 10:01:00'),(2,2,1,'s3://repo-documental/002/2_v1.pdf','Versión inicial subida por Valentina Figueroa.','2025-09-01 10:02:00'),(3,3,1,'s3://repo-documental/003/3_v1.pdf','Versión inicial subida por Daniela López.','2025-09-01 10:03:00'),(4,4,1,'s3://repo-documental/004/4_v1.pdf','Versión inicial subida por Valentina Castro.','2025-09-01 10:04:00'),(5,5,1,'s3://repo-documental/005/5_v1.pdf','Versión inicial subida por Alejandro Valencia.','2025-09-01 10:05:00'),(6,6,1,'s3://repo-documental/006/6_v1.pdf','Versión inicial subida por Hernán Jiménez.','2025-09-01 10:06:00'),(7,7,1,'s3://repo-documental/007/7_v1.pdf','Versión inicial subida por Ricardo González.','2025-09-01 10:07:00'),(8,8,1,'s3://repo-documental/008/8_v1.pdf','Versión inicial subida por Valentina Pérez.','2025-09-01 10:08:00'),(9,9,1,'s3://repo-documental/009/9_v1.pdf','Versión inicial subida por Juliana Cárdenas.','2025-09-01 10:09:00'),(10,10,1,'s3://repo-documental/010/10_v1.pdf','Versión inicial subida por Alejandro Torres.','2025-09-01 10:10:00'),(11,11,1,'s3://repo-documental/011/11_v1.pdf','Versión inicial subida por Natalia Navarro.','2025-09-01 10:11:00'),(12,12,1,'s3://repo-documental/012/12_v1.pdf','Versión inicial subida por Gabriela Reyes.','2025-09-01 10:12:00'),(13,13,1,'s3://repo-documental/013/13_v1.pdf','Versión inicial subida por Manuel Herrera.','2025-09-01 10:13:00'),(14,14,1,'s3://repo-documental/014/14_v1.pdf','Versión inicial subida por Santiago Rojas.','2025-09-01 10:14:00'),(15,15,1,'s3://repo-documental/015/15_v1.pdf','Versión inicial subida por Hernán Ibarra.','2025-09-01 10:15:00'),(16,16,1,'s3://repo-documental/016/16_v1.pdf','Versión inicial subida por Miguel Torres.','2025-09-01 10:16:00'),(17,17,1,'s3://repo-documental/017/17_v1.pdf','Versión inicial subida por Diego Cortez.','2025-09-01 10:17:00'),(18,18,1,'s3://repo-documental/018/18_v1.pdf','Versión inicial subida por Paula Figueroa.','2025-09-01 10:18:00'),(19,19,1,'s3://repo-documental/019/19_v1.pdf','Versión inicial subida por Gabriela Martínez.','2025-09-01 10:19:00'),(20,20,1,'s3://repo-documental/020/20_v1.pdf','Versión inicial subida por Andrés Valencia.','2025-09-01 10:20:00'),(21,21,1,'s3://repo-documental/021/21_v1.pdf','Versión inicial subida por Santiago Ramírez.','2025-09-01 10:21:00'),(22,22,1,'s3://repo-documental/022/22_v1.pdf','Versión inicial subida por Manuel Jiménez.','2025-09-01 10:22:00'),(23,23,1,'s3://repo-documental/023/23_v1.pdf','Versión inicial subida por Miguel Mendoza.','2025-09-01 10:23:00'),(24,24,1,'s3://repo-documental/024/24_v1.pdf','Versión inicial subida por Diana Morales.','2025-09-01 10:24:00'),(25,25,1,'s3://repo-documental/025/25_v1.pdf','Versión inicial subida por Diego García.','2025-09-01 10:25:00'),(26,26,1,'s3://repo-documental/026/26_v1.pdf','Versión inicial subida por Daniela Cortez.','2025-09-01 10:26:00'),(27,27,1,'s3://repo-documental/027/27_v1.pdf','Versión inicial subida por Diego Pérez.','2025-09-01 10:27:00'),(28,28,1,'s3://repo-documental/028/28_v1.pdf','Versión inicial subida por Daniela Sánchez.','2025-09-01 10:28:00'),(29,29,1,'s3://repo-documental/029/29_v1.pdf','Versión inicial subida por Camila Navarro.','2025-09-01 10:29:00'),(30,30,1,'s3://repo-documental/030/30_v1.pdf','Versión inicial subida por Andrés Vargas.','2025-09-01 10:30:00'),(31,31,1,'s3://repo-documental/031/31_v1.pdf','Versión inicial subida por Andrés Valencia.','2025-09-01 10:31:00'),(32,32,1,'s3://repo-documental/032/32_v1.pdf','Versión inicial subida por Natalia Guerrero.','2025-09-01 10:32:00'),(33,33,1,'s3://repo-documental/033/33_v1.pdf','Versión inicial subida por Sebastián Torres.','2025-09-01 10:33:00'),(34,34,1,'s3://repo-documental/034/34_v1.pdf','Versión inicial subida por Carolina García.','2025-09-01 10:34:00'),(35,35,1,'s3://repo-documental/035/35_v1.pdf','Versión inicial subida por Pedro Sánchez.','2025-09-01 10:35:00'),(36,36,1,'s3://repo-documental/036/36_v1.pdf','Versión inicial subida por Luis Ramírez.','2025-09-01 10:36:00'),(37,37,1,'s3://repo-documental/037/37_v1.pdf','Versión inicial subida por Juliana Rojas.','2025-09-01 10:37:00'),(38,38,1,'s3://repo-documental/038/38_v1.pdf','Versión inicial subida por Daniela Reyes.','2025-09-01 10:38:00'),(39,39,1,'s3://repo-documental/039/39_v1.pdf','Versión inicial subida por Manuel Ramírez.','2025-09-01 10:39:00'),(40,40,1,'s3://repo-documental/040/40_v1.pdf','Versión inicial subida por Ricardo Herrera.','2025-09-01 10:40:00'),(41,41,1,'s3://repo-documental/041/41_v1.pdf','Versión inicial subida por Alejandro Guerrero.','2025-09-01 10:41:00'),(42,42,1,'s3://repo-documental/042/42_v1.pdf','Versión inicial subida por Daniela Jiménez.','2025-09-01 10:42:00'),(43,43,1,'s3://repo-documental/043/43_v1.pdf','Versión inicial subida por Isabela García.','2025-09-01 10:43:00'),(44,44,1,'s3://repo-documental/044/44_v1.pdf','Versión inicial subida por Luis Flores.','2025-09-01 10:44:00'),(45,45,1,'s3://repo-documental/045/45_v1.pdf','Versión inicial subida por Paula Morales.','2025-09-01 10:45:00'),(46,46,1,'s3://repo-documental/046/46_v1.pdf','Versión inicial subida por Ricardo Ramírez.','2025-09-01 10:46:00'),(47,47,1,'s3://repo-documental/047/47_v1.pdf','Versión inicial subida por Sofía Ortega.','2025-09-01 10:47:00'),(48,48,1,'s3://repo-documental/048/48_v1.pdf','Versión inicial subida por Miguel Castro.','2025-09-01 10:48:00'),(49,49,1,'s3://repo-documental/049/49_v1.pdf','Versión inicial subida por Daniela Reyes.','2025-09-01 10:49:00'),(50,50,1,'s3://repo-documental/050/50_v1.pdf','Versión inicial subida por Pedro Castro.','2025-09-01 10:50:00'),(51,51,1,'s3://repo-documental/051/51_v1.pdf','Versión inicial subida por Valentina Ibarra.','2025-09-01 10:51:00'),(52,52,1,'s3://repo-documental/052/52_v1.pdf','Versión inicial subida por Carolina Vargas.','2025-09-01 10:52:00'),(53,53,1,'s3://repo-documental/053/53_v1.pdf','Versión inicial subida por Camila Guerrero.','2025-09-01 10:53:00'),(54,54,1,'s3://repo-documental/054/54_v1.pdf','Versión inicial subida por Santiago Torres.','2025-09-01 10:54:00'),(55,55,1,'s3://repo-documental/055/55_v1.pdf','Versión inicial subida por Sofía Torres.','2025-09-01 10:55:00'),(56,56,1,'s3://repo-documental/056/56_v1.pdf','Versión inicial subida por Paula López.','2025-09-01 10:56:00'),(57,57,1,'s3://repo-documental/057/57_v1.pdf','Versión inicial subida por Juliana Sánchez.','2025-09-01 10:57:00'),(58,58,1,'s3://repo-documental/058/58_v1.pdf','Versión inicial subida por Diego López.','2025-09-01 10:58:00'),(59,59,1,'s3://repo-documental/059/59_v1.pdf','Versión inicial subida por Juliana Reyes.','2025-09-01 10:59:00'),(60,60,1,'s3://repo-documental/060/60_v1.pdf','Versión inicial subida por Manuel Guerrero.','2025-09-01 11:00:00'),(61,61,1,'s3://repo-documental/061/61_v1.pdf','Versión inicial subida por Laura Sánchez.','2025-09-01 11:01:00'),(62,62,1,'s3://repo-documental/062/62_v1.pdf','Versión inicial subida por Jorge Ibarra.','2025-09-01 11:02:00'),(63,63,1,'s3://repo-documental/063/63_v1.pdf','Versión inicial subida por Daniela Torres.','2025-09-01 11:03:00'),(64,64,1,'s3://repo-documental/064/64_v1.pdf','Versión inicial subida por Juliana Cruz.','2025-09-01 11:04:00'),(65,65,1,'s3://repo-documental/065/65_v1.pdf','Versión inicial subida por Manuel Cárdenas.','2025-09-01 11:05:00'),(66,66,1,'s3://repo-documental/066/66_v1.pdf','Versión inicial subida por Natalia Flores.','2025-09-01 11:06:00'),(67,67,1,'s3://repo-documental/067/67_v1.pdf','Versión inicial subida por Ana Figueroa.','2025-09-01 11:07:00'),(68,68,1,'s3://repo-documental/068/68_v1.pdf','Versión inicial subida por Jorge Flores.','2025-09-01 11:08:00'),(69,69,1,'s3://repo-documental/069/69_v1.pdf','Versión inicial subida por Paula Castro.','2025-09-01 11:09:00'),(70,70,1,'s3://repo-documental/070/70_v1.pdf','Versión inicial subida por Laura Flores.','2025-09-01 11:10:00'),(71,71,1,'s3://repo-documental/071/71_v1.pdf','Versión inicial subida por Juan Guerrero.','2025-09-01 11:11:00'),(72,72,1,'s3://repo-documental/072/72_v1.pdf','Versión inicial subida por Carolina González.','2025-09-01 11:12:00'),(73,73,1,'s3://repo-documental/073/73_v1.pdf','Versión inicial subida por Andrés Rodríguez.','2025-09-01 11:13:00'),(74,74,1,'s3://repo-documental/074/74_v1.pdf','Versión inicial subida por María Reyes.','2025-09-01 11:14:00'),(75,75,1,'s3://repo-documental/075/75_v1.pdf','Versión inicial subida por Sofía Guerrero.','2025-09-01 11:15:00'),(76,76,1,'s3://repo-documental/076/76_v1.pdf','Versión inicial subida por Carlos Salazar.','2025-09-01 11:16:00'),(77,77,1,'s3://repo-documental/077/77_v1.pdf','Versión inicial subida por Lucía Chávez.','2025-09-01 11:17:00'),(78,78,1,'s3://repo-documental/078/78_v1.pdf','Versión inicial subida por Daniela López.','2025-09-01 11:18:00'),(79,79,1,'s3://repo-documental/079/79_v1.pdf','Versión inicial subida por Lucía García.','2025-09-01 11:19:00'),(80,80,1,'s3://repo-documental/080/80_v1.pdf','Versión inicial subida por Miguel Flores.','2025-09-01 11:20:00'),(81,81,1,'s3://repo-documental/081/81_v1.pdf','Versión inicial subida por Daniela Herrera.','2025-09-01 11:21:00'),(82,82,1,'s3://repo-documental/082/82_v1.pdf','Versión inicial subida por Santiago Vargas.','2025-09-01 11:22:00'),(83,83,1,'s3://repo-documental/083/83_v1.pdf','Versión inicial subida por Laura Rodríguez.','2025-09-01 11:23:00'),(84,84,1,'s3://repo-documental/084/84_v1.pdf','Versión inicial subida por Andrés Cortez.','2025-09-01 11:24:00'),(85,85,1,'s3://repo-documental/085/85_v1.pdf','Versión inicial subida por Daniela López.','2025-09-01 11:25:00'),(86,86,1,'s3://repo-documental/086/86_v1.pdf','Versión inicial subida por Hernán Martínez.','2025-09-01 11:26:00'),(87,87,1,'s3://repo-documental/087/87_v1.pdf','Versión inicial subida por Felipe Herrera.','2025-09-01 11:27:00'),(88,88,1,'s3://repo-documental/088/88_v1.pdf','Versión inicial subida por Luis Cruz.','2025-09-01 11:28:00'),(89,89,1,'s3://repo-documental/089/89_v1.pdf','Versión inicial subida por Alejandro Ortega.','2025-09-01 11:29:00'),(90,90,1,'s3://repo-documental/090/90_v1.pdf','Versión inicial subida por María González.','2025-09-01 11:30:00'),(91,91,1,'s3://repo-documental/091/91_v1.pdf','Versión inicial subida por Carlos Navarro.','2025-09-01 11:31:00'),(92,92,1,'s3://repo-documental/092/92_v1.pdf','Versión inicial subida por Miguel Flores.','2025-09-01 11:32:00'),(93,93,1,'s3://repo-documental/093/93_v1.pdf','Versión inicial subida por Luis Ramírez.','2025-09-01 11:33:00'),(94,94,1,'s3://repo-documental/094/94_v1.pdf','Versión inicial subida por Ana Reyes.','2025-09-01 11:34:00'),(95,95,1,'s3://repo-documental/095/95_v1.pdf','Versión inicial subida por Manuel Rojas.','2025-09-01 11:35:00'),(96,96,1,'s3://repo-documental/096/96_v1.pdf','Versión inicial subida por Natalia Mendoza.','2025-09-01 11:36:00'),(97,97,1,'s3://repo-documental/097/97_v1.pdf','Versión inicial subida por Isabela Mendoza.','2025-09-01 11:37:00'),(98,98,1,'s3://repo-documental/098/98_v1.pdf','Versión inicial subida por Paula Chávez.','2025-09-01 11:38:00'),(99,99,1,'s3://repo-documental/099/99_v1.pdf','Versión inicial subida por Pedro Morales.','2025-09-01 11:39:00'),(100,100,1,'s3://repo-documental/100/100_v1.pdf','Versión inicial subida por Santiago Suárez.','2025-09-01 11:40:00');
/*!40000 ALTER TABLE `versions` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ai_versions_audit` AFTER INSERT ON `versions` FOR EACH ROW BEGIN
  SET @from_versions_trigger = 1;
  INSERT INTO `versions_audit` (`versions_pk`, `action_versions`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'version_number', NEW.`version_number`,
      'file_uri', NEW.`file_uri`,
      'notes', NEW.`notes`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_versions_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `au_versions_audit` AFTER UPDATE ON `versions` FOR EACH ROW BEGIN
  SET @from_versions_trigger = 1;
  INSERT INTO `versions_audit` (`versions_pk`, `action_versions`, `before_data`, `after_data`)
  VALUES (
    CAST(NEW.`id` AS CHAR),
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'version_number', OLD.`version_number`,
      'file_uri', OLD.`file_uri`,
      'notes', OLD.`notes`,
      'created_at', OLD.`created_at`
    ),
    JSON_OBJECT(
      'id', NEW.`id`,
      'document_id', NEW.`document_id`,
      'version_number', NEW.`version_number`,
      'file_uri', NEW.`file_uri`,
      'notes', NEW.`notes`,
      'created_at', NEW.`created_at`
    )
  );
  SET @from_versions_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `ad_versions_audit` AFTER DELETE ON `versions` FOR EACH ROW BEGIN
  SET @from_versions_trigger = 1;
  INSERT INTO `versions_audit` (`versions_pk`, `action_versions`, `before_data`, `after_data`)
  VALUES (
    CAST(OLD.`id` AS CHAR),
    'DELETE',
    JSON_OBJECT(
      'id', OLD.`id`,
      'document_id', OLD.`document_id`,
      'version_number', OLD.`version_number`,
      'file_uri', OLD.`file_uri`,
      'notes', OLD.`notes`,
      'created_at', OLD.`created_at`
    ),
    NULL
  );
  SET @from_versions_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `versions_audit`
--

DROP TABLE IF EXISTS `versions_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `versions_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `versions_pk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_versions` enum('UPDATE','DELETE','INSERT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSERT',
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `versions_audit`
--

LOCK TABLES `versions_audit` WRITE;
/*!40000 ALTER TABLE `versions_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `versions_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bii_versions_audit_guard_insert` BEFORE INSERT ON `versions_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_versions_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en versions_audit solo permitido desde triggers de versions.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `biu_versions_audit_block_update` BEFORE UPDATE ON `versions_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'versions_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`%`*/ /*!50003 TRIGGER `bid_versions_audit_block_delete` BEFORE DELETE ON `versions_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'versions_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'Gestion_Documental_Mysq'
--

--
-- Dumping routines for database 'Gestion_Documental_Mysq'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_buscar_documentos_por_texto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_buscar_documentos_por_texto`(IN p_patron VARCHAR(200))
BEGIN
  SELECT
      d.id,
      d.title,
      d.description
  FROM documents AS d
  WHERE d.title       LIKE CONCAT('%', p_patron, '%')
     OR d.description LIKE CONCAT('%', p_patron, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documentos_por_etiqueta` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_documentos_por_etiqueta`(IN p_tag VARCHAR(100))
BEGIN
  SELECT
      d.id,
      d.title,
      t.name AS tag
  FROM documents AS d
  INNER JOIN documents_tags AS dtg  ON dtg.document_id = d.id
  INNER JOIN tags           AS t    ON t.id = dtg.tag_id
  WHERE t.name LIKE CONCAT('%', p_tag, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documentos_por_tipo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_documentos_por_tipo`(IN p_tipo VARCHAR(150))
BEGIN
  SELECT
      d.id,
      d.title,
      dt.name       AS tipo,
      af.name       AS flujo_aprobacion
  FROM documents AS d
  INNER JOIN document_types AS dt
          ON d.document_type_id = dt.id
  LEFT JOIN approval_flows AS af
         ON d.approval_flow_id = af.id
  WHERE dt.name = p_tipo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documentos_por_tipo_implicito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_documentos_por_tipo_implicito`(IN p_tipo VARCHAR(150))
BEGIN
  SELECT
      d.id,
      d.title,
      dt.name AS tipo
  FROM documents d, document_types dt
  WHERE d.document_type_id = dt.id
    AND dt.name = p_tipo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_documentos_por_tipo_y_texto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_documentos_por_tipo_y_texto`(IN p_tipo VARCHAR(150), IN p_patron VARCHAR(200))
BEGIN
  SELECT
      d.id,
      d.title,
      dt.name AS tipo
  FROM documents d
  INNER JOIN document_types dt ON dt.id = d.document_type_id
  WHERE dt.name = p_tipo
    AND d.title LIKE CONCAT('%', p_patron, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_indices_por_documento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_indices_por_documento`(IN p_document_id INT)
BEGIN
  SELECT
      d.id         AS document_id,
      d.title      AS documento,
      i.name       AS indice,
      di.value     AS valor
  FROM documents AS d
  INNER JOIN documents_indices AS di ON di.document_id = d.id
  INNER JOIN indices           AS i  ON i.id = di.index_id
  WHERE d.id = p_document_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_indices_por_documento_implicito` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_indices_por_documento_implicito`(IN p_document_id INT)
BEGIN
  SELECT
      d.id         AS document_id,
      d.title      AS documento,
      i.name       AS indice,
      di.value     AS valor
  FROM documents d, documents_indices di, indices i
  WHERE d.id = di.document_id
    AND i.id = di.index_id
    AND d.id = p_document_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pasos_aprobacion_por_rango` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_pasos_aprobacion_por_rango`(IN p_min INT, IN p_max INT)
BEGIN
  SELECT
      s.id,
      s.document_id,
      s.step_order,
      s.approver,
      s.status
  FROM approval_steps AS s
  WHERE s.step_order BETWEEN p_min AND p_max;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_versiones_por_rango_fechas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `sp_versiones_por_rango_fechas`(IN p_ini DATETIME, IN p_fin DATETIME)
BEGIN
  SELECT
      d.id           AS document_id,
      d.title        AS documento,
      v.version_number,
      v.created_at
  FROM versions AS v
  INNER JOIN documents AS d ON d.id = v.document_id
  WHERE v.created_at BETWEEN p_ini AND p_fin;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-15 12:17:29
