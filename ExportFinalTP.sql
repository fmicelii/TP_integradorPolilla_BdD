-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: tpfinal_micelitabuada
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.24.04.2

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
-- Table structure for table `alerta_stock`
--

DROP TABLE IF EXISTS `alerta_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alerta_stock` (
  `idAlerta` int NOT NULL AUTO_INCREMENT,
  `idIngrediente` int NOT NULL,
  `fechaAlerta` datetime DEFAULT NULL,
  `mensaje` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`idAlerta`),
  KEY `idIngrediente` (`idIngrediente`),
  CONSTRAINT `Alerta_Stock_ibfk_1` FOREIGN KEY (`idIngrediente`) REFERENCES `ingredientes` (`idIngrediente`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alerta_stock`
--

LOCK TABLES `alerta_stock` WRITE;
/*!40000 ALTER TABLE `alerta_stock` DISABLE KEYS */;
INSERT INTO `alerta_stock` VALUES (1,2,'2025-10-24 11:27:27','Stock bajo: Carne vacuna (25 unidades restantes, mínimo 30)'),(2,3,'2025-10-24 11:27:27','Stock bajo: Queso cheddar (10 unidades restantes, mínimo 15)'),(3,7,'2025-10-24 11:27:27','Stock bajo: Pollo grillado (8 unidades restantes, mínimo 10)');
/*!40000 ALTER TABLE `alerta_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `idCategoria` int NOT NULL AUTO_INCREMENT,
  `nombreCategoria` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idCategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Pizzas'),(2,'Bebidas'),(3,'Hamburguesas'),(4,'Postres');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combo`
--

DROP TABLE IF EXISTS `combo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combo` (
  `idCombo` int NOT NULL AUTO_INCREMENT,
  `idRestaurante` int NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` float DEFAULT '0',
  `disponible` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`idCombo`),
  KEY `fk_Combo_Restaurante_idx` (`idRestaurante`),
  CONSTRAINT `fk_Combo_Restaurante` FOREIGN KEY (`idRestaurante`) REFERENCES `restaurante` (`idRestaurante`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combo`
--

LOCK TABLES `combo` WRITE;
/*!40000 ALTER TABLE `combo` DISABLE KEYS */;
/*!40000 ALTER TABLE `combo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comboproducto`
--

DROP TABLE IF EXISTS `comboproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comboproducto` (
  `idComboProducto` int NOT NULL AUTO_INCREMENT,
  `idCombo` int NOT NULL,
  `idProducto` int NOT NULL,
  `cantidad` int DEFAULT '1',
  PRIMARY KEY (`idComboProducto`),
  KEY `fk_ComboProd_Combo_idx` (`idCombo`),
  KEY `fk_ComboProd_Producto_idx` (`idProducto`),
  CONSTRAINT `fk_ComboProd_Combo` FOREIGN KEY (`idCombo`) REFERENCES `combo` (`idCombo`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ComboProd_Producto` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comboproducto`
--

LOCK TABLES `comboproducto` WRITE;
/*!40000 ALTER TABLE `comboproducto` DISABLE KEYS */;
/*!40000 ALTER TABLE `comboproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detallepedido`
--

DROP TABLE IF EXISTS `detallepedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detallepedido` (
  `idDetalle` int NOT NULL AUTO_INCREMENT,
  `idPedido` int NOT NULL,
  `idProducto` int NOT NULL,
  `cantidad` int DEFAULT NULL,
  `subtotal` float DEFAULT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `idPedido` (`idPedido`),
  KEY `idProducto` (`idProducto`),
  CONSTRAINT `DetallePedido_ibfk_1` FOREIGN KEY (`idPedido`) REFERENCES `pedido` (`idPedido`),
  CONSTRAINT `DetallePedido_ibfk_2` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detallepedido`
--

LOCK TABLES `detallepedido` WRITE;
/*!40000 ALTER TABLE `detallepedido` DISABLE KEYS */;
INSERT INTO `detallepedido` VALUES (1,1,1,3,2500),(2,2,2,4,800),(3,3,3,1,3000),(4,4,4,2,1500),(5,4,28,1,1500),(6,3,25,2,5000),(7,15,1,2,5000),(8,15,2,1,800);
/*!40000 ALTER TABLE `detallepedido` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `verificarStock` BEFORE INSERT ON `detallepedido` FOR EACH ROW BEGIN
    DECLARE stock_actual INT;
	SELECT stock INTO stock_actual FROM producto WHERE idProducto = NEW.idProducto;
	IF stock_actual < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "Stock insuficiente";
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `ingredientes`
--

DROP TABLE IF EXISTS `ingredientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredientes` (
  `idIngrediente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `stockMinimo` int DEFAULT NULL,
  `precio` float DEFAULT NULL,
  `Producto_idProducto` int DEFAULT NULL,
  PRIMARY KEY (`idIngrediente`),
  KEY `Producto_idProducto` (`Producto_idProducto`),
  CONSTRAINT `Ingredientes_ibfk_1` FOREIGN KEY (`Producto_idProducto`) REFERENCES `producto` (`idProducto`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredientes`
--

LOCK TABLES `ingredientes` WRITE;
/*!40000 ALTER TABLE `ingredientes` DISABLE KEYS */;
INSERT INTO `ingredientes` VALUES (1,'Pan de hamburguesa',50,20,100,NULL),(2,'Carne vacuna',25,10,350,NULL),(3,'Queso cheddar',30,15,120,NULL),(4,'Lechuga',40,10,50,NULL),(5,'Tomate',35,10,80,NULL),(6,'Papas fritas',100,30,150,NULL),(7,'Pollo grillado',20,10,300,NULL),(8,'Pan de sándwich',45,15,90,NULL),(9,'Cebolla caramelizada',15,5,60,NULL),(10,'Bebida cola',60,25,200,NULL),(11,'Manteca',20,25,200,NULL);
/*!40000 ALTER TABLE `ingredientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `idPedido` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `idRestaurante` int NOT NULL,
  `fechaPedido` datetime DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('PENDIENTE','ENPREPARACION','ENCAMINO','ENTREGADO','CANCELADO') DEFAULT 'PENDIENTE',
  `total` float DEFAULT NULL,
  `metodoPago` enum('EFECTIVO','TARJETA','TRANSFERENCIA') DEFAULT NULL,
  `direccionEntrega` varchar(255) DEFAULT NULL,
  `fechaEntrega` datetime DEFAULT NULL,
  PRIMARY KEY (`idPedido`),
  KEY `idUsuario` (`idUsuario`),
  KEY `idRestaurante` (`idRestaurante`),
  CONSTRAINT `Pedido_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `Pedido_ibfk_2` FOREIGN KEY (`idRestaurante`) REFERENCES `restaurante` (`idRestaurante`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,1,1,'2025-10-20 12:30:01','PENDIENTE',3300,'TARJETA','Calle Falsa 123',NULL),(2,3,2,'2025-10-20 12:30:01','ENPREPARACION',4500,'EFECTIVO','Av. Central 456',NULL),(3,1,1,'2025-10-20 12:32:09','PENDIENTE',3300,'TARJETA','Calle Falsa 123',NULL),(4,3,2,'2025-10-20 12:32:09','ENPREPARACION',4500,'EFECTIVO','Av. Central 456',NULL),(5,1,1,'2025-10-21 14:03:15','CANCELADO',3300,'TARJETA','Calle Falsa 123',NULL),(6,3,2,'2025-10-21 14:03:15','CANCELADO',4500,'EFECTIVO','Av. Central 456',NULL),(7,1,1,'2025-10-21 14:03:22','CANCELADO',3300,'TARJETA','Calle Falsa 123',NULL),(8,3,2,'2025-10-21 14:03:22','CANCELADO',4500,'EFECTIVO','Av. Central 456',NULL),(15,1,1,'2025-10-10 12:00:00','ENPREPARACION',3300,'TARJETA','Calle Falsa 123','2025-10-10 12:45:00'),(16,2,1,'2025-10-10 13:20:00','ENPREPARACION',4200,'EFECTIVO','Av. Central 456','2025-10-10 14:10:00'),(17,3,1,'2025-10-10 19:30:00','ENTREGADO',2800,'TARJETA','Av. del Sol 789','2025-10-10 20:05:00'),(18,1,1,'2025-10-12 12:00:00','ENTREGADO',3300,'TARJETA','Calle Falsa 123','2025-10-12 12:45:00'),(19,2,2,'2025-10-11 13:20:00','ENTREGADO',4200,'EFECTIVO','Av. Central 456','2025-10-11 14:10:00'),(20,3,2,'2025-10-12 19:30:00','ENTREGADO',2800,'TARJETA','Av. del Sol 789','2025-10-12 20:05:00'),(21,4,2,'2025-10-13 18:00:00','ENTREGADO',5100,'TARJETA','Calle San Martín 100','2025-10-13 18:35:00'),(22,5,3,'2025-10-13 19:45:00','ENTREGADO',7200,'TARJETA','Av. Libertador 250','2025-10-13 20:30:00'),(23,1,2,'2025-10-14 11:30:00','ENTREGADO',1900,'EFECTIVO','Calle Falsa 123','2025-10-14 12:00:00'),(24,3,1,'2025-10-14 14:15:00','CANCELADO',0,'TARJETA','Av. del Sol 789',NULL),(25,2,3,'2025-10-14 20:00:00','ENCAMINO',3500,'TRANSFERENCIA','Av. Central 456','2025-10-14 20:45:00'),(26,4,1,'2025-10-15 13:00:00','ENTREGADO',2400,'EFECTIVO','Calle San Martín 100','2025-10-15 13:30:00'),(27,5,2,'2025-10-15 19:10:00','ENTREGADO',4800,'TARJETA','Av. Libertador 250','2025-10-15 19:55:00'),(28,1,3,'2025-10-16 12:30:00','ENTREGADO',2900,'EFECTIVO','Calle Falsa 123','2025-10-16 13:05:00'),(29,3,2,'2025-10-16 20:40:00','ENTREGADO',6000,'TRANSFERENCIA','Av. del Sol 789','2025-10-16 21:25:00'),(30,2,1,'2025-10-17 13:45:00','ENTREGADO',3800,'TARJETA','Av. Central 456','2025-10-17 14:15:00'),(31,8,4,'2025-10-18 13:00:00','ENTREGADO',2500,'EFECTIVO','Av. Corrientes 300','2025-10-18 13:40:00'),(32,9,5,'2025-10-18 09:15:00','ENTREGADO',1200,'TARJETA','Rivadavia 1500','2025-10-18 09:30:00'),(33,10,6,'2025-10-18 21:00:00','ENTREGADO',5500,'TRANSFERENCIA','Av. 9 de Julio 50','2025-10-18 21:45:00'),(34,6,4,'2025-10-19 14:30:00','ENTREGADO',3100,'TARJETA','Calle Belgrano 700','2025-10-19 15:10:00'),(35,7,5,'2025-10-19 10:00:00','CANCELADO',0,'EFECTIVO','Pasaje Peatonal 22',NULL),(36,8,6,'2025-10-19 22:00:00','ENTREGADO',6800,'TARJETA','Av. Corrientes 300','2025-10-19 22:40:00'),(37,9,7,'2025-10-20 12:45:00','ENCAMINO',4000,'EFECTIVO','Rivadavia 1500','2025-10-20 13:25:00'),(38,10,4,'2025-10-20 18:30:00','ENTREGADO',2100,'TRANSFERENCIA','Av. 9 de Julio 50','2025-10-20 19:15:00'),(39,1,5,'2025-10-20 08:45:00','ENTREGADO',950,'TARJETA','Calle Belgrano 700','2025-10-20 09:00:00'),(40,3,6,'2025-10-20 20:15:00','ENTREGADO',4600,'EFECTIVO','Pasaje Peatonal 22','2025-10-20 20:50:00');
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `restaurarStock` AFTER UPDATE ON `pedido` FOR EACH ROW BEGIN
    IF NEW.estado = "cancelado" AND OLD.estado != "cancelado" THEN
        UPDATE producto JOIN detallepedido d ON producto.idProducto = detallepedido.idProducto 
        SET producto.stock = producto.stock + detallepedido.cantidad WHERE d.idPedido = NEW.idPedido;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `idProducto` int NOT NULL AUTO_INCREMENT,
  `idRestaurante` int NOT NULL,
  `idCategoria` int DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` float DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `disponible` tinyint(1) DEFAULT '1',
  `id_categoria` int DEFAULT NULL,
  `id_restaurante` int DEFAULT NULL,
  `stock` int DEFAULT NULL,
  PRIMARY KEY (`idProducto`),
  KEY `idRestaurante` (`idRestaurante`),
  KEY `idCategoria` (`idCategoria`),
  CONSTRAINT `Producto_ibfk_1` FOREIGN KEY (`idRestaurante`) REFERENCES `restaurante` (`idRestaurante`),
  CONSTRAINT `Producto_ibfk_2` FOREIGN KEY (`idCategoria`) REFERENCES `categoria` (`idCategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,1,1,'Pizza Margarita','Pizza con salsa de tomate, mozzarella y albahaca.',2500,'pizza_margarita.jpg',1,NULL,NULL,10),(2,1,2,'Gaseosa Cola 500ml','Bebida refrescante con gas.',800,'gaseosa_cola.jpg',1,NULL,NULL,NULL),(3,2,3,'Hamburguesa Clásica','Pan, carne, queso, lechuga y tomate.',3000,'hamburguesa_clasica.jpg',1,NULL,NULL,NULL),(4,2,4,'Brownie con helado','Brownie de chocolate con una bocha de helado.',1500,'brownie_helado.jpg',1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resenia`
--

DROP TABLE IF EXISTS `resenia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resenia` (
  `idResenia` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `idRestaurante` int NOT NULL,
  `calificacion` int DEFAULT NULL,
  `comentario` text,
  `fecha` datetime DEFAULT NULL,
  PRIMARY KEY (`idResenia`),
  KEY `idUsuario` (`idUsuario`),
  KEY `idRestaurante` (`idRestaurante`),
  CONSTRAINT `Resenia_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `Resenia_ibfk_2` FOREIGN KEY (`idRestaurante`) REFERENCES `restaurante` (`idRestaurante`),
  CONSTRAINT `Resenia_chk_1` CHECK ((`calificacion` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resenia`
--

LOCK TABLES `resenia` WRITE;
/*!40000 ALTER TABLE `resenia` DISABLE KEYS */;
/*!40000 ALTER TABLE `resenia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurante`
--

DROP TABLE IF EXISTS `restaurante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurante` (
  `idRestaurante` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `descripcion` text,
  `direccion` varchar(255) DEFAULT NULL,
  `ciudad` varchar(45) DEFAULT NULL,
  `telefono` varchar(45) DEFAULT NULL,
  `horarioApertura` time DEFAULT NULL,
  `horarioCierre` time DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `fechaRegistro` datetime DEFAULT NULL,
  PRIMARY KEY (`idRestaurante`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `Restaurante_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurante`
--

LOCK TABLES `restaurante` WRITE;
/*!40000 ALTER TABLE `restaurante` DISABLE KEYS */;
INSERT INTO `restaurante` VALUES (1,2,'La Pizzería Italiana','Pizzas artesanales al estilo napolitano.','Av. San Martín 123','Buenos Aires','114567890','11:00:00','23:00:00','activo','2025-10-20 12:29:26'),(2,4,'BurgerLand','Hamburguesas caseras y papas fritas.','Calle 25 de Mayo 456','Córdoba','115678901','12:00:00','00:00:00','activo','2025-10-20 12:29:26'),(3,6,'Sushi Wok','Comida oriental fresca y rolls premium.','Av. Corrientes 300','Buenos Aires','113344556','18:30:00','23:30:00','activo','2025-11-01 09:00:00'),(4,7,'El Bodegón de Pepe','Comida casera argentina y minutas.','Rivadavia 1500','Rosario','341678912','10:00:00','15:00:00','activo','2025-11-05 14:30:00'),(5,8,'Café Espresso','Desayunos, meriendas y pastelería.','Av. 9 de Julio 50','Buenos Aires','112233445','08:00:00','20:00:00','activo','2025-11-10 07:00:00'),(6,9,'Taco Fest','Auténtica comida mexicana con picante.','Calle Belgrano 700','Córdoba','351987654','19:00:00','01:00:00','activo','2025-11-15 11:15:00'),(7,10,'Veggie Place','Opciones veganas y vegetarianas.','Pasaje Peatonal 22','Mendoza','261555123','11:00:00','22:00:00','inactivo','2025-11-17 10:00:00');
/*!40000 ALTER TABLE `restaurante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `apellido` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `contrasenia` varchar(45) NOT NULL,
  `telefono` varchar(45) DEFAULT NULL,
  `tipoUsuario` enum('cliente','restaurante','admin') DEFAULT 'cliente',
  `fechaRegistro` datetime DEFAULT NULL,
  PRIMARY KEY (`idUsuario`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Carlos','Gómez','carlos@gmail.com','1234','111111111','cliente','2025-10-20 12:29:12'),(2,'María','López','maria@gmail.com','abcd','222222222','restaurante','2025-10-20 12:29:12'),(3,'Lucía','Pérez','lucia@gmail.com','lucia123','333333333','cliente','2025-10-20 12:29:12'),(4,'Andrés','Ramos','andres@gmail.com','andrespass','444444444','restaurante','2025-10-20 12:29:12'),(5,'Admin','General','admin@poliya.com','admin','555555555','admin','2025-10-20 12:29:12'),(6,'Elena','Rodríguez','elena@gmail.com','passElen','666777888','restaurante','2025-11-20 09:00:00'),(7,'Felipe','Martínez','felipe@gmail.com','passFeli','777888999','restaurante','2025-11-20 09:05:00'),(8,'Gabriela','Sosa','gabriela@gmail.com','passGabi','888999000','cliente','2025-11-20 09:10:00'),(9,'Javier','Díaz','javier@gmail.com','passJavi','999000111','cliente','2025-11-20 09:15:00'),(10,'Sofía','Castro','sofia@gmail.com','passSofi','101112131','cliente','2025-11-20 09:20:00');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'tpfinal_micelitabuada'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `EventoAlertaStock` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `EventoAlertaStock` ON SCHEDULE EVERY 1 DAY STARTS '2025-11-08 06:00:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
    INSERT INTO alerta_stock (idIngrediente, mensaje)
    SELECT idIngrediente, CONCAT('Stock bajo: ', nombre, ' (', stock, ' disponibles)') FROM ingredientes WHERE stock < stockMinimo
      AND idIngrediente NOT IN (SELECT idIngrediente FROM alerta_stock);
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `LimpiezaAlertas` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `LimpiezaAlertas` ON SCHEDULE EVERY 3 DAY STARTS '2025-11-08 06:00:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
    DELETE FROM alerta_stock WHERE idIngrediente IN (SELECT idIngrediente FROM ingredientes WHERE stock >= stockMinimo);
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'tpfinal_micelitabuada'
--
/*!50003 DROP PROCEDURE IF EXISTS `GananciasSemanales` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GananciasSemanales`(IN p_idRestaurante INT, IN p_fechaDesde DATE, IN p_fechaHasta DATE)
BEGIN
    SELECT CONCAT(YEAR(p.fechaPedido), '-', WEEK(p.fechaPedido, 1)) AS periodo_semana,
	SUM(p.total) AS monto_total FROM pedido p WHERE p.idRestaurante = p_idRestaurante
	AND p.fechaPedido BETWEEN p_fechaDesde AND p_fechaHasta AND p.estado = 'entregado'
    GROUP BY periodo_semana ORDER BY periodo_semana;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `MasVendidos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `MasVendidos`(IN p_idRestaurante INT, IN p_fechaInicio DATETIME, IN p_fechaFin DATETIME)
BEGIN
    SELECT producto.nombre AS Producto, SUM(detallepedido.cantidad) AS cantidad_vendida,
        SUM(detallepedido.subtotal) AS ganancia_generada FROM detallepedido JOIN producto ON detallepedido.idProducto
        = producto.idProducto JOIN pedido ON detallepedido.idPedido = pedido.idPedido WHERE pedido.idRestaurante =
        p_idRestaurante AND pedido.fechaPedido BETWEEN p_fechaInicio AND p_fechaFin AND pedido.estado != "cancelado" 
        GROUP BY producto.idProducto ORDER BY cantidad_vendida DESC LIMIT 10;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `TiempoPromedioEspera` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `TiempoPromedioEspera`(IN p_idRestaurante INT, IN p_mes CHAR(7)/*formato YYYY-MM*/ ,OUT p_promedio DOUBLE)
BEGIN
    SELECT ROUND(AVG(TIMESTAMPDIFF(MINUTE, pedido.fechaPedido, pedido.fechaEntrega)), 2) 
    INTO p_promedio FROM pedido WHERE pedido.idRestaurante = p_idRestaurante
	AND pedido.estado = 'entregado' AND pedido.fechaEntrega IS NOT NULL
    AND DATE_FORMAT(pedido.fechaPedido, '%Y-%m') = p_mes;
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

-- Dump completed on 2025-11-17 12:29:26
