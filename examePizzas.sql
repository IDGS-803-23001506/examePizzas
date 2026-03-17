-- MySQL dump 10.13  Distrib 8.0.37, for Win64 (x86_64)
--
-- Host: localhost    Database: proyectoPizzas
-- ------------------------------------------------------
-- Server version	8.0.37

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
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (2,'Brayan Miguel Angel','Uni Leon','4727375968'),(3,'Brayan Miguel Angel','Uni Leon','4727375968'),(4,'Brayan Miguel Angel','Uni Leon','4775643221'),(5,'Jose','Blvd. Aeropuerto','47273735968'),(6,'Angel','Guanajuato','4723234321'),(7,'Brayan Miguel Angel','Uni Leon','4727375968'),(8,'Brayan Miguel Angel','Blvd. Aeropuerto','4727375968'),(9,'Mario Juarez','Calle 5 de Mayo 10','4771234567'),(10,'Juan Ramirez','Av. Juarez 23','4779876543'),(11,'Ana Lopez','Blvd. Independencia 5','4772345678'),(12,'Pedro Martinez','Calle Hidalgo 44','4773456789'),(13,'Laura Sanchez','Av. Morelos 12','4774567890'),(14,'Carlos Torres','Calle Reforma 8','4775678901'),(15,'Sofia Hernandez','Av. Insurgentes 30','4776789012'),(16,'Diego Flores','Calle Madero 15','4777890123'),(17,'Valeria Gomez','Blvd. Torres 7','4778901234'),(18,'Luis Perez','Calle Allende 20','4779012345'),(19,'Brayan Miguel Angel','Blvd. Aeropuerto','47273735968');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_pizza` int NOT NULL,
  `cantidad` int NOT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_pizza` (`id_pizza`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_pizza`) REFERENCES `pizzas` (`id_pizza`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (2,3,2,1,50.00),(3,3,3,1,50.00),(4,3,4,1,50.00),(5,4,5,1,60.00),(6,5,6,3,270.00),(7,5,7,1,130.00),(8,6,8,1,90.00),(9,7,9,1,50.00),(10,7,10,1,50.00),(11,7,11,1,50.00),(12,8,12,2,280.00),(13,8,13,1,80.00),(15,2,2,1,130.00),(16,3,3,2,160.00),(17,4,4,2,280.00),(18,5,5,3,120.00),(19,6,6,4,360.00),(20,7,7,2,280.00),(21,8,8,2,100.00),(23,10,10,3,360.00),(24,11,11,2,120.00),(25,12,12,2,260.00),(26,13,13,2,200.00),(27,14,14,3,150.00),(28,15,15,2,260.00),(29,24,29,1,50.00),(30,24,30,1,50.00),(31,24,31,1,50.00),(32,24,32,4,240.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `fecha` date DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (2,2,'2026-03-16',50.00),(3,3,'2026-03-16',150.00),(4,4,'2026-03-16',60.00),(5,5,'2026-03-16',400.00),(6,6,'2026-03-16',90.00),(7,7,'2026-03-17',150.00),(8,8,'2026-03-17',360.00),(10,2,'2026-03-03',250.00),(11,3,'2026-03-04',400.00),(12,4,'2026-03-05',300.00),(13,5,'2026-03-06',180.00),(14,6,'2026-03-07',720.00),(15,7,'2026-03-09',450.00),(16,8,'2026-03-10',200.00),(17,9,'2026-03-11',380.00),(18,10,'2026-03-12',620.00),(20,2,'2026-03-14',500.00),(21,3,'2026-02-10',280.00),(22,4,'2026-02-14',350.00),(23,5,'2026-01-20',420.00),(24,19,'2026-03-17',390.00);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pizzas`
--

DROP TABLE IF EXISTS `pizzas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pizzas` (
  `id_pizza` int NOT NULL AUTO_INCREMENT,
  `tamano` varchar(20) DEFAULT NULL,
  `ingredientes` varchar(200) DEFAULT NULL,
  `precio` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`id_pizza`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pizzas`
--

LOCK TABLES `pizzas` WRITE;
/*!40000 ALTER TABLE `pizzas` DISABLE KEYS */;
INSERT INTO `pizzas` VALUES (1,'Chica','Pina',50.00),(2,'Chica','Pina',50.00),(3,'Chica','Champinones',50.00),(4,'Chica','Jamon',50.00),(5,'Chica','Jamon, Pina',60.00),(6,'Mediana','Pina',270.00),(7,'Grande','Champinones',130.00),(8,'Mediana','Pina',90.00),(9,'Chica','Champinones',50.00),(10,'Chica','Pina',50.00),(11,'Chica','Jamon',50.00),(12,'Grande','Jamon, Pina',280.00),(13,'Mediana','Sin extras',80.00),(14,'Chica','Jamon, Pina',50.00),(15,'Grande','Champinones',130.00),(16,'Mediana','Sin extras',80.00),(17,'Grande','Jamon, Champinones',140.00),(18,'Chica','Sin extras',40.00),(19,'Mediana','Pina',90.00),(20,'Grande','Jamon, Pina',140.00),(21,'Chica','Champinones',50.00),(22,'Mediana','Jamon',90.00),(23,'Grande','Sin extras',120.00),(24,'Chica','Pina, Champinones',60.00),(25,'Grande','Jamon',130.00),(26,'Mediana','Champinones, Pina',100.00),(27,'Chica','Jamon',50.00),(28,'Grande','Pina',130.00),(29,'Chica','Pina',50.00),(30,'Chica','Jamon',50.00),(31,'Chica','Champinones',50.00),(32,'Chica','Jamon, Pina',240.00);
/*!40000 ALTER TABLE `pizzas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-17 15:34:12
