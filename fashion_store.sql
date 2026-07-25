-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: fashion_store
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  PRIMARY KEY (`cart_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (1,1),(2,2),(3,3),(4,4);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `cart_item_id` int NOT NULL AUTO_INCREMENT,
  `cart_id` int NOT NULL,
  `variant_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`cart_item_id`),
  KEY `fk_cartitems_cart` (`cart_id`),
  KEY `fk_cartitems_variant` (`variant_id`),
  CONSTRAINT `fk_cartitems_cart` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`cart_id`),
  CONSTRAINT `fk_cartitems_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (1,1,2,2),(2,1,10,1),(3,2,15,2);
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  `category_image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Men','men.jpg'),(2,'Women','women.jpg'),(3,'Kids','kids.jpg'),(4,'Footwear','footwear.jpg'),(5,'Accessories','accessories.jpg');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `variant_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `fk_orderitems_order` (`order_id`),
  KEY `fk_orderitems_variant` (`variant_id`),
  CONSTRAINT `fk_orderitems_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `fk_orderitems_variant` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`variant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,2,2,999.00),(2,1,10,1,899.00),(3,2,15,2,799.00),(4,3,13,1,799.00),(5,3,5,1,1499.00),(6,4,19,2,499.00),(7,5,4,1,1499.00),(8,5,10,1,899.00),(9,6,5,2,1499.00),(10,6,1,1,999.00),(11,7,4,1,1499.00),(12,7,10,1,899.00),(13,8,5,1,1499.00),(14,9,1,1,999.00),(15,10,1,1,999.00),(16,11,4,2,1499.00),(17,12,8,1,1199.00),(18,13,5,1,1499.00),(19,13,4,2,1499.00),(20,14,28,1,2499.00),(21,15,16,1,1999.00),(22,16,4,1,1499.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `recipient_name` varchar(150) DEFAULT NULL,
  `recipient_phone` varchar(20) DEFAULT NULL,
  `recipient_email` varchar(150) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `house_no` varchar(100) NOT NULL,
  `area` varchar(150) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pincode` varchar(10) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `order_status` varchar(20) NOT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_user` (`user_id`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,NULL,NULL,NULL,2897.00,'','','','','','Cash on Delivery','Pending','2026-07-25 13:20:18'),(2,2,NULL,NULL,NULL,1598.00,'','','','','','UPI','Delivered','2026-07-25 13:20:18'),(3,3,NULL,NULL,NULL,2298.00,'','','','','','Cash On Delivery','Processing','2026-07-25 13:20:18'),(4,3,NULL,NULL,NULL,998.00,'','','','','','Cash On Delivery','Processing','2026-07-25 13:20:18'),(5,3,NULL,NULL,NULL,2398.00,'','','','','','Cash On Delivery','Processing','2026-07-25 13:20:18'),(6,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',3997.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(7,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',2398.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(8,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',1499.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(9,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',999.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(10,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',999.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(11,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',2998.00,'13','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(12,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',1199.00,'13','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:20:18'),(13,4,'SIddu','8495821968','siddukattimani@gmail.com',4497.00,'12','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:27:15'),(14,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',2499.00,'13','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 13:33:26'),(15,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',1999.00,'13','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 14:49:50'),(16,3,'Priya Bandagar','8310620604','bandagarpriya8@gmail.com',1499.00,'13','NEW Diggewadi','Raibag','karnnataka','591317','Cash On Delivery','Processing','2026-07-25 15:18:13');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `variant_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `size` varchar(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int NOT NULL,
  `sku` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`variant_id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `fk_variants_product` (`product_id`),
  CONSTRAINT `fk_variants_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'S',999.00,12,'CS-S'),(2,1,'M',999.00,20,'CS-M'),(3,1,'L',999.00,18,'CS-L'),(4,2,'30',1499.00,3,'BJ-30'),(5,2,'32',1499.00,10,'BJ-32'),(6,2,'34',1499.00,12,'BJ-34'),(7,3,'M',1199.00,15,'FS-M'),(8,3,'L',1199.00,9,'FS-L'),(9,3,'XL',1199.00,8,'FS-XL'),(10,4,'S',899.00,18,'FK-S'),(11,4,'M',899.00,18,'FK-M'),(12,4,'L',899.00,15,'FK-L'),(13,5,'S',799.00,24,'WT-S'),(14,5,'M',799.00,20,'WT-M'),(15,5,'L',799.00,15,'WT-L'),(16,6,'S',1999.00,9,'LD-S'),(17,6,'M',1999.00,10,'LD-M'),(18,6,'L',1999.00,8,'LD-L'),(19,7,'22',499.00,18,'KT-22'),(20,7,'24',499.00,18,'KT-24'),(21,7,'26',499.00,15,'KT-26'),(22,8,'22',399.00,20,'KS-22'),(23,8,'24',399.00,18,'KS-24'),(24,8,'26',399.00,15,'KS-26'),(25,9,'7',2999.00,10,'RS-7'),(26,9,'8',2999.00,12,'RS-8'),(27,9,'9',2999.00,10,'RS-9'),(28,10,'7',2499.00,9,'SN-7'),(29,10,'8',2499.00,10,'SN-8'),(30,10,'9',2499.00,10,'SN-9'),(31,11,'Free',699.00,25,'LB-F'),(32,12,'Free',499.00,30,'CP-F');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `product_image` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`product_id`),
  KEY `fk_products_category` (`category_id`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Casual Shirt','Levis','Premium cotton casual shirt for everyday wear.','casual-shirt.jpg',1499.00),(2,1,'Blue Jeans','Levis','Slim fit stretchable blue jeans.','blue-jeans.jpg',1999.00),(3,1,'Formal Shirt','Allen Solly','Regular fit formal office shirt.','formal-shirt.jpg',1799.00),(4,2,'Floral Kurti','W','Comfortable floral printed kurti.','floral-kurti.jpg',1299.00),(5,2,'Women\'s Top','Zara','Modern casual women top.','women-top.jpg',999.00),(6,2,'Long Dress','H&M','Elegant full-length party dress.','long-dress.jpg',2499.00),(7,3,'Kids T-Shirt','Max','Soft cotton kids t-shirt.','kids-tshirt.jpg',599.00),(8,3,'Kids Shorts','Max','Comfortable shorts for kids.','kids-shorts.jpg',499.00),(9,4,'Running Shoes','Nike','Lightweight running shoes.','running-shoes.jpg',3499.00),(10,4,'Sneakers','Adidas','Stylish everyday sneakers.','sneakers.jpg',2999.00),(11,5,'Leather Belt','Woodland','Genuine leather belt.','belt.jpg',899.00),(12,5,'Cap','Puma','Adjustable sports cap.','cap.jpg',699.00);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `house_no` varchar(100) NOT NULL,
  `area` varchar(150) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `pincode` varchar(10) NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_number` (`phone_number`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Rahul Sharma','rahul@gmail.com','9876543210','rahul123','','','','',''),(2,'Priya Patil','priya@gmail.com','9876543211','priya123','','','','',''),(3,'Priya Bandagar','bandagarpriya8@gmail.com','8310620604','Priya@2004','13','NEW Diggewadi','Raibag','karnnataka','591317'),(4,'SIddu','siddukattimani@gmail.com','8495821968','Siddu@2004','','','','','');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-25 19:05:34
