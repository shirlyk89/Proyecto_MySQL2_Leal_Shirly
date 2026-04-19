-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: mysql-106737df-shirlykleal-591e.b.aivencloud.com    Database: gaseosasValle
-- ------------------------------------------------------
-- Server version	8.0.45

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '19c7d1fa-23ee-11f1-8af1-4e3292b2c9e9:1-54,
ca2beb79-24bb-11f1-a05e-369294997737:1-62,
d96e0dcc-3210-11f1-a502-02d62cda1e68:1-496';

--
-- Temporary view structure for view `Cant_total_pedidos_ventas_sede`
--

DROP TABLE IF EXISTS `Cant_total_pedidos_ventas_sede`;
/*!50001 DROP VIEW IF EXISTS `Cant_total_pedidos_ventas_sede`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `Cant_total_pedidos_ventas_sede` AS SELECT 
 1 AS `Sede`,
 1 AS `Numero total de pedidos`,
 1 AS `Ingresos totales`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `auditoria_precios`
--

DROP TABLE IF EXISTS `auditoria_precios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditoria_precios` (
  `id_auditoria` int unsigned NOT NULL AUTO_INCREMENT,
  `id_producto` int unsigned NOT NULL,
  `precio_viejo` decimal(10,2) NOT NULL,
  `precio_nuevo` decimal(10,2) NOT NULL,
  `fecha_cambio` datetime NOT NULL,
  PRIMARY KEY (`id_auditoria`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `auditoria_precios_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_precios`
--

LOCK TABLES `auditoria_precios` WRITE;
/*!40000 ALTER TABLE `auditoria_precios` DISABLE KEYS */;
INSERT INTO `auditoria_precios` VALUES (1,1,12000.00,4000.00,'2026-04-18 21:15:11');
/*!40000 ALTER TABLE `auditoria_precios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Bebidas Carbonatadas Cola'),(2,'Bebidas Carbonatadas Sabores'),(3,'Aguas Minerales y Con Gas'),(4,'Jugos y Bebidas de Fruta'),(5,'Bebidas Energizantes'),(6,'Bebidas Hidratantes/Deportivas'),(7,'Tés y Cafés Listos para Beber'),(8,'Sodas y Mezcladores'),(9,'Línea Zero y Sin Azúcar'),(10,'Bebidas en Presentación Familiar');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_pedido`
--

DROP TABLE IF EXISTS `cliente_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_pedido` (
  `id_pedido` int unsigned NOT NULL AUTO_INCREMENT,
  `fecha_pedido` date NOT NULL,
  `id_cliente` int unsigned NOT NULL,
  `id_sede` int unsigned DEFAULT NULL,
  `total_sin_iva` decimal(10,2) NOT NULL,
  `total_con_iva` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_pedido`),
  KEY `id_sede` (`id_sede`),
  KEY `id_cliente` (`id_cliente`),
  CONSTRAINT `cliente_pedido_ibfk_1` FOREIGN KEY (`id_sede`) REFERENCES `sede` (`id_sede`),
  CONSTRAINT `cliente_pedido_ibfk_2` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_pedido`
--

LOCK TABLES `cliente_pedido` WRITE;
/*!40000 ALTER TABLE `cliente_pedido` DISABLE KEYS */;
INSERT INTO `cliente_pedido` VALUES (1,'2026-04-10',1,1,125000.00,190400.00),(2,'2026-04-10',2,2,24000.00,28560.00),(3,'2026-04-11',3,3,34800.00,41412.00),(4,'2026-04-11',4,4,40000.00,47600.00),(5,'2026-04-12',5,5,65000.00,77350.00),(6,'2026-04-12',6,6,45600.00,54264.00),(7,'2026-04-13',7,7,22000.00,26180.00),(8,'2026-04-14',8,8,35000.00,41650.00),(9,'2026-04-15',9,9,96000.00,114240.00),(10,'2026-04-16',10,10,27000.00,32130.00),(11,'2026-04-18',5,1,0.00,0.00);
/*!40000 ALTER TABLE `cliente_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre_completo` varchar(50) NOT NULL,
  `identificacion` varchar(15) NOT NULL,
  `direccion` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Alejandro Magno','ID-102030','Calle 10 #5-20','+57 3102223344','alejo.m@mail.com'),(2,'Beatriz Pinzón','88776655','Av. Inter 45-12','601 444 5566','betty.p@eco.com.co'),(3,'Carlos Santana','123456789','Carrera 7 #100-1','300 987 6543','carlos.s@musica.net'),(4,'Diana Prince','WW-1941','Isla Paraíso 001','+1 555 0123','diana.p@justice.org'),(5,'Eduardo Manostijeras','99887711','Calle de la Colina','315 777 8899','edu.m@jardin.es'),(6,'Fabiola Martínez','52443322','Transversal 88 #9','602 333 4455','fabiola.m@pyme.co'),(7,'Gustavo Cerati','ARG-7788','Av. Alcorta 1200','+54 11 4567','g.cerati@stereo.com'),(8,'Hanna Montana','90908070','Malibu Beach 50','555-0198','hanna.m@disney.com'),(9,'Igor Volkov','RU-5544','Plaza Roja 5-A','+7 900 123 45','i.volkov@it.ru'),(10,'Julia Roberts','44332211','Hollywood Blvd 10','212-555-0000','julia.r@cinema.com');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `clientes_activos`
--

DROP TABLE IF EXISTS `clientes_activos`;
/*!50001 DROP VIEW IF EXISTS `clientes_activos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `clientes_activos` AS SELECT 
 1 AS `id_cliente`,
 1 AS `Nombre del cliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `clientes_min_pedido`
--

DROP TABLE IF EXISTS `clientes_min_pedido`;
/*!50001 DROP VIEW IF EXISTS `clientes_min_pedido`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `clientes_min_pedido` AS SELECT 
 1 AS `Nombre del cliente`,
 1 AS `Numero de pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle_pedido` int unsigned NOT NULL AUTO_INCREMENT,
  `id_pedido` int unsigned NOT NULL,
  `id_producto` int unsigned NOT NULL,
  `cantidad` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle_pedido`),
  KEY `id_pedido` (`id_pedido`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `cliente_pedido` (`id_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,7,3,10,22000.00),(2,1,10,5,125000.00),(3,10,2,15,27000.00),(4,4,8,20,40000.00),(5,2,5,4,24000.00),(6,9,1,8,96000.00),(7,3,7,12,34800.00),(8,8,4,10,35000.00),(9,5,9,25,65000.00),(10,6,6,12,45600.00),(11,1,11,10,35000.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`avnadmin`@`%`*/ /*!50003 TRIGGER `tr_actualizar_stock` AFTER INSERT ON `detalle_pedido` FOR EACH ROW begin
	update productos 
	set stock_actual = stock_actual - new.cantidad
	where id_producto = new.id_producto;
	
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `prod_stockAct_menor_stockMin`
--

DROP TABLE IF EXISTS `prod_stockAct_menor_stockMin`;
/*!50001 DROP VIEW IF EXISTS `prod_stockAct_menor_stockMin`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `prod_stockAct_menor_stockMin` AS SELECT 
 1 AS `producto`,
 1 AS `id_producto`,
 1 AS `stock igual o menor al minimo`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `id_categoria` int unsigned DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `volumen_ml` int NOT NULL,
  `stock_actual` int NOT NULL,
  `stock_min` int NOT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `productos_id_categoria_foreign` (`id_categoria`),
  CONSTRAINT `productos_id_categoria_foreign` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Cola Clásica Mega-Pack',1,4000.00,3125,400,50),(2,'Gaseosa Uva Personal',2,1800.00,400,6,100),(3,'Agua con Gas Premium',3,2200.00,500,1500,200),(4,'Néctar de Pera Caja',4,3500.00,1000,500,80),(5,'Energizante Fire Shot',5,6000.00,250,300,40),(6,'Hidratante Mandarina',6,3800.00,600,700,100),(7,'Té Negro Durazno',7,2900.00,500,650,120),(8,'Soda Cristal Mezclador',8,2000.00,300,1100,150),(9,'Cola Light Lata',9,2600.00,330,850,150),(10,'Pack Familiar 6 Unidades',10,25000.00,9000,200,30),(11,'Gaseosa Manzana 500ml',1,3500.00,500,90,10);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`avnadmin`@`%`*/ /*!50003 TRIGGER `tr_auditar_cambio_precio` AFTER UPDATE ON `productos` FOR EACH ROW begin
	if old.precio <> new.precio then
		insert into auditoria_precios (id_producto, precio_viejo, precio_nuevo, fecha_cambio) values(old.id_producto, old.precio, new.precio, now());
	end if;
end */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `productos_mas_vendidos`
--

DROP TABLE IF EXISTS `productos_mas_vendidos`;
/*!50001 DROP VIEW IF EXISTS `productos_mas_vendidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `productos_mas_vendidos` AS SELECT 
 1 AS `producto`,
 1 AS `Total vendido`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `resumen_pedidos_por_sede`
--

DROP TABLE IF EXISTS `resumen_pedidos_por_sede`;
/*!50001 DROP VIEW IF EXISTS `resumen_pedidos_por_sede`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `resumen_pedidos_por_sede` AS SELECT 
 1 AS `Nombre sede`,
 1 AS `id_sede`,
 1 AS `total pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `sede`
--

DROP TABLE IF EXISTS `sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sede` (
  `id_sede` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(60) NOT NULL,
  `ubicacion` varchar(100) NOT NULL,
  `capacidad_almacenamiento` int NOT NULL,
  `encargado` int NOT NULL,
  PRIMARY KEY (`id_sede`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sede`
--

LOCK TABLES `sede` WRITE;
/*!40000 ALTER TABLE `sede` DISABLE KEYS */;
INSERT INTO `sede` VALUES (1,'Bodega Central Norte','Zona Industrial Calle 80 #10-20',50000,101),(2,'Centro Distribución Sur','Av. Sur con Calle 45 Corner',35000,102),(3,'Sede Logística Oriente','Carrera 15 #32-10',20000,103),(4,'Punto Despacho Occidente','Transversal 99 #4-55',15000,104),(5,'Almacén Regional Centro','Calle Principal #5-12',40000,105),(6,'Bodega Satélite Puerto','Zona Portuaria Bodega 4',60000,106),(7,'Centro de Acopio Llanos','Km 5 Vía Principal',25000,107),(8,'Distribuidora Costa Azul','Calle del Mar 10-01',30000,108),(9,'Sede Montaña Elevada','Sector Industrial Los Alpes',12000,109),(10,'Bodega Urbana Express','Calle 127 #19-45',8000,110);
/*!40000 ALTER TABLE `sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'gaseosasValle'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_calcular_total_con_iva` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER="avnadmin"@"%" FUNCTION "fn_calcular_total_con_iva"(id_p int) RETURNS decimal(10,2)
    DETERMINISTIC
begin
	
	declare p_subtotal decimal(10,2);
	
	select sum(subtotal) into p_subtotal from detalle_pedido where id_pedido = id_p;
	
	if p_subtotal is null then 
	set p_subtotal = 0;
	end if;
	
	return p_subtotal * 1.19;
	
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_validar_stock` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER="avnadmin"@"%" FUNCTION "fn_validar_stock"(id_p int) RETURNS varchar(50) CHARSET utf8mb4
    DETERMINISTIC
begin
	declare stock_act int;
	declare f_stock_min int;
	declare mensaje varchar(50);
	select stock_actual, stock_min into stock_act, f_stock_min from productos where id_producto = id_p;
	if stock_act < f_stock_min then
		set mensaje = 'Pocas unidades disponibles';
	else set mensaje = 'Disponible';
	end if;
	
	return mensaje;
	
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `totalIVA` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'REAL_AS_FLOAT,PIPES_AS_CONCAT,ANSI_QUOTES,IGNORE_SPACE,ONLY_FULL_GROUP_BY,ANSI,STRICT_TRANS_TABLES,STRICT_ALL_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER="avnadmin"@"%" FUNCTION "totalIVA"(p_id INT) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE v_sum_subtotal DECIMAL(10,2);
    DECLARE v_solo_iva DECIMAL(10,2);

    SELECT SUM(subtotal) INTO v_sum_subtotal 
    FROM detalle_pedido WHERE id_pedido = p_id;
   
    IF v_sum_subtotal IS NULL THEN
        SET v_sum_subtotal = 0;
    END IF;


    SET v_solo_iva = v_sum_subtotal * 0.19;
  
    RETURN v_solo_iva;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `Cant_total_pedidos_ventas_sede`
--

/*!50001 DROP VIEW IF EXISTS `Cant_total_pedidos_ventas_sede`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `Cant_total_pedidos_ventas_sede` AS select `s`.`nombre` AS `Sede`,count(`cp`.`id_pedido`) AS `Numero total de pedidos`,sum(`cp`.`total_con_iva`) AS `Ingresos totales` from (`sede` `s` left join `cliente_pedido` `cp` on((`cp`.`id_sede` = `s`.`id_sede`))) group by `s`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `clientes_activos`
--

/*!50001 DROP VIEW IF EXISTS `clientes_activos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `clientes_activos` AS select distinct `cp`.`id_cliente` AS `id_cliente`,`c`.`nombre_completo` AS `Nombre del cliente` from (`cliente_pedido` `cp` join `clientes` `c` on((`cp`.`id_cliente` = `c`.`id_cliente`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `clientes_min_pedido`
--

/*!50001 DROP VIEW IF EXISTS `clientes_min_pedido`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `clientes_min_pedido` AS select `c`.`nombre_completo` AS `Nombre del cliente`,count(`cp`.`id_pedido`) AS `Numero de pedidos` from (`cliente_pedido` `cp` join `clientes` `c` on((`cp`.`id_cliente` = `c`.`id_cliente`))) where (`cp`.`id_pedido` >= 1) group by `c`.`nombre_completo` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `prod_stockAct_menor_stockMin`
--

/*!50001 DROP VIEW IF EXISTS `prod_stockAct_menor_stockMin`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `prod_stockAct_menor_stockMin` AS select `productos`.`nombre` AS `producto`,`productos`.`id_producto` AS `id_producto`,`productos`.`stock_actual` AS `stock igual o menor al minimo` from `productos` where (`productos`.`stock_actual` <= `productos`.`stock_min`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `productos_mas_vendidos`
--

/*!50001 DROP VIEW IF EXISTS `productos_mas_vendidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `productos_mas_vendidos` AS select `p`.`nombre` AS `producto`,sum(`dp`.`cantidad`) AS `Total vendido` from (`productos` `p` left join `detalle_pedido` `dp` on((`dp`.`id_producto` = `p`.`id_producto`))) group by `p`.`nombre` order by sum(`dp`.`cantidad`) desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `resumen_pedidos_por_sede`
--

/*!50001 DROP VIEW IF EXISTS `resumen_pedidos_por_sede`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`avnadmin`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `resumen_pedidos_por_sede` AS select `s`.`nombre` AS `Nombre sede`,`s`.`id_sede` AS `id_sede`,count(`cp`.`id_pedido`) AS `total pedidos` from (`sede` `s` left join `cliente_pedido` `cp` on((`cp`.`id_sede` = `s`.`id_sede`))) group by `s`.`id_sede`,`s`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-18 19:18:00
