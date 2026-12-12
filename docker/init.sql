/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: opencart
-- ------------------------------------------------------
-- Server version	11.4.14-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `oc_address`
--

DROP TABLE IF EXISTS `oc_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_address` (
  `address_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `firstname` varchar(32) DEFAULT NULL,
  `lastname` varchar(32) DEFAULT NULL,
  `company` varchar(60) DEFAULT NULL,
  `address_1` varchar(128) DEFAULT NULL,
  `address_2` varchar(128) DEFAULT NULL,
  `city` varchar(128) DEFAULT NULL,
  `postcode` varchar(10) DEFAULT NULL,
  `country_id` int(11) DEFAULT 0,
  `zone_id` int(11) DEFAULT 0,
  `custom_field` text DEFAULT NULL,
  `default` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`address_id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_address`
--

LOCK TABLES `oc_address` WRITE;
/*!40000 ALTER TABLE `oc_address` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_address_format`
--

DROP TABLE IF EXISTS `oc_address_format`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_address_format` (
  `address_format_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) DEFAULT NULL,
  `address_format` text DEFAULT NULL,
  PRIMARY KEY (`address_format_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_address_format`
--

LOCK TABLES `oc_address_format` WRITE;
/*!40000 ALTER TABLE `oc_address_format` DISABLE KEYS */;
INSERT INTO `oc_address_format` VALUES
(1,'Address Format','{firstname} {lastname}\r\n{company}\r\n{address_1}\r\n{address_2}\r\n{city}, {zone} {postcode}\r\n{country}');
/*!40000 ALTER TABLE `oc_address_format` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_antispam`
--

DROP TABLE IF EXISTS `oc_antispam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_antispam` (
  `antispam_id` int(11) NOT NULL AUTO_INCREMENT,
  `keyword` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`antispam_id`),
  KEY `keyword` (`keyword`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_antispam`
--

LOCK TABLES `oc_antispam` WRITE;
/*!40000 ALTER TABLE `oc_antispam` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_antispam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_api`
--

DROP TABLE IF EXISTS `oc_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_api` (
  `api_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(64) DEFAULT NULL,
  `key` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`api_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_api`
--

LOCK TABLES `oc_api` WRITE;
/*!40000 ALTER TABLE `oc_api` DISABLE KEYS */;
INSERT INTO `oc_api` VALUES
(1,'Default','3abe5c4f1831cb89b661f2f8fcf27d2b2e516546349378ba6a130ff8851e4f0a693a17e59b240a79ab655798a81e46841824722a91698b9a04072f3f5e0ea30d80b913f218baf91c1556e61ba0cf6a9f082e3081953852aa8b3ec9d0f4daa8e06cf34e3b597240ec04f29b7d5d0382980c7d15cd0d32ad7f811fe5e7669ebc6b',1,'2026-12-12 14:44:46','2026-12-12 14:44:46');
/*!40000 ALTER TABLE `oc_api` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_api_history`
--

DROP TABLE IF EXISTS `oc_api_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_api_history` (
  `api_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `api_id` int(11) DEFAULT NULL,
  `call` varchar(32) DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`api_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_api_history`
--

LOCK TABLES `oc_api_history` WRITE;
/*!40000 ALTER TABLE `oc_api_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_api_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_api_ip`
--

DROP TABLE IF EXISTS `oc_api_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_api_ip` (
  `api_ip_id` int(11) NOT NULL AUTO_INCREMENT,
  `api_id` int(11) DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`api_ip_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_api_ip`
--

LOCK TABLES `oc_api_ip` WRITE;
/*!40000 ALTER TABLE `oc_api_ip` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_api_ip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article`
--

DROP TABLE IF EXISTS `oc_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article` (
  `article_id` int(11) NOT NULL AUTO_INCREMENT,
  `topic_id` int(11) DEFAULT 0,
  `author` varchar(64) DEFAULT NULL,
  `rating` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`article_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article`
--

LOCK TABLES `oc_article` WRITE;
/*!40000 ALTER TABLE `oc_article` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article_comment`
--

DROP TABLE IF EXISTS `oc_article_comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article_comment` (
  `article_comment_id` int(11) NOT NULL AUTO_INCREMENT,
  `article_id` int(11) DEFAULT NULL,
  `parent_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `author` varchar(64) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `rating` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`article_comment_id`),
  KEY `article_id` (`article_id`),
  KEY `customer_id` (`customer_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article_comment`
--

LOCK TABLES `oc_article_comment` WRITE;
/*!40000 ALTER TABLE `oc_article_comment` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article_comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article_description`
--

DROP TABLE IF EXISTS `oc_article_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article_description` (
  `article_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `tag` text DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`article_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article_description`
--

LOCK TABLES `oc_article_description` WRITE;
/*!40000 ALTER TABLE `oc_article_description` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article_rating`
--

DROP TABLE IF EXISTS `oc_article_rating`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article_rating` (
  `article_rating_id` int(11) NOT NULL AUTO_INCREMENT,
  `article_comment_id` int(11) DEFAULT NULL,
  `article_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `rating` tinyint(1) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`article_rating_id`),
  KEY `article_comment_id` (`article_comment_id`),
  KEY `article_id` (`article_id`),
  KEY `store_id` (`store_id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article_rating`
--

LOCK TABLES `oc_article_rating` WRITE;
/*!40000 ALTER TABLE `oc_article_rating` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article_rating` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article_to_layout`
--

DROP TABLE IF EXISTS `oc_article_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article_to_layout` (
  `article_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`article_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article_to_layout`
--

LOCK TABLES `oc_article_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_article_to_layout` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_article_to_store`
--

DROP TABLE IF EXISTS `oc_article_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_article_to_store` (
  `article_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`article_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_article_to_store`
--

LOCK TABLES `oc_article_to_store` WRITE;
/*!40000 ALTER TABLE `oc_article_to_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_article_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_attribute`
--

DROP TABLE IF EXISTS `oc_attribute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_attribute` (
  `attribute_id` int(11) NOT NULL AUTO_INCREMENT,
  `attribute_group_id` int(11) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`attribute_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_attribute`
--

LOCK TABLES `oc_attribute` WRITE;
/*!40000 ALTER TABLE `oc_attribute` DISABLE KEYS */;
INSERT INTO `oc_attribute` VALUES
(1,1,1),
(2,1,2),
(3,1,3),
(4,1,4);
/*!40000 ALTER TABLE `oc_attribute` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_attribute_description`
--

DROP TABLE IF EXISTS `oc_attribute_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_attribute_description` (
  `attribute_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`attribute_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_attribute_description`
--

LOCK TABLES `oc_attribute_description` WRITE;
/*!40000 ALTER TABLE `oc_attribute_description` DISABLE KEYS */;
INSERT INTO `oc_attribute_description` VALUES
(1,2,'Материал'),
(2,2,'Цвет'),
(3,2,'Размер / габариты'),
(4,2,'Назначение');
/*!40000 ALTER TABLE `oc_attribute_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_attribute_group`
--

DROP TABLE IF EXISTS `oc_attribute_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_attribute_group` (
  `attribute_group_id` int(11) NOT NULL AUTO_INCREMENT,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`attribute_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_attribute_group`
--

LOCK TABLES `oc_attribute_group` WRITE;
/*!40000 ALTER TABLE `oc_attribute_group` DISABLE KEYS */;
INSERT INTO `oc_attribute_group` VALUES
(1,1);
/*!40000 ALTER TABLE `oc_attribute_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_attribute_group_description`
--

DROP TABLE IF EXISTS `oc_attribute_group_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_attribute_group_description` (
  `attribute_group_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`attribute_group_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_attribute_group_description`
--

LOCK TABLES `oc_attribute_group_description` WRITE;
/*!40000 ALTER TABLE `oc_attribute_group_description` DISABLE KEYS */;
INSERT INTO `oc_attribute_group_description` VALUES
(1,2,'Характеристики');
/*!40000 ALTER TABLE `oc_attribute_group_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_banner`
--

DROP TABLE IF EXISTS `oc_banner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_banner` (
  `banner_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`banner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_banner`
--

LOCK TABLES `oc_banner` WRITE;
/*!40000 ALTER TABLE `oc_banner` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_banner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_banner_image`
--

DROP TABLE IF EXISTS `oc_banner_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_banner_image` (
  `banner_image_id` int(11) NOT NULL AUTO_INCREMENT,
  `banner_id` int(11) DEFAULT NULL,
  `language_id` int(11) DEFAULT NULL,
  `title` varchar(64) DEFAULT NULL,
  `link` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`banner_image_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_banner_image`
--

LOCK TABLES `oc_banner_image` WRITE;
/*!40000 ALTER TABLE `oc_banner_image` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_banner_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category`
--

DROP TABLE IF EXISTS `oc_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `image` varchar(255) DEFAULT NULL,
  `parent_id` int(11) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`category_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category`
--

LOCK TABLES `oc_category` WRITE;
/*!40000 ALTER TABLE `oc_category` DISABLE KEYS */;
INSERT INTO `oc_category` VALUES
(1,'catalog/nordly/cat-dekor.jpg',0,1,1),
(2,'catalog/nordly/cat-kuhnya.jpg',0,2,1),
(3,'catalog/nordly/cat-tekstil.jpg',0,3,1),
(4,'catalog/nordly/cat-osveshchenie.jpg',0,4,1),
(5,'catalog/nordly/cat-hranenie.jpg',0,5,1);
/*!40000 ALTER TABLE `oc_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category_description`
--

DROP TABLE IF EXISTS `oc_category_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category_description` (
  `category_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category_description`
--

LOCK TABLES `oc_category_description` WRITE;
/*!40000 ALTER TABLE `oc_category_description` DISABLE KEYS */;
INSERT INTO `oc_category_description` VALUES
(1,2,'Декор','<p>Минималистичные вазы, свечи, декоративные подносы и детали, создающие спокойное настроение в интерьере.</p>','Декор для дома — NORDLY','Предметы декора в стиле скандинавского минимализма и Japandi: вазы, свечи, подушки и часы.',''),
(2,2,'Кухня','<p>Керамическая посуда, доски из массива дуба и практичные аксессуары для неспешных завтраков и сервировки.</p>','Товары для кухни и сервировки — NORDLY','Керамические чашки, тарелки, чайники, графины и разделочные доски NORDLY.',''),
(3,2,'Текстиль','<p>Натуральный хлопок и лён спокойных молочных, песочных и оливковых оттенков для спальни, гостиной и ванной.</p>','Домашний текстиль — NORDLY','Пледы, полотенца, постельное бельё и скатерти из хлопка и льна в коллекции NORDLY.',''),
(4,2,'Освещение','<p>Лампы и светильники с мягким тёплым светом для вечернего уюта и комфортного зонирования.</p>','Освещение для дома — NORDLY','Настольные лампы, ночники, подвесные светильники и торшеры NORDLY.',''),
(5,2,'Хранение и организация','<p>Корзины, органайзеры и полки из дерева, бамбука и натурального текстиля для порядка в каждом уголке дома.</p>','Хранение и организация — NORDLY','Корзины, коробки, полки и органайзеры NORDLY для аккуратного хранения.','');
/*!40000 ALTER TABLE `oc_category_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category_filter`
--

DROP TABLE IF EXISTS `oc_category_filter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category_filter` (
  `category_id` int(11) NOT NULL,
  `filter_id` int(11) NOT NULL,
  PRIMARY KEY (`category_id`,`filter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category_filter`
--

LOCK TABLES `oc_category_filter` WRITE;
/*!40000 ALTER TABLE `oc_category_filter` DISABLE KEYS */;
INSERT INTO `oc_category_filter` VALUES
(1,1),
(1,2),
(1,3),
(1,4),
(1,5),
(1,6),
(1,7),
(1,8),
(1,9),
(1,10),
(1,11),
(1,12),
(1,13),
(2,1),
(2,2),
(2,3),
(2,4),
(2,5),
(2,6),
(2,7),
(2,8),
(2,9),
(2,10),
(2,11),
(2,12),
(2,13),
(3,1),
(3,2),
(3,3),
(3,4),
(3,5),
(3,6),
(3,7),
(3,8),
(3,9),
(3,10),
(3,11),
(3,12),
(3,13),
(4,1),
(4,2),
(4,3),
(4,4),
(4,5),
(4,6),
(4,7),
(4,8),
(4,9),
(4,10),
(4,11),
(4,12),
(4,13),
(5,1),
(5,2),
(5,3),
(5,4),
(5,5),
(5,6),
(5,7),
(5,8),
(5,9),
(5,10),
(5,11),
(5,12),
(5,13);
/*!40000 ALTER TABLE `oc_category_filter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category_path`
--

DROP TABLE IF EXISTS `oc_category_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category_path` (
  `category_id` int(11) NOT NULL,
  `path_id` int(11) NOT NULL,
  `level` int(11) DEFAULT NULL,
  PRIMARY KEY (`category_id`,`path_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category_path`
--

LOCK TABLES `oc_category_path` WRITE;
/*!40000 ALTER TABLE `oc_category_path` DISABLE KEYS */;
INSERT INTO `oc_category_path` VALUES
(1,1,0),
(2,2,0),
(3,3,0),
(4,4,0),
(5,5,0);
/*!40000 ALTER TABLE `oc_category_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category_to_layout`
--

DROP TABLE IF EXISTS `oc_category_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category_to_layout` (
  `category_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`category_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category_to_layout`
--

LOCK TABLES `oc_category_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_category_to_layout` DISABLE KEYS */;
INSERT INTO `oc_category_to_layout` VALUES
(1,0,3),
(2,0,3),
(3,0,3),
(4,0,3),
(5,0,3);
/*!40000 ALTER TABLE `oc_category_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_category_to_store`
--

DROP TABLE IF EXISTS `oc_category_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_category_to_store` (
  `category_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`category_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_category_to_store`
--

LOCK TABLES `oc_category_to_store` WRITE;
/*!40000 ALTER TABLE `oc_category_to_store` DISABLE KEYS */;
INSERT INTO `oc_category_to_store` VALUES
(1,0),
(2,0),
(3,0),
(4,0),
(5,0);
/*!40000 ALTER TABLE `oc_category_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_country`
--

DROP TABLE IF EXISTS `oc_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_country` (
  `country_id` int(11) NOT NULL AUTO_INCREMENT,
  `iso_code_2` varchar(2) DEFAULT NULL,
  `iso_code_3` varchar(3) DEFAULT NULL,
  `address_format_id` int(11) DEFAULT 0,
  `postcode_required` tinyint(1) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`country_id`)
) ENGINE=InnoDB AUTO_INCREMENT=258 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_country`
--

LOCK TABLES `oc_country` WRITE;
/*!40000 ALTER TABLE `oc_country` DISABLE KEYS */;
INSERT INTO `oc_country` VALUES
(1,'AF','AFG',1,0,1),
(2,'AL','ALB',1,0,1),
(3,'DZ','DZA',1,0,1),
(4,'AS','ASM',1,0,1),
(5,'AD','AND',1,0,1),
(6,'AO','AGO',1,0,1),
(7,'AI','AIA',1,0,1),
(8,'AQ','ATA',1,0,1),
(9,'AG','ATG',1,0,1),
(10,'AR','ARG',1,0,1),
(11,'AM','ARM',1,0,1),
(12,'AW','ABW',1,0,1),
(13,'AU','AUS',1,0,1),
(14,'AT','AUT',1,0,1),
(15,'AZ','AZE',1,0,1),
(16,'BS','BHS',1,0,1),
(17,'BH','BHR',1,0,1),
(18,'BD','BGD',1,0,1),
(19,'BB','BRB',1,0,1),
(20,'BY','BLR',1,0,1),
(21,'BE','BEL',1,0,1),
(22,'BZ','BLZ',1,0,1),
(23,'BJ','BEN',1,0,1),
(24,'BM','BMU',1,0,1),
(25,'BT','BTN',1,0,1),
(26,'BO','BOL',1,0,1),
(27,'BA','BIH',1,0,1),
(28,'BW','BWA',1,0,1),
(29,'BV','BVT',1,0,1),
(30,'BR','BRA',1,0,1),
(31,'IO','IOT',1,0,1),
(32,'BN','BRN',1,0,1),
(33,'BG','BGR',1,0,1),
(34,'BF','BFA',1,0,1),
(35,'BI','BDI',1,0,1),
(36,'KH','KHM',1,0,1),
(37,'CM','CMR',1,0,1),
(38,'CA','CAN',1,0,1),
(39,'CV','CPV',1,0,1),
(40,'KY','CYM',1,0,1),
(41,'CF','CAF',1,0,1),
(42,'TD','TCD',1,0,1),
(43,'CL','CHL',1,0,1),
(44,'CN','CHN',1,0,1),
(45,'CX','CXR',1,0,1),
(46,'CC','CCK',1,0,1),
(47,'CO','COL',1,0,1),
(48,'KM','COM',1,0,1),
(49,'CG','COG',1,0,1),
(50,'CK','COK',1,0,1),
(51,'CR','CRI',1,0,1),
(52,'CI','CIV',1,0,1),
(53,'HR','HRV',1,0,1),
(54,'CU','CUB',1,0,1),
(55,'CY','CYP',1,0,1),
(56,'CZ','CZE',1,0,1),
(57,'DK','DNK',1,0,1),
(58,'DJ','DJI',1,0,1),
(59,'DM','DMA',1,0,1),
(60,'DO','DOM',1,0,1),
(61,'TL','TLS',1,0,1),
(62,'EC','ECU',1,0,1),
(63,'EG','EGY',1,0,1),
(64,'SV','SLV',1,0,1),
(65,'GQ','GNQ',1,0,1),
(66,'ER','ERI',1,0,1),
(67,'EE','EST',1,0,1),
(68,'ET','ETH',1,0,1),
(69,'FK','FLK',1,0,1),
(70,'FO','FRO',1,0,1),
(71,'FJ','FJI',1,0,1),
(72,'FI','FIN',1,0,1),
(74,'FR','FRA',1,1,1),
(75,'GF','GUF',1,0,1),
(76,'PF','PYF',1,0,1),
(77,'TF','ATF',1,0,1),
(78,'GA','GAB',1,0,1),
(79,'GM','GMB',1,0,1),
(80,'GE','GEO',1,0,1),
(81,'DE','DEU',1,1,1),
(82,'GH','GHA',1,0,1),
(83,'GI','GIB',1,0,1),
(84,'GR','GRC',1,0,1),
(85,'GL','GRL',1,0,1),
(86,'GD','GRD',1,0,1),
(87,'GP','GLP',1,0,1),
(88,'GU','GUM',1,0,1),
(89,'GT','GTM',1,0,1),
(90,'GN','GIN',1,0,1),
(91,'GW','GNB',1,0,1),
(92,'GY','GUY',1,0,1),
(93,'HT','HTI',1,0,1),
(94,'HM','HMD',1,0,1),
(95,'HN','HND',1,0,1),
(96,'HK','HKG',1,0,1),
(97,'HU','HUN',1,0,1),
(98,'IS','ISL',1,0,1),
(99,'IN','IND',1,0,1),
(100,'ID','IDN',1,0,1),
(101,'IR','IRN',1,0,1),
(102,'IQ','IRQ',1,0,1),
(103,'IE','IRL',1,0,1),
(104,'IL','ISR',1,0,1),
(105,'IT','ITA',1,0,1),
(106,'JM','JAM',1,0,1),
(107,'JP','JPN',1,0,1),
(108,'JO','JOR',1,0,1),
(109,'KZ','KAZ',1,0,1),
(110,'KE','KEN',1,0,1),
(111,'KI','KIR',1,0,1),
(112,'KP','PRK',1,0,1),
(113,'KR','KOR',1,0,1),
(114,'KW','KWT',1,0,1),
(115,'KG','KGZ',1,0,1),
(116,'LA','LAO',1,0,1),
(117,'LV','LVA',1,0,1),
(118,'LB','LBN',1,0,1),
(119,'LS','LSO',1,0,1),
(120,'LR','LBR',1,0,1),
(121,'LY','LBY',1,0,1),
(122,'LI','LIE',1,0,1),
(123,'LT','LTU',1,0,1),
(124,'LU','LUX',1,0,1),
(125,'MO','MAC',1,0,1),
(126,'MK','MKD',1,0,1),
(127,'MG','MDG',1,0,1),
(128,'MW','MWI',1,0,1),
(129,'MY','MYS',1,0,1),
(130,'MV','MDV',1,0,1),
(131,'ML','MLI',1,0,1),
(132,'MT','MLT',1,0,1),
(133,'MH','MHL',1,0,1),
(134,'MQ','MTQ',1,0,1),
(135,'MR','MRT',1,0,1),
(136,'MU','MUS',1,0,1),
(137,'YT','MYT',1,0,1),
(138,'MX','MEX',1,0,1),
(139,'FM','FSM',1,0,1),
(140,'MD','MDA',1,0,1),
(141,'MC','MCO',1,0,1),
(142,'MN','MNG',1,0,1),
(143,'MS','MSR',1,0,1),
(144,'MA','MAR',1,0,1),
(145,'MZ','MOZ',1,0,1),
(146,'MM','MMR',1,0,1),
(147,'NA','NAM',1,0,1),
(148,'NR','NRU',1,0,1),
(149,'NP','NPL',1,0,1),
(150,'NL','NLD',1,0,1),
(151,'AN','ANT',1,0,1),
(152,'NC','NCL',1,0,1),
(153,'NZ','NZL',1,0,1),
(154,'NI','NIC',1,0,1),
(155,'NE','NER',1,0,1),
(156,'NG','NGA',1,0,1),
(157,'NU','NIU',1,0,1),
(158,'NF','NFK',1,0,1),
(159,'MP','MNP',1,0,1),
(160,'NO','NOR',1,0,1),
(161,'OM','OMN',1,0,1),
(162,'PK','PAK',1,0,1),
(163,'PW','PLW',1,0,1),
(164,'PA','PAN',1,0,1),
(165,'PG','PNG',1,0,1),
(166,'PY','PRY',1,0,1),
(167,'PE','PER',1,0,1),
(168,'PH','PHL',1,0,1),
(169,'PN','PCN',1,0,1),
(170,'PL','POL',1,0,1),
(171,'PT','PRT',1,0,1),
(172,'PR','PRI',1,0,1),
(173,'QA','QAT',1,0,1),
(174,'RE','REU',1,0,1),
(175,'RO','ROM',1,0,1),
(176,'RU','RUS',1,0,1),
(177,'RW','RWA',1,0,1),
(178,'KN','KNA',1,0,1),
(179,'LC','LCA',1,0,1),
(180,'VC','VCT',1,0,1),
(181,'WS','WSM',1,0,1),
(182,'SM','SMR',1,0,1),
(183,'ST','STP',1,0,1),
(184,'SA','SAU',1,0,1),
(185,'SN','SEN',1,0,1),
(186,'SC','SYC',1,0,1),
(187,'SL','SLE',1,0,1),
(188,'SG','SGP',1,0,1),
(189,'SK','SVK',1,0,1),
(190,'SI','SVN',1,0,1),
(191,'SB','SLB',1,0,1),
(192,'SO','SOM',1,0,1),
(193,'ZA','ZAF',1,0,1),
(194,'GS','SGS',1,0,1),
(195,'ES','ESP',1,0,1),
(196,'LK','LKA',1,0,1),
(197,'SH','SHN',1,0,1),
(198,'PM','SPM',1,0,1),
(199,'SD','SDN',1,0,1),
(200,'SR','SUR',1,0,1),
(201,'SJ','SJM',1,0,1),
(202,'SZ','SWZ',1,0,1),
(203,'SE','SWE',1,1,1),
(204,'CH','CHE',1,0,1),
(205,'SY','SYR',1,0,1),
(206,'TW','TWN',1,0,1),
(207,'TJ','TJK',1,0,1),
(208,'TZ','TZA',1,0,1),
(209,'TH','THA',1,0,1),
(210,'TG','TGO',1,0,1),
(211,'TK','TKL',1,0,1),
(212,'TO','TON',1,0,1),
(213,'TT','TTO',1,0,1),
(214,'TN','TUN',1,0,1),
(215,'TR','TUR',1,0,1),
(216,'TM','TKM',1,0,1),
(217,'TC','TCA',1,0,1),
(218,'TV','TUV',1,0,1),
(219,'UG','UGA',1,0,1),
(220,'UA','UKR',1,0,1),
(221,'AE','ARE',1,0,1),
(222,'GB','GBR',1,1,1),
(223,'US','USA',1,0,1),
(224,'UM','UMI',1,0,1),
(225,'UY','URY',1,0,1),
(226,'UZ','UZB',1,0,1),
(227,'VU','VUT',1,0,1),
(228,'VA','VAT',1,0,1),
(229,'VE','VEN',1,0,1),
(230,'VN','VNM',1,0,1),
(231,'VG','VGB',1,0,1),
(232,'VI','VIR',1,0,1),
(233,'WF','WLF',1,0,1),
(234,'EH','ESH',1,0,1),
(235,'YE','YEM',1,0,1),
(237,'CD','COD',1,0,1),
(238,'ZM','ZMB',1,0,1),
(239,'ZW','ZWE',1,0,1),
(242,'ME','MNE',1,0,1),
(243,'RS','SRB',1,0,1),
(244,'AX','ALA',1,0,1),
(245,'BQ','BES',1,0,1),
(246,'CW','CUW',1,0,1),
(247,'PS','PSE',1,0,1),
(248,'SS','SSD',1,0,1),
(249,'BL','BLM',1,0,1),
(250,'MF','MAF',1,0,1),
(251,'IC','ICA',1,0,1),
(252,'AC','ASC',1,0,1),
(253,'XK','UNK',1,0,1),
(254,'IM','IMN',1,0,1),
(255,'TA','SHN',1,0,1),
(256,'GG','GGY',1,0,1),
(257,'JE','JEY',1,0,1);
/*!40000 ALTER TABLE `oc_country` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_country_description`
--

DROP TABLE IF EXISTS `oc_country_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_country_description` (
  `country_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`country_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_country_description`
--

LOCK TABLES `oc_country_description` WRITE;
/*!40000 ALTER TABLE `oc_country_description` DISABLE KEYS */;
INSERT INTO `oc_country_description` VALUES
(244,2,'Aaland Islands'),
(1,2,'Afghanistan'),
(2,2,'Albania'),
(3,2,'Algeria'),
(4,2,'American Samoa'),
(5,2,'Andorra'),
(6,2,'Angola'),
(7,2,'Anguilla'),
(8,2,'Antarctica'),
(9,2,'Antigua and Barbuda'),
(10,2,'Argentina'),
(12,2,'Aruba'),
(252,2,'Ascension Island (British)'),
(13,2,'Australia'),
(14,2,'Austria'),
(17,2,'Bahrain'),
(18,2,'Bangladesh'),
(19,2,'Barbados'),
(21,2,'Belgium'),
(22,2,'Belize'),
(23,2,'Benin'),
(24,2,'Bermuda'),
(25,2,'Bhutan'),
(26,2,'Bolivia'),
(245,2,'Bonaire, Sint Eustatius and Saba'),
(27,2,'Bosnia and Herzegovina'),
(28,2,'Botswana'),
(29,2,'Bouvet Island'),
(30,2,'Brazil'),
(31,2,'British Indian Ocean Territory'),
(32,2,'Brunei'),
(33,2,'Bulgaria'),
(34,2,'Burkina Faso'),
(35,2,'Burundi'),
(36,2,'Cambodia'),
(37,2,'Cameroon'),
(38,2,'Canada'),
(251,2,'Canary Islands'),
(39,2,'Cape Verde'),
(40,2,'Cayman Islands'),
(41,2,'Central African Republic'),
(42,2,'Chad'),
(43,2,'Chile'),
(44,2,'China'),
(45,2,'Christmas Island'),
(46,2,'Cocos (Keeling) Islands'),
(47,2,'Colombia'),
(48,2,'Comoros'),
(49,2,'Congo'),
(50,2,'Cook Islands'),
(51,2,'Costa Rica'),
(52,2,'Cote D\'Ivoire'),
(53,2,'Croatia'),
(54,2,'Cuba'),
(246,2,'Curacao'),
(55,2,'Cyprus'),
(56,2,'Czech Republic'),
(237,2,'Democratic Republic of the Congo'),
(57,2,'Denmark'),
(58,2,'Djibouti'),
(59,2,'Dominica'),
(60,2,'Dominican Republic'),
(62,2,'Ecuador'),
(63,2,'Egypt'),
(64,2,'El Salvador'),
(65,2,'Equatorial Guinea'),
(66,2,'Eritrea'),
(67,2,'Estonia'),
(202,2,'Eswatini'),
(68,2,'Ethiopia'),
(69,2,'Falkland Islands (Malvinas)'),
(70,2,'Faroe Islands'),
(71,2,'Fiji'),
(72,2,'Finland'),
(74,2,'France, Metropolitan'),
(75,2,'French Guiana'),
(76,2,'French Polynesia'),
(77,2,'French Southern Territories'),
(78,2,'Gabon'),
(80,2,'Georgia'),
(81,2,'Germany'),
(82,2,'Ghana'),
(83,2,'Gibraltar'),
(84,2,'Greece'),
(85,2,'Greenland'),
(86,2,'Grenada'),
(87,2,'Guadeloupe'),
(88,2,'Guam'),
(89,2,'Guatemala'),
(256,2,'Guernsey'),
(90,2,'Guinea'),
(91,2,'Guinea-Bissau'),
(92,2,'Guyana'),
(93,2,'Haiti'),
(94,2,'Heard and Mc Donald Islands'),
(95,2,'Honduras'),
(96,2,'Hong Kong'),
(97,2,'Hungary'),
(98,2,'Iceland'),
(99,2,'India'),
(100,2,'Indonesia'),
(101,2,'Iran (Islamic Republic of)'),
(102,2,'Iraq'),
(103,2,'Ireland'),
(254,2,'Isle of Man'),
(104,2,'Israel'),
(105,2,'Italy'),
(106,2,'Jamaica'),
(107,2,'Japan'),
(257,2,'Jersey'),
(108,2,'Jordan'),
(109,2,'Kazakhstan'),
(110,2,'Kenya'),
(111,2,'Kiribati'),
(253,2,'Kosovo, Republic of'),
(114,2,'Kuwait'),
(116,2,'Lao People\'s Democratic Republic (the)'),
(117,2,'Latvia'),
(118,2,'Lebanon'),
(119,2,'Lesotho'),
(120,2,'Liberia'),
(121,2,'Libya'),
(122,2,'Liechtenstein'),
(123,2,'Lithuania'),
(124,2,'Luxembourg'),
(125,2,'Macau'),
(127,2,'Madagascar'),
(128,2,'Malawi'),
(129,2,'Malaysia'),
(130,2,'Maldives'),
(131,2,'Mali'),
(132,2,'Malta'),
(133,2,'Marshall Islands'),
(134,2,'Martinique'),
(135,2,'Mauritania'),
(136,2,'Mauritius'),
(137,2,'Mayotte'),
(138,2,'Mexico'),
(139,2,'Micronesia, Federated States of'),
(141,2,'Monaco'),
(142,2,'Mongolia'),
(242,2,'Montenegro'),
(143,2,'Montserrat'),
(144,2,'Morocco'),
(145,2,'Mozambique'),
(146,2,'Myanmar'),
(147,2,'Namibia'),
(148,2,'Nauru'),
(149,2,'Nepal'),
(150,2,'Netherlands'),
(151,2,'Netherlands Antilles'),
(152,2,'New Caledonia'),
(153,2,'New Zealand'),
(154,2,'Nicaragua'),
(155,2,'Niger'),
(156,2,'Nigeria'),
(157,2,'Niue'),
(158,2,'Norfolk Island'),
(112,2,'North Korea'),
(126,2,'North Macedonia'),
(159,2,'Northern Mariana Islands'),
(160,2,'Norway'),
(247,2,'Occupied Palestinian Territory'),
(161,2,'Oman'),
(162,2,'Pakistan'),
(163,2,'Palau'),
(164,2,'Panama'),
(165,2,'Papua New Guinea'),
(166,2,'Paraguay'),
(167,2,'Peru'),
(168,2,'Philippines'),
(169,2,'Pitcairn'),
(170,2,'Poland'),
(171,2,'Portugal'),
(172,2,'Puerto Rico'),
(173,2,'Qatar'),
(215,2,'Republic of Türkiye'),
(174,2,'Reunion'),
(175,2,'Romania'),
(177,2,'Rwanda'),
(178,2,'Saint Kitts and Nevis'),
(179,2,'Saint Lucia'),
(180,2,'Saint Vincent and the Grenadines'),
(181,2,'Samoa'),
(182,2,'San Marino'),
(183,2,'Sao Tome and Principe'),
(184,2,'Saudi Arabia'),
(185,2,'Senegal'),
(243,2,'Serbia'),
(186,2,'Seychelles'),
(187,2,'Sierra Leone'),
(188,2,'Singapore'),
(189,2,'Slovak Republic'),
(190,2,'Slovenia'),
(191,2,'Solomon Islands'),
(192,2,'Somalia'),
(193,2,'South Africa'),
(194,2,'South Georgia &amp; South Sandwich Islands'),
(113,2,'South Korea'),
(248,2,'South Sudan'),
(195,2,'Spain'),
(196,2,'Sri Lanka'),
(249,2,'St. Barthelemy'),
(197,2,'St. Helena'),
(250,2,'St. Martin (French part)'),
(198,2,'St. Pierre and Miquelon'),
(199,2,'Sudan'),
(200,2,'Suriname'),
(201,2,'Svalbard and Jan Mayen Islands'),
(203,2,'Sweden'),
(204,2,'Switzerland'),
(205,2,'Syrian Arab Republic'),
(206,2,'Taiwan'),
(208,2,'Tanzania, United Republic of'),
(209,2,'Thailand'),
(16,2,'The Bahamas'),
(79,2,'The Gambia'),
(61,2,'Timor-Leste'),
(210,2,'Togo'),
(211,2,'Tokelau'),
(212,2,'Tonga'),
(213,2,'Trinidad and Tobago'),
(255,2,'Tristan da Cunha'),
(214,2,'Tunisia'),
(217,2,'Turks and Caicos Islands'),
(218,2,'Tuvalu'),
(219,2,'Uganda'),
(220,2,'Ukraine'),
(221,2,'United Arab Emirates'),
(222,2,'United Kingdom'),
(223,2,'United States'),
(224,2,'United States Minor Outlying Islands'),
(225,2,'Uruguay'),
(227,2,'Vanuatu'),
(228,2,'Vatican City State (Holy See)'),
(229,2,'Venezuela'),
(230,2,'Viet Nam'),
(231,2,'Virgin Islands (British)'),
(232,2,'Virgin Islands (U.S.)'),
(233,2,'Wallis and Futuna Islands'),
(234,2,'Western Sahara'),
(235,2,'Yemen'),
(238,2,'Zambia'),
(239,2,'Zimbabwe'),
(15,2,'Азербайджан'),
(11,2,'Армения'),
(20,2,'Беларусь'),
(115,2,'Киргизия'),
(140,2,'Молдова'),
(176,2,'Российская Федерация'),
(207,2,'Таджикистан'),
(216,2,'Туркменистан'),
(226,2,'Узбекистан');
/*!40000 ALTER TABLE `oc_country_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_coupon`
--

DROP TABLE IF EXISTS `oc_coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_coupon` (
  `coupon_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) DEFAULT NULL,
  `code` varchar(20) DEFAULT NULL,
  `type` char(1) DEFAULT NULL,
  `discount` decimal(15,4) DEFAULT NULL,
  `logged` tinyint(1) DEFAULT 0,
  `shipping` tinyint(1) DEFAULT 0,
  `total` decimal(15,4) DEFAULT NULL,
  `date_start` date DEFAULT NULL,
  `date_end` date DEFAULT NULL,
  `uses_total` int(11) DEFAULT 0,
  `uses_customer` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`coupon_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_coupon`
--

LOCK TABLES `oc_coupon` WRITE;
/*!40000 ALTER TABLE `oc_coupon` DISABLE KEYS */;
INSERT INTO `oc_coupon` VALUES
(1,'-10% Discount','2222','P',10.0000,0,0,0.0000,'2014-01-01','2020-01-01',10,10,0,'2009-01-27 13:55:03'),
(2,'Free Shipping','3333','P',0.0000,0,1,100.0000,'2014-01-01','2014-02-01',10,10,0,'2009-03-14 21:13:53'),
(3,'-10.00 Discount','1111','F',10.0000,0,0,10.0000,'2014-01-01','2020-01-01',100000,10000,0,'2009-03-14 21:15:18');
/*!40000 ALTER TABLE `oc_coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_coupon_category`
--

DROP TABLE IF EXISTS `oc_coupon_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_coupon_category` (
  `coupon_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`coupon_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_coupon_category`
--

LOCK TABLES `oc_coupon_category` WRITE;
/*!40000 ALTER TABLE `oc_coupon_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_coupon_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_coupon_history`
--

DROP TABLE IF EXISTS `oc_coupon_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_coupon_history` (
  `coupon_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `coupon_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `amount` decimal(15,4) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`coupon_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_coupon_history`
--

LOCK TABLES `oc_coupon_history` WRITE;
/*!40000 ALTER TABLE `oc_coupon_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_coupon_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_coupon_product`
--

DROP TABLE IF EXISTS `oc_coupon_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_coupon_product` (
  `coupon_product_id` int(11) NOT NULL AUTO_INCREMENT,
  `coupon_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`coupon_product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_coupon_product`
--

LOCK TABLES `oc_coupon_product` WRITE;
/*!40000 ALTER TABLE `oc_coupon_product` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_coupon_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_cron`
--

DROP TABLE IF EXISTS `oc_cron`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_cron` (
  `cron_id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `cycle` varchar(12) DEFAULT NULL,
  `action` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`cron_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_cron`
--

LOCK TABLES `oc_cron` WRITE;
/*!40000 ALTER TABLE `oc_cron` DISABLE KEYS */;
INSERT INTO `oc_cron` VALUES
(1,'currency','Updates currency conversion values.','day','cron/currency',1,'2014-09-25 14:40:00','2014-09-25 14:40:00'),
(2,'gdpr','Deletes and send emails to customers who have requested their GPDR data to be deleted.','day','cron/gdpr',1,'2014-09-25 14:40:00','2014-09-25 14:40:00'),
(3,'subscription','Processes subscriptions by creating new orders, charging customers and sending mails to customers telling them that their subscription has been processed.','day','cron/subscription',0,'2014-09-25 14:40:00','2014-09-25 14:40:00');
/*!40000 ALTER TABLE `oc_cron` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_currency`
--

DROP TABLE IF EXISTS `oc_currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_currency` (
  `currency_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(32) DEFAULT NULL,
  `code` varchar(3) DEFAULT NULL,
  `symbol_left` varchar(12) DEFAULT NULL,
  `symbol_right` varchar(12) DEFAULT NULL,
  `decimal_place` int(1) DEFAULT 2,
  `value` double(15,8) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`currency_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_currency`
--

LOCK TABLES `oc_currency` WRITE;
/*!40000 ALTER TABLE `oc_currency` DISABLE KEYS */;
INSERT INTO `oc_currency` VALUES
(1,'Pound Sterling','GBP','£','',2,0.61250001,0,'2014-09-25 14:40:00'),
(2,'US Dollar','USD','$','',2,1.00000000,0,'2014-09-25 14:40:00'),
(3,'Euro','EUR','','€',2,0.78460002,0,'2014-09-25 14:40:00'),
(4,'Hong Kong Dollar','HKD','HK$','',2,7.82224000,0,'2018-02-16 12:00:00'),
(5,'Indian Rupee','INR','₹','',2,64.40000000,0,'2018-02-16 12:00:00'),
(6,'Российский рубль','RUB','','₽',2,56.40360000,0,'2018-02-16 12:00:00'),
(7,'Chinese Yuan Renminbi','CNY','¥','',2,6.34510000,0,'2018-02-16 12:00:00'),
(8,'Australian Dollar','AUD','$','',2,1.26544000,0,'2018-02-16 12:00:00'),
(9,'Тенге','KZT','',' ₸',0,1.00000000,1,'2026-12-12 14:57:54');
/*!40000 ALTER TABLE `oc_currency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_custom_field`
--

DROP TABLE IF EXISTS `oc_custom_field`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_custom_field` (
  `custom_field_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(32) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `validation` varchar(255) DEFAULT NULL,
  `location` varchar(10) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`custom_field_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_custom_field`
--

LOCK TABLES `oc_custom_field` WRITE;
/*!40000 ALTER TABLE `oc_custom_field` DISABLE KEYS */;
INSERT INTO `oc_custom_field` VALUES
(1,'select','','','account',0,1),
(2,'radio','','','account',0,2),
(3,'checkbox','','','account',0,3),
(4,'text','','','account',0,4),
(5,'textarea','','','account',0,5),
(6,'file','','','account',0,6),
(7,'date','','','account',0,7),
(8,'time','','','account',0,8),
(9,'datetime','','','account',0,9),
(11,'checkbox','','','address',0,3),
(12,'time','','','address',0,8),
(13,'date','','','address',0,7),
(14,'datetime','','','address',0,9),
(15,'file','','','address',0,6),
(16,'radio','','','address',0,2),
(17,'select','','','address',0,1),
(18,'text','','','address',0,4),
(19,'textarea','','','address',0,5),
(20,'checkbox','','','affiliate',0,3),
(21,'date','','','affiliate',0,8),
(22,'datetime','','','affiliate',0,9),
(23,'file','','','affiliate',0,6),
(24,'radio','','','affiliate',0,2),
(25,'select','','','affiliate',0,1),
(26,'text','','','affiliate',0,4),
(27,'textarea','','','affiliate',0,5),
(28,'time','','','affiliate',0,8);
/*!40000 ALTER TABLE `oc_custom_field` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_custom_field_customer_group`
--

DROP TABLE IF EXISTS `oc_custom_field_customer_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_custom_field_customer_group` (
  `custom_field_id` int(11) NOT NULL,
  `customer_group_id` int(11) NOT NULL,
  `required` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`custom_field_id`,`customer_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_custom_field_customer_group`
--

LOCK TABLES `oc_custom_field_customer_group` WRITE;
/*!40000 ALTER TABLE `oc_custom_field_customer_group` DISABLE KEYS */;
INSERT INTO `oc_custom_field_customer_group` VALUES
(1,1,1),
(2,1,1),
(3,1,1),
(4,1,1),
(5,1,1),
(6,1,1),
(7,1,1),
(8,1,1),
(9,1,1),
(11,1,1),
(12,1,1),
(13,1,1),
(14,1,1),
(15,1,1),
(16,1,1),
(17,1,1),
(18,1,1),
(19,1,1),
(20,1,1),
(21,1,1),
(22,1,1),
(23,1,1),
(24,1,1),
(25,1,1),
(26,1,1),
(27,1,1),
(28,1,1);
/*!40000 ALTER TABLE `oc_custom_field_customer_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_custom_field_description`
--

DROP TABLE IF EXISTS `oc_custom_field_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_custom_field_description` (
  `custom_field_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`custom_field_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_custom_field_description`
--

LOCK TABLES `oc_custom_field_description` WRITE;
/*!40000 ALTER TABLE `oc_custom_field_description` DISABLE KEYS */;
INSERT INTO `oc_custom_field_description` VALUES
(1,2,'Список'),
(2,2,'Переключатель'),
(3,2,'Флажок'),
(4,2,'Текст'),
(5,2,'Текстовая область'),
(6,2,'Файл'),
(7,2,'Дата'),
(8,2,'Время'),
(9,2,'Дата и время'),
(11,2,'Флажок'),
(12,2,'Время'),
(13,2,'Дата'),
(14,2,'Дата и время'),
(15,2,'Файл'),
(16,2,'Переключатель'),
(17,2,'Список'),
(18,2,'Текст'),
(19,2,'Текстовая область'),
(20,2,'Флажок'),
(21,2,'Дата'),
(22,2,'Дата и время'),
(23,2,'Файл'),
(24,2,'Переключатель'),
(25,2,'Список'),
(26,2,'Текст'),
(27,2,'Текстовая область'),
(28,2,'Время');
/*!40000 ALTER TABLE `oc_custom_field_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_custom_field_value`
--

DROP TABLE IF EXISTS `oc_custom_field_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_custom_field_value` (
  `custom_field_value_id` int(11) NOT NULL AUTO_INCREMENT,
  `custom_field_id` int(11) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`custom_field_value_id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_custom_field_value`
--

LOCK TABLES `oc_custom_field_value` WRITE;
/*!40000 ALTER TABLE `oc_custom_field_value` DISABLE KEYS */;
INSERT INTO `oc_custom_field_value` VALUES
(1,1,1),
(2,1,2),
(3,1,3),
(4,2,1),
(5,2,2),
(6,2,3),
(7,3,1),
(8,3,2),
(9,3,3),
(20,11,1),
(21,11,2),
(22,11,3),
(32,16,1),
(33,16,2),
(34,16,3),
(35,17,1),
(36,17,2),
(37,17,3),
(38,20,1),
(39,20,2),
(40,20,3),
(41,24,1),
(42,24,2),
(43,24,3),
(44,25,0),
(45,25,0),
(46,25,0);
/*!40000 ALTER TABLE `oc_custom_field_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_custom_field_value_description`
--

DROP TABLE IF EXISTS `oc_custom_field_value_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_custom_field_value_description` (
  `custom_field_value_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `custom_field_id` int(11) DEFAULT NULL,
  `name` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`custom_field_value_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_custom_field_value_description`
--

LOCK TABLES `oc_custom_field_value_description` WRITE;
/*!40000 ALTER TABLE `oc_custom_field_value_description` DISABLE KEYS */;
INSERT INTO `oc_custom_field_value_description` VALUES
(1,2,1,'Test 1'),
(2,2,1,'test 2'),
(3,2,1,'Test 3'),
(4,2,2,'Test 1'),
(5,2,2,'Test 2'),
(6,2,2,'Test 3'),
(7,2,3,'Test 1'),
(8,2,3,'Test 2'),
(9,2,3,'Test 3'),
(20,2,11,'Test 1'),
(21,2,11,'Test 2'),
(22,2,11,'Test 3'),
(32,2,16,'Test 1'),
(33,2,16,'Test 2'),
(34,2,16,'Test 3'),
(35,2,17,'Test 1'),
(36,2,17,'Test 2'),
(37,2,17,'Test 3'),
(38,2,20,'Test 1'),
(39,2,20,'Test 2'),
(40,2,20,'Test 3'),
(41,2,24,'Test 1'),
(42,2,24,'Test 2'),
(43,2,24,'Test 3'),
(44,2,25,'Test 1'),
(45,2,25,'Test 2'),
(46,2,25,'Test 3');
/*!40000 ALTER TABLE `oc_custom_field_value_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer`
--

DROP TABLE IF EXISTS `oc_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_group_id` int(11) DEFAULT 0,
  `store_id` int(11) DEFAULT 0,
  `language_id` int(11) DEFAULT 0,
  `firstname` varchar(32) DEFAULT NULL,
  `lastname` varchar(32) DEFAULT NULL,
  `email` varchar(96) DEFAULT NULL,
  `telephone` varchar(32) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `custom_field` text DEFAULT NULL,
  `newsletter` tinyint(1) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `safe` tinyint(1) DEFAULT 0,
  `commenter` tinyint(1) DEFAULT 0,
  `token` text DEFAULT NULL,
  `code` varchar(40) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer`
--

LOCK TABLES `oc_customer` WRITE;
/*!40000 ALTER TABLE `oc_customer` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_affiliate`
--

DROP TABLE IF EXISTS `oc_customer_affiliate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_affiliate` (
  `customer_id` int(11) NOT NULL,
  `company` varchar(60) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `tracking` varchar(64) DEFAULT NULL,
  `balance` decimal(15,4) DEFAULT NULL,
  `commission` decimal(4,2) DEFAULT 0.00,
  `tax` varchar(64) DEFAULT NULL,
  `payment_method` varchar(6) DEFAULT NULL,
  `cheque` varchar(100) DEFAULT NULL,
  `paypal` varchar(64) DEFAULT NULL,
  `bank_name` varchar(64) DEFAULT NULL,
  `bank_branch_number` varchar(64) DEFAULT NULL,
  `bank_swift_code` varchar(64) DEFAULT NULL,
  `bank_account_name` varchar(64) DEFAULT NULL,
  `bank_account_number` varchar(64) DEFAULT NULL,
  `custom_field` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_affiliate`
--

LOCK TABLES `oc_customer_affiliate` WRITE;
/*!40000 ALTER TABLE `oc_customer_affiliate` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_affiliate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_affiliate_report`
--

DROP TABLE IF EXISTS `oc_customer_affiliate_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_affiliate_report` (
  `customer_affiliate_report_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `country` varchar(2) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_affiliate_report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_affiliate_report`
--

LOCK TABLES `oc_customer_affiliate_report` WRITE;
/*!40000 ALTER TABLE `oc_customer_affiliate_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_affiliate_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_approval`
--

DROP TABLE IF EXISTS `oc_customer_approval`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_approval` (
  `customer_approval_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `type` varchar(9) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_approval_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_approval`
--

LOCK TABLES `oc_customer_approval` WRITE;
/*!40000 ALTER TABLE `oc_customer_approval` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_approval` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_authorize`
--

DROP TABLE IF EXISTS `oc_customer_authorize`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_authorize` (
  `customer_authorize_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `token` varchar(96) DEFAULT NULL,
  `total` int(1) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_expire` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_authorize_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_authorize`
--

LOCK TABLES `oc_customer_authorize` WRITE;
/*!40000 ALTER TABLE `oc_customer_authorize` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_authorize` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_group`
--

DROP TABLE IF EXISTS `oc_customer_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_group` (
  `customer_group_id` int(11) NOT NULL AUTO_INCREMENT,
  `approval` int(1) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`customer_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_group`
--

LOCK TABLES `oc_customer_group` WRITE;
/*!40000 ALTER TABLE `oc_customer_group` DISABLE KEYS */;
INSERT INTO `oc_customer_group` VALUES
(1,0,1),
(2,0,2),
(3,1,3);
/*!40000 ALTER TABLE `oc_customer_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_group_description`
--

DROP TABLE IF EXISTS `oc_customer_group_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_group_description` (
  `customer_group_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`customer_group_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_group_description`
--

LOCK TABLES `oc_customer_group_description` WRITE;
/*!40000 ALTER TABLE `oc_customer_group_description` DISABLE KEYS */;
INSERT INTO `oc_customer_group_description` VALUES
(1,2,'По умолчанию','Группа покупателей по умолчанию'),
(2,2,'Розница','Розничные покупатели'),
(3,2,'Опт','Оптовые покупатели');
/*!40000 ALTER TABLE `oc_customer_group_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_history`
--

DROP TABLE IF EXISTS `oc_customer_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_history` (
  `customer_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_history`
--

LOCK TABLES `oc_customer_history` WRITE;
/*!40000 ALTER TABLE `oc_customer_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_ip`
--

DROP TABLE IF EXISTS `oc_customer_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_ip` (
  `customer_ip_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `country` varchar(2) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_ip_id`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_ip`
--

LOCK TABLES `oc_customer_ip` WRITE;
/*!40000 ALTER TABLE `oc_customer_ip` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_ip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_login`
--

DROP TABLE IF EXISTS `oc_customer_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_login` (
  `customer_login_id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(96) DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  `total` int(4) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_login_id`),
  KEY `email` (`email`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_login`
--

LOCK TABLES `oc_customer_login` WRITE;
/*!40000 ALTER TABLE `oc_customer_login` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_online`
--

DROP TABLE IF EXISTS `oc_customer_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_online` (
  `ip` varchar(40) NOT NULL,
  `customer_id` int(11) DEFAULT 0,
  `url` text DEFAULT NULL,
  `referer` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_online`
--

LOCK TABLES `oc_customer_online` WRITE;
/*!40000 ALTER TABLE `oc_customer_online` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_online` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_reward`
--

DROP TABLE IF EXISTS `oc_customer_reward`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_reward` (
  `customer_reward_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT 0,
  `order_id` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `points` int(8) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_reward_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_reward`
--

LOCK TABLES `oc_customer_reward` WRITE;
/*!40000 ALTER TABLE `oc_customer_reward` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_reward` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_search`
--

DROP TABLE IF EXISTS `oc_customer_search`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_search` (
  `customer_search_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `language_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT 0,
  `keyword` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `sub_category` tinyint(1) DEFAULT NULL,
  `description` tinyint(1) DEFAULT NULL,
  `products` int(11) DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_search_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_search`
--

LOCK TABLES `oc_customer_search` WRITE;
/*!40000 ALTER TABLE `oc_customer_search` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_search` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_token`
--

DROP TABLE IF EXISTS `oc_customer_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_token` (
  `customer_token_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `code` text DEFAULT NULL,
  `type` varchar(10) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_token`
--

LOCK TABLES `oc_customer_token` WRITE;
/*!40000 ALTER TABLE `oc_customer_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_transaction`
--

DROP TABLE IF EXISTS `oc_customer_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_transaction` (
  `customer_transaction_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT 0,
  `description` text DEFAULT NULL,
  `amount` decimal(15,4) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_transaction`
--

LOCK TABLES `oc_customer_transaction` WRITE;
/*!40000 ALTER TABLE `oc_customer_transaction` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_customer_wishlist`
--

DROP TABLE IF EXISTS `oc_customer_wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_wishlist` (
  `customer_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `product_id` int(11) NOT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_id`,`store_id`,`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_customer_wishlist`
--

LOCK TABLES `oc_customer_wishlist` WRITE;
/*!40000 ALTER TABLE `oc_customer_wishlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_customer_wishlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_download`
--

DROP TABLE IF EXISTS `oc_download`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_download` (
  `download_id` int(11) NOT NULL AUTO_INCREMENT,
  `filename` varchar(160) DEFAULT NULL,
  `mask` varchar(128) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`download_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_download`
--

LOCK TABLES `oc_download` WRITE;
/*!40000 ALTER TABLE `oc_download` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_download` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_download_description`
--

DROP TABLE IF EXISTS `oc_download_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_download_description` (
  `download_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`download_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_download_description`
--

LOCK TABLES `oc_download_description` WRITE;
/*!40000 ALTER TABLE `oc_download_description` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_download_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_download_report`
--

DROP TABLE IF EXISTS `oc_download_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_download_report` (
  `download_report_id` int(11) NOT NULL AUTO_INCREMENT,
  `download_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `country` varchar(2) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`download_report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_download_report`
--

LOCK TABLES `oc_download_report` WRITE;
/*!40000 ALTER TABLE `oc_download_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_download_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_event`
--

DROP TABLE IF EXISTS `oc_event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_event` (
  `event_id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `trigger` text DEFAULT NULL,
  `action` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `sort_order` int(3) DEFAULT 1,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_event`
--

LOCK TABLES `oc_event` WRITE;
/*!40000 ALTER TABLE `oc_event` DISABLE KEYS */;
INSERT INTO `oc_event` VALUES
(1,'activity_customer_add','Adds new customer entry in the activity log.','catalog/model/account/customer.addCustomer/after','event/activity.addCustomer',1,1),
(2,'activity_customer_edit','Adds edit customer entry in the activity log.','catalog/model/account/customer.editCustomer/after','event/activity.editCustomer',1,1),
(3,'activity_customer_password','Adds edit password entry in the activity log.','catalog/model/account/customer.editPassword/after','event/activity.editPassword',1,1),
(4,'activity_customer_forgotten','Adds forgotten password entry in the activity log.','catalog/model/account/customer.addToken/after','event/activity.forgotten',1,1),
(5,'activity_customer_login','Adds edit customer entry in the activity log.','catalog/model/account/customer.deleteLoginAttempts/after','event/activity.login',1,1),
(6,'activity_customer_transaction','Adds edit customer entry in the activity log.','catalog/model/account/customer.addTransaction/after','event/activity.addTransaction',1,1),
(7,'activity_address_add','Adds new address entry in the activity log.','catalog/model/account/address.addAddress/after','event/activity.addAddress',1,1),
(8,'activity_address_edit','Adds edit address entry in the activity log.','catalog/model/account/address.editAddress/after','event/activity.editAddress',1,1),
(9,'activity_address_delete','Adds delete address entry in the activity log.','catalog/model/account/address.deleteAddress/after','event/activity.deleteAddress',1,1),
(10,'activity_affiliate_add','Adds new affiliate entry in the activity log.','catalog/model/account/affiliate.addAffiliate/after','event/activity.addAffiliate',1,1),
(11,'activity_affiliate_edit','Adds edit affiliate entry in the activity log.','catalog/model/account/affiliate.editAffiliate/after','event/activity.editAffiliate',1,1),
(12,'activity_order_add','Adds new order entry in the activity log.','catalog/model/checkout/order.addHistory/before','event/activity.addHistory',1,1),
(13,'activity_return_add','Adds new return entry in the activity log.','catalog/model/account/returns.addReturn/after','event/activity.addReturn',1,1),
(14,'mail_customer_add','Sends mail to newly registered customers.','catalog/model/account/customer.addCustomer/after','mail/register',1,1),
(15,'mail_customer_alert','Sends alert mail to store owner when a new customer registers.','catalog/model/account/customer.addCustomer/after','mail/register.alert',1,1),
(16,'mail_customer_transaction','Sends mail to the customer when their transaction balance is updated.','catalog/model/account/customer.addTransaction/after','mail/transaction',1,1),
(17,'mail_customer_forgotten','Sends mail to customers who have forgotten their password.','catalog/model/account/customer.addToken/after','mail/forgotten',1,1),
(18,'mail_customer_authorize','Sends mail login code to customers email to authorize login from a new device.','catalog/controller/account/authorize.send/after','mail/authorize',1,1),
(19,'mail_customer_authorize_reset','Sends reset link to user who`s account is locked out after 3 wrong authorize code login attempts.','catalog/model/account/customer.addToken/after','mail/authorize.reset',1,1),
(20,'mail_affiliate_add','Sends mail to newly registered affiliates.','catalog/model/account/affiliate.addAffiliate/after','mail/affiliate',1,1),
(21,'mail_affiliate_alert','Sends mail to new customers.','catalog/model/account/affiliate.addAffiliate/after','mail/affiliate.alert',1,1),
(22,'mail_order','Sends mail to customer when they make an order.','catalog/model/checkout/order.addHistory/before','mail/order',1,1),
(23,'mail_order_alert','Sends alert mail to new store owner when a new order is made.','catalog/model/checkout/order.addHistory/before','mail/order.alert',1,1),
(24,'mail_gdpr','Sends mail to customers who have requested their data exported or deleted.','catalog/model/account/gdpr.addGdpr/after','mail/gdpr',1,1),
(25,'mail_gdpr_delete','Sends mail to customers to let them know their GDPR data has been deleted.','catalog/model/account/gdpr.editStatus/after','mail/gdpr.remove',1,1),
(26,'mail_review','Sends mail to store owner that a new review has been submitted.','catalog/model/catalog/review.addReview/after','mail/review',1,1),
(27,'mail_subscription','Sends mail to store owner that a new subscription has been created.','catalog/model/checkout/subscription.addSubscription/after','mail/subscription',1,1),
(28,'statistics_review_add','Updates review statistics when a new review is added.','catalog/model/catalog/review.addReview/after','event/statistics.addReview',1,1),
(29,'statistics_return_add','Updates return statistics when a new return is added.','catalog/model/account/returns.addReturn/after','event/statistics.addReturn',1,1),
(30,'statistics_return_delete','Updates return statistics when a return is deleted.','admin/model/sale/returns.deleteReturn/after','event/statistics.deleteReturn',1,1),
(31,'statistics_order_history','Updates order status statistics when a order has been updated.','catalog/model/checkout/order.addHistory/before','event/statistics.addHistory',1,1),
(32,'admin_currency_add','Updates currencies when a new currency is added.','admin/model/localisation/currency.addCurrency/after','event/currency',1,1),
(33,'admin_currency_edit','Updates currencies when a currency is edited.','admin/model/localisation/currency.editCurrency/after','event/currency',1,1),
(34,'admin_currency_setting','Updates currencies when settings are saved.','admin/model/setting/setting.editSetting/after','event/currency',1,1),
(35,'admin_mail_gdpr','Sends approval or denial mail to customer who requested GDPR data export or deletion.','admin/model/customer/gdpr.editStatus/after','mail/gdpr',1,1),
(36,'admin_mail_affiliate_approve','Sends mail to the affiliate when their account is approved.','admin/model/customer/customer_approval.approveAffiliate/after','mail/affiliate.approve',1,1),
(37,'admin_mail_affiliate_deny','Sends mail to the affiliate when their account is denied.','admin/model/customer/customer_approval.denyAffiliate/after','mail/affiliate.deny',1,1),
(38,'admin_mail_customer_approve','Sends mail to the customer when their account is approved.','admin/model/customer/customer_approval.approveCustomer/after','mail/customer.approve',1,1),
(39,'admin_mail_customer_deny','Sends mail to the customer when their account is denied.','admin/model/customer/customer_approval.denyCustomer/after','mail/customer.deny',1,1),
(40,'admin_mail_customer_transaction','Sends mail to the customer when their transaction balance is updated.','admin/model/customer/customer.addTransaction/after','mail/transaction',1,1),
(41,'admin_mail_reward','Sends mail to the customer when their reward balance is updated.','admin/model/customer/customer.addReward/after','mail/reward',1,1),
(42,'admin_mail_return','Sends mail to customer when their return status is changed.','admin/model/sale/returns.addHistory/after','mail/returns',1,1),
(43,'admin_mail_user_forgotten','Sends mail to users who have forgotten their password.','admin/model/user/user.addToken/after','mail/forgotten',1,1),
(44,'admin_mail_user_authorize','Sends mail login code to users email to authorize login from a new device.','admin/controller/common/authorize.send/after','mail/authorize',1,1),
(45,'admin_mail_user_authorize_reset','Sends reset link to user who`s account is locked out after 3 wrong authorize code login attempts.','admin/model/user/user.addToken/after','mail/authorize.reset',1,1),
(74,'nordly_view_template','NORDLY theme hook','catalog/view/*/before','extension/nordly/event/theme.onView',1,1),
(75,'nordly_view_header','NORDLY theme hook','catalog/view/common/header/before','extension/nordly/event/theme.onHeader',1,2),
(76,'nordly_view_footer','NORDLY theme hook','catalog/view/common/footer/before','extension/nordly/event/theme.onFooter',1,2),
(77,'nordly_view_home','NORDLY theme hook','catalog/view/common/home/before','extension/nordly/event/theme.onHome',1,2),
(78,'nordly_view_thumb','NORDLY theme hook','catalog/view/product/thumb/before','extension/nordly/event/theme.onThumb',1,2),
(79,'nordly_view_product','NORDLY theme hook','catalog/view/product/product/before','extension/nordly/event/theme.onProduct',1,2),
(80,'nordly_view_register','NORDLY theme hook','catalog/view/checkout/register/before','extension/nordly/event/theme.onCheckoutRegister',1,2),
(81,'nordly_ctrl_success','NORDLY theme hook','catalog/controller/checkout/success/before','extension/nordly/event/theme.onCheckoutSuccessController',1,1),
(82,'nordly_view_success','NORDLY theme hook','catalog/view/common/success/before','extension/nordly/event/theme.onSuccessView',1,2),
(83,'nordly_mail_log','NORDLY theme hook','catalog/model/checkout/order.addHistory/before','extension/nordly/event/theme.onOrderHistory',1,2),
(84,'nordly_lang_pickup','NORDLY theme hook','catalog/language/extension/opencart/shipping/pickup/after','extension/nordly/event/theme.onShippingLanguage',1,1),
(85,'nordly_lang_flat','NORDLY theme hook','catalog/language/extension/opencart/shipping/flat/after','extension/nordly/event/theme.onShippingLanguage',1,1),
(86,'nordly_lang_cod','NORDLY theme hook','catalog/language/extension/opencart/payment/cod/after','extension/nordly/event/theme.onPaymentLanguage',1,1),
(87,'nordly_lang_bank','NORDLY theme hook','catalog/language/extension/opencart/payment/bank_transfer/after','extension/nordly/event/theme.onPaymentLanguage',1,1);
/*!40000 ALTER TABLE `oc_event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_extension`
--

DROP TABLE IF EXISTS `oc_extension`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_extension` (
  `extension_id` int(11) NOT NULL AUTO_INCREMENT,
  `extension` varchar(255) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  `code` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`extension_id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_extension`
--

LOCK TABLES `oc_extension` WRITE;
/*!40000 ALTER TABLE `oc_extension` DISABLE KEYS */;
INSERT INTO `oc_extension` VALUES
(1,'opencart','currency','ecb'),
(2,'opencart','module','featured'),
(3,'opencart','module','banner'),
(4,'opencart','payment','cod'),
(5,'opencart','payment','free_checkout'),
(6,'opencart','module','category'),
(7,'opencart','module','account'),
(8,'opencart','module','topic'),
(9,'opencart','shipping','flat'),
(10,'opencart','theme','basic'),
(11,'opencart','total','credit'),
(12,'opencart','total','shipping'),
(13,'opencart','total','sub_total'),
(14,'opencart','total','tax'),
(15,'opencart','total','total'),
(16,'opencart','total','handling'),
(17,'opencart','total','low_order_fee'),
(18,'opencart','total','coupon'),
(19,'opencart','total','reward'),
(20,'opencart','dashboard','activity'),
(21,'opencart','dashboard','sale'),
(22,'opencart','dashboard','recent'),
(23,'opencart','dashboard','order'),
(24,'opencart','dashboard','online'),
(25,'opencart','dashboard','map'),
(26,'opencart','dashboard','customer'),
(27,'opencart','dashboard','chart'),
(28,'opencart','report','sale_coupon'),
(29,'opencart','report','customer_search'),
(30,'opencart','report','customer_transaction'),
(31,'opencart','report','product_purchased'),
(32,'opencart','report','product_viewed'),
(33,'opencart','report','sale_return'),
(34,'opencart','report','sale_order'),
(35,'opencart','report','sale_shipping'),
(36,'opencart','report','sale_tax'),
(37,'opencart','report','customer_activity'),
(38,'opencart','report','customer_order'),
(39,'opencart','report','customer_reward'),
(40,'opencart','report','marketing'),
(41,'opencart','report','subscription'),
(42,'opencart','report','customer'),
(43,'ocn_language_russian','language','russian'),
(44,'opencart','shipping','pickup'),
(45,'opencart','payment','bank_transfer'),
(46,'opencart','module','filter'),
(47,'nordly','theme','nordly');
/*!40000 ALTER TABLE `oc_extension` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_extension_install`
--

DROP TABLE IF EXISTS `oc_extension_install`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_extension_install` (
  `extension_install_id` int(11) NOT NULL AUTO_INCREMENT,
  `extension_id` int(11) DEFAULT 0,
  `extension_download_id` int(11) DEFAULT 0,
  `name` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `version` varchar(255) DEFAULT NULL,
  `author` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`extension_install_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_extension_install`
--

LOCK TABLES `oc_extension_install` WRITE;
/*!40000 ALTER TABLE `oc_extension_install` DISABLE KEYS */;
INSERT INTO `oc_extension_install` VALUES
(1,0,0,'OpenCart Default Extensions','This extension contains all the default extensions for modules, currencies, payment methods, shipping methods, anti-fraud, themes, order totals and reports.','opencart','1.0','OpenCart Ltd','http://www.opencart.com',1,'2020-08-29 15:35:39'),
(2,0,0,'[OCN] OpenCart Language Russian','Russian Language for Opencart by OCN','ocn_language_russian','4.1.0.4.RE8','Hkr','https://github.com/ruOpenCart/opencart-language-russian-4',1,'2020-08-29 15:35:39'),
(5,0,0,'NORDLY Theme','Минималистичная тема в стиле Scandinavian Minimalism / Japandi для NORDLY','nordly','1.0.0','NORDLY','http://localhost:8080/',1,'2026-12-12 14:57:54');
/*!40000 ALTER TABLE `oc_extension_install` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_extension_path`
--

DROP TABLE IF EXISTS `oc_extension_path`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_extension_path` (
  `extension_path_id` int(11) NOT NULL AUTO_INCREMENT,
  `extension_install_id` int(11) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`extension_path_id`),
  KEY `path` (`path`)
) ENGINE=InnoDB AUTO_INCREMENT=399 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_extension_path`
--

LOCK TABLES `oc_extension_path` WRITE;
/*!40000 ALTER TABLE `oc_extension_path` DISABLE KEYS */;
INSERT INTO `oc_extension_path` VALUES
(1,1,'opencart'),
(2,1,'opencart/admin'),
(3,1,'opencart/admin/controller'),
(4,1,'opencart/admin/controller/analytics'),
(5,1,'opencart/admin/controller/analytics/index.html'),
(6,1,'opencart/admin/controller/captcha'),
(7,1,'opencart/admin/controller/captcha/basic.php'),
(8,1,'opencart/admin/controller/currency'),
(9,1,'opencart/admin/controller/currency/ecb.php'),
(10,1,'opencart/admin/controller/currency/fixer.php'),
(11,1,'opencart/admin/controller/dashboard'),
(12,1,'opencart/admin/controller/dashboard/activity.php'),
(13,1,'opencart/admin/controller/dashboard/chart.php'),
(14,1,'opencart/admin/controller/dashboard/customer.php'),
(15,1,'opencart/admin/controller/dashboard/map.php'),
(16,1,'opencart/admin/controller/dashboard/online.php'),
(17,1,'opencart/admin/controller/dashboard/order.php'),
(18,1,'opencart/admin/controller/dashboard/recent.php'),
(19,1,'opencart/admin/controller/dashboard/sale.php'),
(20,1,'opencart/admin/controller/feed'),
(21,1,'opencart/admin/controller/feed/index.html'),
(22,1,'opencart/admin/controller/fraud'),
(23,1,'opencart/admin/controller/fraud/ip.php'),
(24,1,'opencart/admin/controller/module'),
(25,1,'opencart/admin/controller/module/account.php'),
(26,1,'opencart/admin/controller/module/banner.php'),
(27,1,'opencart/admin/controller/module/bestseller.php'),
(28,1,'opencart/admin/controller/module/category.php'),
(29,1,'opencart/admin/controller/module/featured.php'),
(30,1,'opencart/admin/controller/module/filter.php'),
(31,1,'opencart/admin/controller/module/html.php'),
(32,1,'opencart/admin/controller/module/information.php'),
(33,1,'opencart/admin/controller/module/latest.php'),
(34,1,'opencart/admin/controller/module/special.php'),
(35,1,'opencart/admin/controller/module/store.php'),
(36,1,'opencart/admin/controller/payment'),
(37,1,'opencart/admin/controller/payment/bank_transfer.php'),
(38,1,'opencart/admin/controller/payment/cheque.php'),
(39,1,'opencart/admin/controller/payment/cod.php'),
(40,1,'opencart/admin/controller/payment/free_checkout.php'),
(41,1,'opencart/admin/controller/report'),
(42,1,'opencart/admin/controller/report/customer.php'),
(43,1,'opencart/admin/controller/report/customer_activity.php'),
(44,1,'opencart/admin/controller/report/customer_order.php'),
(45,1,'opencart/admin/controller/report/customer_reward.php'),
(46,1,'opencart/admin/controller/report/customer_search.php'),
(47,1,'opencart/admin/controller/report/subscription.php'),
(48,1,'opencart/admin/controller/report/customer_transaction.php'),
(49,1,'opencart/admin/controller/report/marketing.php'),
(50,1,'opencart/admin/controller/report/product_purchased.php'),
(51,1,'opencart/admin/controller/report/product_viewed.php'),
(52,1,'opencart/admin/controller/report/sale_coupon.php'),
(53,1,'opencart/admin/controller/report/sale_order.php'),
(54,1,'opencart/admin/controller/report/sale_return.php'),
(55,1,'opencart/admin/controller/report/sale_shipping.php'),
(56,1,'opencart/admin/controller/report/sale_tax.php'),
(57,1,'opencart/admin/controller/shipping'),
(58,1,'opencart/admin/controller/shipping/flat.php'),
(59,1,'opencart/admin/controller/shipping/free.php'),
(60,1,'opencart/admin/controller/shipping/item.php'),
(61,1,'opencart/admin/controller/shipping/pickup.php'),
(62,1,'opencart/admin/controller/shipping/weight.php'),
(63,1,'opencart/admin/controller/theme'),
(64,1,'opencart/admin/controller/theme/basic.php'),
(65,1,'opencart/admin/controller/total'),
(66,1,'opencart/admin/controller/total/coupon.php'),
(67,1,'opencart/admin/controller/total/credit.php'),
(68,1,'opencart/admin/controller/total/handling.php'),
(69,1,'opencart/admin/controller/total/low_order_fee.php'),
(70,1,'opencart/admin/controller/total/reward.php'),
(71,1,'opencart/admin/controller/total/shipping.php'),
(72,1,'opencart/admin/controller/total/sub_total.php'),
(73,1,'opencart/admin/controller/total/tax.php'),
(74,1,'opencart/admin/controller/total/total.php'),
(75,1,'opencart/admin/language'),
(76,1,'opencart/admin/language/en-gb'),
(77,1,'opencart/admin/language/en-gb/captcha'),
(78,1,'opencart/admin/language/en-gb/captcha/basic.php'),
(79,1,'opencart/admin/language/en-gb/currency'),
(80,1,'opencart/admin/language/en-gb/currency/ecb.php'),
(81,1,'opencart/admin/language/en-gb/currency/fixer.php'),
(82,1,'opencart/admin/language/en-gb/dashboard'),
(83,1,'opencart/admin/language/en-gb/dashboard/activity.php'),
(84,1,'opencart/admin/language/en-gb/dashboard/chart.php'),
(85,1,'opencart/admin/language/en-gb/dashboard/customer.php'),
(86,1,'opencart/admin/language/en-gb/dashboard/map.php'),
(87,1,'opencart/admin/language/en-gb/dashboard/online.php'),
(88,1,'opencart/admin/language/en-gb/dashboard/order.php'),
(89,1,'opencart/admin/language/en-gb/dashboard/recent.php'),
(90,1,'opencart/admin/language/en-gb/dashboard/sale.php'),
(91,1,'opencart/admin/language/en-gb/fraud'),
(92,1,'opencart/admin/language/en-gb/fraud/ip.php'),
(93,1,'opencart/admin/language/en-gb/module'),
(94,1,'opencart/admin/language/en-gb/module/account.php'),
(95,1,'opencart/admin/language/en-gb/module/banner.php'),
(96,1,'opencart/admin/language/en-gb/module/bestseller.php'),
(97,1,'opencart/admin/language/en-gb/module/category.php'),
(98,1,'opencart/admin/language/en-gb/module/featured.php'),
(99,1,'opencart/admin/language/en-gb/module/filter.php'),
(100,1,'opencart/admin/language/en-gb/module/html.php'),
(101,1,'opencart/admin/language/en-gb/module/information.php'),
(102,1,'opencart/admin/language/en-gb/module/latest.php'),
(103,1,'opencart/admin/language/en-gb/module/special.php'),
(104,1,'opencart/admin/language/en-gb/module/store.php'),
(105,1,'opencart/admin/language/en-gb/payment'),
(106,1,'opencart/admin/language/en-gb/payment/bank_transfer.php'),
(107,1,'opencart/admin/language/en-gb/payment/cheque.php'),
(108,1,'opencart/admin/language/en-gb/payment/cod.php'),
(109,1,'opencart/admin/language/en-gb/payment/free_checkout.php'),
(110,1,'opencart/admin/language/en-gb/report'),
(111,1,'opencart/admin/language/en-gb/report/customer.php'),
(112,1,'opencart/admin/language/en-gb/report/customer_activity.php'),
(113,1,'opencart/admin/language/en-gb/report/customer_order.php'),
(114,1,'opencart/admin/language/en-gb/report/customer_reward.php'),
(115,1,'opencart/admin/language/en-gb/report/customer_search.php'),
(116,1,'opencart/admin/language/en-gb/report/subscription.php'),
(117,1,'opencart/admin/language/en-gb/report/customer_transaction.php'),
(118,1,'opencart/admin/language/en-gb/report/marketing.php'),
(119,1,'opencart/admin/language/en-gb/report/product_purchased.php'),
(120,1,'opencart/admin/language/en-gb/report/product_viewed.php'),
(121,1,'opencart/admin/language/en-gb/report/sale_coupon.php'),
(122,1,'opencart/admin/language/en-gb/report/sale_order.php'),
(123,1,'opencart/admin/language/en-gb/report/sale_return.php'),
(124,1,'opencart/admin/language/en-gb/report/sale_shipping.php'),
(125,1,'opencart/admin/language/en-gb/report/sale_tax.php'),
(126,1,'opencart/admin/language/en-gb/shipping'),
(127,1,'opencart/admin/language/en-gb/shipping/flat.php'),
(128,1,'opencart/admin/language/en-gb/shipping/free.php'),
(129,1,'opencart/admin/language/en-gb/shipping/item.php'),
(130,1,'opencart/admin/language/en-gb/shipping/pickup.php'),
(131,1,'opencart/admin/language/en-gb/shipping/weight.php'),
(132,1,'opencart/admin/language/en-gb/theme'),
(133,1,'opencart/admin/language/en-gb/theme/basic.php'),
(134,1,'opencart/admin/language/en-gb/total'),
(135,1,'opencart/admin/language/en-gb/total/coupon.php'),
(136,1,'opencart/admin/language/en-gb/total/credit.php'),
(137,1,'opencart/admin/language/en-gb/total/handling.php'),
(138,1,'opencart/admin/language/en-gb/total/low_order_fee.php'),
(139,1,'opencart/admin/language/en-gb/total/reward.php'),
(140,1,'opencart/admin/language/en-gb/total/shipping.php'),
(141,1,'opencart/admin/language/en-gb/total/sub_total.php'),
(142,1,'opencart/admin/language/en-gb/total/tax.php'),
(143,1,'opencart/admin/language/en-gb/total/total.php'),
(144,1,'opencart/admin/model'),
(145,1,'opencart/admin/model/dashboard'),
(146,1,'opencart/admin/model/dashboard/map.php'),
(147,1,'opencart/admin/model/fraud'),
(148,1,'opencart/admin/model/fraud/ip.php'),
(149,1,'opencart/admin/model/module'),
(150,1,'opencart/admin/model/module/bestseller.php'),
(151,1,'opencart/admin/model/report'),
(152,1,'opencart/admin/model/report/activity.php'),
(153,1,'opencart/admin/model/report/coupon.php'),
(154,1,'opencart/admin/model/report/customer.php'),
(155,1,'opencart/admin/model/report/subscription.php'),
(156,1,'opencart/admin/model/report/customer_transaction.php'),
(157,1,'opencart/admin/model/report/marketing.php'),
(158,1,'opencart/admin/model/report/product_purchased.php'),
(159,1,'opencart/admin/model/report/product_viewed.php'),
(160,1,'opencart/admin/model/report/returns.php'),
(161,1,'opencart/admin/model/report/sale.php'),
(162,1,'opencart/admin/view'),
(163,1,'opencart/admin/view/image'),
(164,1,'opencart/admin/view/image/basic.png'),
(165,1,'opencart/admin/view/template'),
(166,1,'opencart/admin/view/template/captcha'),
(167,1,'opencart/admin/view/template/captcha/basic.twig'),
(168,1,'opencart/admin/view/template/currency'),
(169,1,'opencart/admin/view/template/currency/ecb.twig'),
(170,1,'opencart/admin/view/template/currency/fixer.twig'),
(171,1,'opencart/admin/view/template/dashboard'),
(172,1,'opencart/admin/view/template/dashboard/activity_form.twig'),
(173,1,'opencart/admin/view/template/dashboard/activity_info.twig'),
(174,1,'opencart/admin/view/template/dashboard/chart_form.twig'),
(175,1,'opencart/admin/view/template/dashboard/chart_info.twig'),
(176,1,'opencart/admin/view/template/dashboard/customer_form.twig'),
(177,1,'opencart/admin/view/template/dashboard/customer_info.twig'),
(178,1,'opencart/admin/view/template/dashboard/map_form.twig'),
(179,1,'opencart/admin/view/template/dashboard/map_info.twig'),
(180,1,'opencart/admin/view/template/dashboard/online_form.twig'),
(181,1,'opencart/admin/view/template/dashboard/online_info.twig'),
(182,1,'opencart/admin/view/template/dashboard/order_form.twig'),
(183,1,'opencart/admin/view/template/dashboard/order_info.twig'),
(184,1,'opencart/admin/view/template/dashboard/recent_form.twig'),
(185,1,'opencart/admin/view/template/dashboard/recent_info.twig'),
(186,1,'opencart/admin/view/template/dashboard/sale_form.twig'),
(187,1,'opencart/admin/view/template/dashboard/sale_info.twig'),
(188,1,'opencart/admin/view/template/fraud'),
(189,1,'opencart/admin/view/template/fraud/ip.twig'),
(190,1,'opencart/admin/view/template/fraud/ip_ip.twig'),
(191,1,'opencart/admin/view/template/module'),
(192,1,'opencart/admin/view/template/module/account.twig'),
(193,1,'opencart/admin/view/template/module/banner.twig'),
(194,1,'opencart/admin/view/template/module/bestseller.twig'),
(195,1,'opencart/admin/view/template/module/bestseller_report.twig'),
(196,1,'opencart/admin/view/template/module/category.twig'),
(197,1,'opencart/admin/view/template/module/featured.twig'),
(198,1,'opencart/admin/view/template/module/filter.twig'),
(199,1,'opencart/admin/view/template/module/html.twig'),
(200,1,'opencart/admin/view/template/module/information.twig'),
(201,1,'opencart/admin/view/template/module/latest.twig'),
(202,1,'opencart/admin/view/template/module/special.twig'),
(203,1,'opencart/admin/view/template/module/store.twig'),
(204,1,'opencart/admin/view/template/payment'),
(205,1,'opencart/admin/view/template/payment/bank_transfer.twig'),
(206,1,'opencart/admin/view/template/payment/cheque.twig'),
(207,1,'opencart/admin/view/template/payment/cod.twig'),
(208,1,'opencart/admin/view/template/payment/free_checkout.twig'),
(209,1,'opencart/admin/view/template/payment/order.twig'),
(210,1,'opencart/admin/view/template/report'),
(211,1,'opencart/admin/view/template/report/affiliate.twig'),
(212,1,'opencart/admin/view/template/report/affiliate_form.twig'),
(213,1,'opencart/admin/view/template/report/customer.twig'),
(214,1,'opencart/admin/view/template/report/customer_activity.twig'),
(215,1,'opencart/admin/view/template/report/customer_activity_form.twig'),
(216,1,'opencart/admin/view/template/report/customer_activity_list.twig'),
(217,1,'opencart/admin/view/template/report/customer_form.twig'),
(218,1,'opencart/admin/view/template/report/customer_list.twig'),
(219,1,'opencart/admin/view/template/report/customer_order.twig'),
(220,1,'opencart/admin/view/template/report/customer_order_form.twig'),
(221,1,'opencart/admin/view/template/report/customer_order_list.twig'),
(222,1,'opencart/admin/view/template/report/customer_reward.twig'),
(223,1,'opencart/admin/view/template/report/customer_reward_form.twig'),
(224,1,'opencart/admin/view/template/report/customer_reward_list.twig'),
(225,1,'opencart/admin/view/template/report/customer_search.twig'),
(226,1,'opencart/admin/view/template/report/customer_search_form.twig'),
(227,1,'opencart/admin/view/template/report/customer_search_list.twig'),
(228,1,'opencart/admin/view/template/report/subscription.twig'),
(229,1,'opencart/admin/view/template/report/subscription_form.twig'),
(230,1,'opencart/admin/view/template/report/subscription_list.twig'),
(231,1,'opencart/admin/view/template/report/customer_transaction.twig'),
(232,1,'opencart/admin/view/template/report/customer_transaction_form.twig'),
(233,1,'opencart/admin/view/template/report/customer_transaction_list.twig'),
(234,1,'opencart/admin/view/template/report/marketing.twig'),
(235,1,'opencart/admin/view/template/report/marketing_form.twig'),
(236,1,'opencart/admin/view/template/report/marketing_list.twig'),
(237,1,'opencart/admin/view/template/report/product_purchased.twig'),
(238,1,'opencart/admin/view/template/report/product_purchased_form.twig'),
(239,1,'opencart/admin/view/template/report/product_purchased_list.twig'),
(240,1,'opencart/admin/view/template/report/product_viewed.twig'),
(241,1,'opencart/admin/view/template/report/product_viewed_form.twig'),
(242,1,'opencart/admin/view/template/report/product_viewed_list.twig'),
(243,1,'opencart/admin/view/template/report/sale_coupon.twig'),
(244,1,'opencart/admin/view/template/report/sale_coupon_form.twig'),
(245,1,'opencart/admin/view/template/report/sale_coupon_list.twig'),
(246,1,'opencart/admin/view/template/report/sale_order.twig'),
(247,1,'opencart/admin/view/template/report/sale_order_form.twig'),
(248,1,'opencart/admin/view/template/report/sale_order_list.twig'),
(249,1,'opencart/admin/view/template/report/sale_return.twig'),
(250,1,'opencart/admin/view/template/report/sale_return_form.twig'),
(251,1,'opencart/admin/view/template/report/sale_return_list.twig'),
(252,1,'opencart/admin/view/template/report/sale_shipping.twig'),
(253,1,'opencart/admin/view/template/report/sale_shipping_form.twig'),
(254,1,'opencart/admin/view/template/report/sale_shipping_list.twig'),
(255,1,'opencart/admin/view/template/report/sale_tax.twig'),
(256,1,'opencart/admin/view/template/report/sale_tax_form.twig'),
(257,1,'opencart/admin/view/template/report/sale_tax_list.twig'),
(258,1,'opencart/admin/view/template/shipping'),
(259,1,'opencart/admin/view/template/shipping/flat.twig'),
(260,1,'opencart/admin/view/template/shipping/free.twig'),
(261,1,'opencart/admin/view/template/shipping/item.twig'),
(262,1,'opencart/admin/view/template/shipping/pickup.twig'),
(263,1,'opencart/admin/view/template/shipping/weight.twig'),
(264,1,'opencart/admin/view/template/theme'),
(265,1,'opencart/admin/view/template/theme/basic.twig'),
(266,1,'opencart/admin/view/template/total'),
(267,1,'opencart/admin/view/template/total/coupon.twig'),
(268,1,'opencart/admin/view/template/total/credit.twig'),
(269,1,'opencart/admin/view/template/total/handling.twig'),
(270,1,'opencart/admin/view/template/total/low_order_fee.twig'),
(271,1,'opencart/admin/view/template/total/reward.twig'),
(272,1,'opencart/admin/view/template/total/shipping.twig'),
(273,1,'opencart/admin/view/template/total/sub_total.twig'),
(274,1,'opencart/admin/view/template/total/tax.twig'),
(275,1,'opencart/admin/view/template/total/total.twig'),
(276,1,'opencart/catalog'),
(277,1,'opencart/catalog/controller'),
(278,1,'opencart/catalog/controller/captcha'),
(279,1,'opencart/catalog/controller/captcha/basic.php'),
(280,1,'opencart/catalog/controller/currency'),
(281,1,'opencart/catalog/controller/currency/ecb.php'),
(282,1,'opencart/catalog/controller/currency/fixer.php'),
(283,1,'opencart/catalog/controller/module'),
(284,1,'opencart/catalog/controller/module/account.php'),
(285,1,'opencart/catalog/controller/module/banner.php'),
(286,1,'opencart/catalog/controller/module/bestseller.php'),
(287,1,'opencart/catalog/controller/module/category.php'),
(288,1,'opencart/catalog/controller/module/featured.php'),
(289,1,'opencart/catalog/controller/module/filter.php'),
(290,1,'opencart/catalog/controller/module/html.php'),
(291,1,'opencart/catalog/controller/module/information.php'),
(292,1,'opencart/catalog/controller/module/latest.php'),
(293,1,'opencart/catalog/controller/module/special.php'),
(294,1,'opencart/catalog/controller/module/store.php'),
(295,1,'opencart/catalog/controller/payment'),
(296,1,'opencart/catalog/controller/payment/bank_transfer.php'),
(297,1,'opencart/catalog/controller/payment/cheque.php'),
(298,1,'opencart/catalog/controller/payment/cod.php'),
(299,1,'opencart/catalog/controller/payment/free_checkout.php'),
(300,1,'opencart/catalog/controller/total'),
(301,1,'opencart/catalog/controller/total/coupon.php'),
(302,1,'opencart/catalog/controller/total/reward.php'),
(303,1,'opencart/catalog/controller/total/shipping.php'),
(304,1,'opencart/catalog/language'),
(305,1,'opencart/catalog/language/de-de'),
(306,1,'opencart/catalog/language/de-de/module'),
(307,1,'opencart/catalog/language/de-de/module/featured.php'),
(308,1,'opencart/catalog/language/de-de/payment'),
(309,1,'opencart/catalog/language/de-de/payment/cod.php'),
(310,1,'opencart/catalog/language/en-gb'),
(311,1,'opencart/catalog/language/en-gb/captcha'),
(312,1,'opencart/catalog/language/en-gb/captcha/basic.php'),
(313,1,'opencart/catalog/language/en-gb/module'),
(314,1,'opencart/catalog/language/en-gb/module/account.php'),
(315,1,'opencart/catalog/language/en-gb/module/bestseller.php'),
(316,1,'opencart/catalog/language/en-gb/module/category.php'),
(317,1,'opencart/catalog/language/en-gb/module/featured.php'),
(318,1,'opencart/catalog/language/en-gb/module/filter.php'),
(319,1,'opencart/catalog/language/en-gb/module/information.php'),
(320,1,'opencart/catalog/language/en-gb/module/latest.php'),
(321,1,'opencart/catalog/language/en-gb/module/special.php'),
(322,1,'opencart/catalog/language/en-gb/module/store.php'),
(323,1,'opencart/catalog/language/en-gb/payment'),
(324,1,'opencart/catalog/language/en-gb/payment/bank_transfer.php'),
(325,1,'opencart/catalog/language/en-gb/payment/cheque.php'),
(326,1,'opencart/catalog/language/en-gb/payment/cod.php'),
(327,1,'opencart/catalog/language/en-gb/payment/free_checkout.php'),
(328,1,'opencart/catalog/language/en-gb/shipping'),
(329,1,'opencart/catalog/language/en-gb/shipping/flat.php'),
(330,1,'opencart/catalog/language/en-gb/shipping/free.php'),
(331,1,'opencart/catalog/language/en-gb/shipping/item.php'),
(332,1,'opencart/catalog/language/en-gb/shipping/pickup.php'),
(333,1,'opencart/catalog/language/en-gb/shipping/weight.php'),
(334,1,'opencart/catalog/language/en-gb/total'),
(335,1,'opencart/catalog/language/en-gb/total/coupon.php'),
(336,1,'opencart/catalog/language/en-gb/total/credit.php'),
(337,1,'opencart/catalog/language/en-gb/total/handling.php'),
(338,1,'opencart/catalog/language/en-gb/total/low_order_fee.php'),
(339,1,'opencart/catalog/language/en-gb/total/reward.php'),
(340,1,'opencart/catalog/language/en-gb/total/shipping.php'),
(341,1,'opencart/catalog/language/en-gb/total/sub_total.php'),
(342,1,'opencart/catalog/language/en-gb/total/total.php'),
(343,1,'opencart/catalog/model'),
(344,1,'opencart/catalog/model/fraud'),
(345,1,'opencart/catalog/model/fraud/ip.php'),
(346,1,'opencart/catalog/model/module'),
(347,1,'opencart/catalog/model/module/bestseller.php'),
(348,1,'opencart/catalog/model/module/latest.php'),
(349,1,'opencart/catalog/model/payment'),
(350,1,'opencart/catalog/model/payment/bank_transfer.php'),
(351,1,'opencart/catalog/model/payment/cheque.php'),
(352,1,'opencart/catalog/model/payment/cod.php'),
(353,1,'opencart/catalog/model/payment/free_checkout.php'),
(354,1,'opencart/catalog/model/shipping'),
(355,1,'opencart/catalog/model/shipping/flat.php'),
(356,1,'opencart/catalog/model/shipping/free.php'),
(357,1,'opencart/catalog/model/shipping/item.php'),
(358,1,'opencart/catalog/model/shipping/pickup.php'),
(359,1,'opencart/catalog/model/shipping/weight.php'),
(360,1,'opencart/catalog/model/total'),
(361,1,'opencart/catalog/model/total/coupon.php'),
(362,1,'opencart/catalog/model/total/credit.php'),
(363,1,'opencart/catalog/model/total/handling.php'),
(364,1,'opencart/catalog/model/total/low_order_fee.php'),
(365,1,'opencart/catalog/model/total/reward.php'),
(366,1,'opencart/catalog/model/total/shipping.php'),
(367,1,'opencart/catalog/model/total/sub_total.php'),
(368,1,'opencart/catalog/model/total/tax.php'),
(369,1,'opencart/catalog/model/total/total.php'),
(370,1,'opencart/catalog/view'),
(371,1,'opencart/catalog/view/template'),
(372,1,'opencart/catalog/view/template/captcha'),
(373,1,'opencart/catalog/view/template/captcha/basic.twig'),
(374,1,'opencart/catalog/view/template/module'),
(375,1,'opencart/catalog/view/template/module/account.twig'),
(376,1,'opencart/catalog/view/template/module/banner.twig'),
(377,1,'opencart/catalog/view/template/module/bestseller.twig'),
(378,1,'opencart/catalog/view/template/module/category.twig'),
(379,1,'opencart/catalog/view/template/module/featured.twig'),
(380,1,'opencart/catalog/view/template/module/filter.twig'),
(381,1,'opencart/catalog/view/template/module/html.twig'),
(382,1,'opencart/catalog/view/template/module/information.twig'),
(383,1,'opencart/catalog/view/template/module/latest.twig'),
(384,1,'opencart/catalog/view/template/module/special.twig'),
(385,1,'opencart/catalog/view/template/module/store.twig'),
(386,1,'opencart/catalog/view/template/payment'),
(387,1,'opencart/catalog/view/template/payment/bank_transfer.twig'),
(388,1,'opencart/catalog/view/template/payment/cheque.twig'),
(389,1,'opencart/catalog/view/template/payment/cod.twig'),
(390,1,'opencart/catalog/view/template/payment/free_checkout.twig'),
(391,1,'opencart/catalog/view/template/total'),
(392,1,'opencart/catalog/view/template/total/coupon.twig'),
(393,1,'opencart/catalog/view/template/total/reward.twig'),
(394,1,'opencart/catalog/view/template/total/shipping.twig'),
(395,1,'opencart/install.json'),
(398,5,'nordly');
/*!40000 ALTER TABLE `oc_extension_path` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_filter`
--

DROP TABLE IF EXISTS `oc_filter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_filter` (
  `filter_id` int(11) NOT NULL AUTO_INCREMENT,
  `filter_group_id` int(11) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`filter_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_filter`
--

LOCK TABLES `oc_filter` WRITE;
/*!40000 ALTER TABLE `oc_filter` DISABLE KEYS */;
INSERT INTO `oc_filter` VALUES
(1,1,1),
(2,1,2),
(3,1,3),
(4,1,4),
(5,2,1),
(6,2,2),
(7,2,3),
(8,2,4),
(9,2,5),
(10,2,6),
(11,3,1),
(12,3,2),
(13,3,3);
/*!40000 ALTER TABLE `oc_filter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_filter_description`
--

DROP TABLE IF EXISTS `oc_filter_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_filter_description` (
  `filter_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`filter_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_filter_description`
--

LOCK TABLES `oc_filter_description` WRITE;
/*!40000 ALTER TABLE `oc_filter_description` DISABLE KEYS */;
INSERT INTO `oc_filter_description` VALUES
(1,2,'Керамика и стекло'),
(2,2,'Дерево и бамбук'),
(3,2,'Хлопок и лён'),
(4,2,'Металл и камень'),
(5,2,'Молочный'),
(6,2,'Песочный'),
(7,2,'Бежевый'),
(8,2,'Оливковый'),
(9,2,'Графит'),
(10,2,'Натуральное дерево'),
(11,2,'До 5 000 ₸'),
(12,2,'5 000 – 12 000 ₸'),
(13,2,'От 12 000 ₸');
/*!40000 ALTER TABLE `oc_filter_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_filter_group`
--

DROP TABLE IF EXISTS `oc_filter_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_filter_group` (
  `filter_group_id` int(11) NOT NULL AUTO_INCREMENT,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`filter_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_filter_group`
--

LOCK TABLES `oc_filter_group` WRITE;
/*!40000 ALTER TABLE `oc_filter_group` DISABLE KEYS */;
INSERT INTO `oc_filter_group` VALUES
(1,1),
(2,2),
(3,3);
/*!40000 ALTER TABLE `oc_filter_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_filter_group_description`
--

DROP TABLE IF EXISTS `oc_filter_group_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_filter_group_description` (
  `filter_group_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`filter_group_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_filter_group_description`
--

LOCK TABLES `oc_filter_group_description` WRITE;
/*!40000 ALTER TABLE `oc_filter_group_description` DISABLE KEYS */;
INSERT INTO `oc_filter_group_description` VALUES
(1,2,'Материал'),
(2,2,'Цвет'),
(3,2,'Цена');
/*!40000 ALTER TABLE `oc_filter_group_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_gdpr`
--

DROP TABLE IF EXISTS `oc_gdpr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_gdpr` (
  `gdpr_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `language_id` int(11) DEFAULT NULL,
  `code` varchar(40) DEFAULT NULL,
  `email` varchar(96) DEFAULT NULL,
  `action` varchar(6) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`gdpr_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_gdpr`
--

LOCK TABLES `oc_gdpr` WRITE;
/*!40000 ALTER TABLE `oc_gdpr` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_gdpr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_geo_zone`
--

DROP TABLE IF EXISTS `oc_geo_zone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_geo_zone` (
  `geo_zone_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`geo_zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_geo_zone`
--

LOCK TABLES `oc_geo_zone` WRITE;
/*!40000 ALTER TABLE `oc_geo_zone` DISABLE KEYS */;
INSERT INTO `oc_geo_zone` VALUES
(3,'UK VAT Zone','UK VAT'),
(4,'UK Shipping','UK Shipping Zones');
/*!40000 ALTER TABLE `oc_geo_zone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_identifier`
--

DROP TABLE IF EXISTS `oc_identifier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_identifier` (
  `identifier_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `code` varchar(48) DEFAULT NULL,
  `validation` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`identifier_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_identifier`
--

LOCK TABLES `oc_identifier` WRITE;
/*!40000 ALTER TABLE `oc_identifier` DISABLE KEYS */;
INSERT INTO `oc_identifier` VALUES
(1,'Складская единица','SKU',NULL,1),
(2,'Универсальный код товара','UPC',NULL,1),
(3,'Европейский номер товара','EAN',NULL,1),
(4,'Японский номер товара','JAN',NULL,1),
(5,'Международный стандартный книжный номер','ISBN',NULL,1),
(6,'Номер детали производителя','MPN',NULL,1);
/*!40000 ALTER TABLE `oc_identifier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_information`
--

DROP TABLE IF EXISTS `oc_information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_information` (
  `information_id` int(11) NOT NULL AUTO_INCREMENT,
  `sort_order` int(3) DEFAULT 0,
  `status` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`information_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_information`
--

LOCK TABLES `oc_information` WRITE;
/*!40000 ALTER TABLE `oc_information` DISABLE KEYS */;
INSERT INTO `oc_information` VALUES
(1,1,1),
(2,2,1),
(3,3,1);
/*!40000 ALTER TABLE `oc_information` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_information_description`
--

DROP TABLE IF EXISTS `oc_information_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_information_description` (
  `information_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`information_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_information_description`
--

LOCK TABLES `oc_information_description` WRITE;
/*!40000 ALTER TABLE `oc_information_description` DISABLE KEYS */;
INSERT INTO `oc_information_description` VALUES
(1,2,'О магазине','<p><strong>NORDLY — Home &amp; Lifestyle Store</strong> — магазин предметов для дома, кухни, текстиля, освещения и систем хранения. Слоган бренда — «Пространство для жизни».</p><p>Ассортимент вдохновлён скандинавским минимализмом и эстетикой Japandi: спокойные природные оттенки, натуральные материалы, лаконичные формы и продуманная функциональность без лишнего визуального шума.</p>','О магазине NORDLY — Home & Lifestyle Store','Философия NORDLY, скандинавский минимализм и эстетика Japandi.',''),
(2,2,'Доставка и оплата','<p>Мы предлагаем удобные способы получения и оплаты заказов по г. Алматы.</p><h4>Способы получения</h4><ul><li><strong>Самовывоз</strong> — бесплатно (0 ₸), пункт выдачи в г. Алматы, ул. Примерная, д. 12.</li><li><strong>Курьерская доставка</strong> — фиксированная стоимость доставки по городу 1 500 ₸.</li></ul><h4>Способы оплаты</h4><ul><li><strong>Оплата при получении</strong> — наличными или картой курьеру либо в пункте выдачи.</li><li><strong>Оплата по счёту / переводом</strong> — менеджер направит реквизиты после подтверждения заказа.</li></ul>','Доставка и оплата — NORDLY','Способы получения и оплаты заказов в магазине NORDLY.',''),
(3,2,'Политика конфиденциальности','<p>Интернет-магазин <strong>NORDLY</strong> бережно относится к конфиденциальности данных своих покупателей.</p><p>Контактные данные, указанные при оформлении заказа или регистрации (имя, телефон, электронная почта, адрес доставки), используются исключительно для обработки заказа, уточнения деталей доставки и обратной связи.</p>','Политика конфиденциальности — NORDLY','Условия обработки персональных данных покупателей магазина NORDLY.','');
/*!40000 ALTER TABLE `oc_information_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_information_to_layout`
--

DROP TABLE IF EXISTS `oc_information_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_information_to_layout` (
  `information_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`information_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_information_to_layout`
--

LOCK TABLES `oc_information_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_information_to_layout` DISABLE KEYS */;
INSERT INTO `oc_information_to_layout` VALUES
(1,0,11),
(2,0,11),
(3,0,11);
/*!40000 ALTER TABLE `oc_information_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_information_to_store`
--

DROP TABLE IF EXISTS `oc_information_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_information_to_store` (
  `information_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`information_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_information_to_store`
--

LOCK TABLES `oc_information_to_store` WRITE;
/*!40000 ALTER TABLE `oc_information_to_store` DISABLE KEYS */;
INSERT INTO `oc_information_to_store` VALUES
(1,0),
(2,0),
(3,0);
/*!40000 ALTER TABLE `oc_information_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_language`
--

DROP TABLE IF EXISTS `oc_language`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_language` (
  `language_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `code` varchar(5) DEFAULT NULL,
  `locale` varchar(255) DEFAULT NULL,
  `extension` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_language`
--

LOCK TABLES `oc_language` WRITE;
/*!40000 ALTER TABLE `oc_language` DISABLE KEYS */;
INSERT INTO `oc_language` VALUES
(2,'Русский','ru-ru','ru-ru,ru','ocn_language_russian',1,1);
/*!40000 ALTER TABLE `oc_language` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_layout`
--

DROP TABLE IF EXISTS `oc_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_layout` (
  `layout_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`layout_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_layout`
--

LOCK TABLES `oc_layout` WRITE;
/*!40000 ALTER TABLE `oc_layout` DISABLE KEYS */;
INSERT INTO `oc_layout` VALUES
(1,'Home'),
(2,'Product'),
(3,'Category'),
(4,'Default'),
(5,'Manufacturer'),
(6,'Account'),
(7,'Checkout'),
(8,'Contact'),
(9,'Sitemap'),
(10,'Affiliate'),
(11,'Information'),
(12,'Compare'),
(13,'Search'),
(14,'Blog'),
(15,'Catalog All');
/*!40000 ALTER TABLE `oc_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_layout_module`
--

DROP TABLE IF EXISTS `oc_layout_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_layout_module` (
  `layout_module_id` int(11) NOT NULL AUTO_INCREMENT,
  `layout_id` int(11) DEFAULT 0,
  `code` varchar(64) DEFAULT NULL,
  `position` varchar(14) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`layout_module_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_layout_module`
--

LOCK TABLES `oc_layout_module` WRITE;
/*!40000 ALTER TABLE `oc_layout_module` DISABLE KEYS */;
INSERT INTO `oc_layout_module` VALUES
(1,10,'opencart.account','column_right',1),
(2,6,'opencart.account','column_right',1),
(8,14,'opencart.topic','column_left',1),
(14,1,'opencart.featured.6','content_top',1),
(15,3,'opencart.category','column_left',1),
(16,3,'opencart.filter','column_left',2),
(17,15,'opencart.category','column_left',1),
(18,15,'opencart.filter','column_left',2);
/*!40000 ALTER TABLE `oc_layout_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_layout_route`
--

DROP TABLE IF EXISTS `oc_layout_route`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_layout_route` (
  `layout_route_id` int(11) NOT NULL AUTO_INCREMENT,
  `layout_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `route` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`layout_route_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_layout_route`
--

LOCK TABLES `oc_layout_route` WRITE;
/*!40000 ALTER TABLE `oc_layout_route` DISABLE KEYS */;
INSERT INTO `oc_layout_route` VALUES
(1,6,0,'account/%'),
(2,6,0,'information/gdpr'),
(3,10,0,'affiliate/%'),
(4,3,0,'product/category'),
(5,1,0,'common/home'),
(6,2,0,'product/product'),
(7,11,0,'information/information'),
(8,7,0,'checkout/%'),
(9,8,0,'information/contact'),
(10,9,0,'information/sitemap'),
(11,4,0,''),
(12,5,0,'product/manufacturer'),
(13,12,0,'product/compare'),
(14,13,0,'product/search'),
(15,14,0,'cms/blog'),
(16,14,0,'cms/blog.info'),
(17,15,0,'extension/nordly/product/catalog');
/*!40000 ALTER TABLE `oc_layout_route` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_length_class`
--

DROP TABLE IF EXISTS `oc_length_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_length_class` (
  `length_class_id` int(11) NOT NULL AUTO_INCREMENT,
  `value` decimal(15,8) DEFAULT NULL,
  PRIMARY KEY (`length_class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_length_class`
--

LOCK TABLES `oc_length_class` WRITE;
/*!40000 ALTER TABLE `oc_length_class` DISABLE KEYS */;
INSERT INTO `oc_length_class` VALUES
(1,1.00000000),
(2,10.00000000),
(3,0.39370000);
/*!40000 ALTER TABLE `oc_length_class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_length_class_description`
--

DROP TABLE IF EXISTS `oc_length_class_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_length_class_description` (
  `length_class_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `title` varchar(32) DEFAULT NULL,
  `unit` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`length_class_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_length_class_description`
--

LOCK TABLES `oc_length_class_description` WRITE;
/*!40000 ALTER TABLE `oc_length_class_description` DISABLE KEYS */;
INSERT INTO `oc_length_class_description` VALUES
(1,2,'Сантиметр','см'),
(2,2,'Миллиметр','мм'),
(3,2,'Дюйм','дюйм');
/*!40000 ALTER TABLE `oc_length_class_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_location`
--

DROP TABLE IF EXISTS `oc_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_location` (
  `location_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `telephone` varchar(32) DEFAULT NULL,
  `geocode` varchar(32) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `open` text DEFAULT NULL,
  `comment` text DEFAULT NULL,
  PRIMARY KEY (`location_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_location`
--

LOCK TABLES `oc_location` WRITE;
/*!40000 ALTER TABLE `oc_location` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_manufacturer`
--

DROP TABLE IF EXISTS `oc_manufacturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_manufacturer` (
  `manufacturer_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`manufacturer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_manufacturer`
--

LOCK TABLES `oc_manufacturer` WRITE;
/*!40000 ALTER TABLE `oc_manufacturer` DISABLE KEYS */;
INSERT INTO `oc_manufacturer` VALUES
(1,'NORDLY','',1),
(2,'NORDLY Studio','',2),
(3,'KOTO Craft','',3),
(4,'VIND Home','',4);
/*!40000 ALTER TABLE `oc_manufacturer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_manufacturer_to_layout`
--

DROP TABLE IF EXISTS `oc_manufacturer_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_manufacturer_to_layout` (
  `manufacturer_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`manufacturer_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_manufacturer_to_layout`
--

LOCK TABLES `oc_manufacturer_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_manufacturer_to_layout` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_manufacturer_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_manufacturer_to_store`
--

DROP TABLE IF EXISTS `oc_manufacturer_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_manufacturer_to_store` (
  `manufacturer_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`manufacturer_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_manufacturer_to_store`
--

LOCK TABLES `oc_manufacturer_to_store` WRITE;
/*!40000 ALTER TABLE `oc_manufacturer_to_store` DISABLE KEYS */;
INSERT INTO `oc_manufacturer_to_store` VALUES
(1,0),
(2,0),
(3,0),
(4,0);
/*!40000 ALTER TABLE `oc_manufacturer_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_marketing`
--

DROP TABLE IF EXISTS `oc_marketing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_marketing` (
  `marketing_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `clicks` int(5) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`marketing_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_marketing`
--

LOCK TABLES `oc_marketing` WRITE;
/*!40000 ALTER TABLE `oc_marketing` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_marketing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_marketing_report`
--

DROP TABLE IF EXISTS `oc_marketing_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_marketing_report` (
  `marketing_report_id` int(11) NOT NULL AUTO_INCREMENT,
  `marketing_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `country` varchar(2) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`marketing_report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_marketing_report`
--

LOCK TABLES `oc_marketing_report` WRITE;
/*!40000 ALTER TABLE `oc_marketing_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_marketing_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_modification`
--

DROP TABLE IF EXISTS `oc_modification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_modification` (
  `modification_id` int(11) NOT NULL AUTO_INCREMENT,
  `extension_install_id` int(11) NOT NULL,
  `name` varchar(64) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `author` varchar(64) DEFAULT NULL,
  `version` varchar(32) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `xml` mediumtext DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`modification_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_modification`
--

LOCK TABLES `oc_modification` WRITE;
/*!40000 ALTER TABLE `oc_modification` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_modification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_module`
--

DROP TABLE IF EXISTS `oc_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_module` (
  `module_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `setting` mediumtext DEFAULT NULL,
  PRIMARY KEY (`module_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_module`
--

LOCK TABLES `oc_module` WRITE;
/*!40000 ALTER TABLE `oc_module` DISABLE KEYS */;
INSERT INTO `oc_module` VALUES
(1,'Category Banner','opencart.banner','{\"name\":\"Category Banner\",\"banner_id\":\"6\",\"effect\":\"fade\",\"items\":\"1\",\"controls\":\"0\",\"indicators\":\"0\",\"interval\":\"5000\",\"width\":\"200\",\"height\":\"180\",\"status\":\"1\"}'),
(3,'Homepage Slideshow','opencart.banner','{\"name\":\"Homepage Slideshow\",\"banner_id\":\"7\",\"effect\":\"slide\",\"items\":\"1\",\"controls\":\"1\",\"indicators\":\"1\",\"interval\":\"5000\",\"width\":\"1140\",\"height\":\"380\",\"status\":\"1\"}'),
(4,'Homepage Manufacturers','opencart.banner','{\"name\":\"Homepage Manufacturers\",\"banner_id\":\"8\",\"effect\":\"slide\",\"items\":\"5\",\"controls\":\"1\",\"indicators\":\"1\",\"interval\":\"5000\",\"width\":\"130\",\"height\":\"100\",\"status\":\"1\"}'),
(6,'Популярные товары NORDLY','opencart.featured','{\"name\":\"Популярные товары NORDLY\",\"product_name\":\"\",\"product\":[\"1\",\"5\",\"10\",\"12\",\"17\",\"23\",\"25\",\"29\"],\"axis\":\"horizontal\",\"limit\":\"8\",\"width\":\"600\",\"height\":\"600\",\"status\":\"1\"}');
/*!40000 ALTER TABLE `oc_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_notification`
--

DROP TABLE IF EXISTS `oc_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(64) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `status` tinyint(11) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`notification_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_notification`
--

LOCK TABLES `oc_notification` WRITE;
/*!40000 ALTER TABLE `oc_notification` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_option`
--

DROP TABLE IF EXISTS `oc_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_option` (
  `option_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(32) DEFAULT NULL,
  `validation` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`option_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_option`
--

LOCK TABLES `oc_option` WRITE;
/*!40000 ALTER TABLE `oc_option` DISABLE KEYS */;
INSERT INTO `oc_option` VALUES
(1,'radio',NULL,1),
(2,'checkbox',NULL,2),
(4,'text',NULL,3),
(5,'select',NULL,4),
(6,'textarea',NULL,5),
(7,'file',NULL,6),
(8,'date',NULL,7),
(9,'time',NULL,8),
(10,'datetime',NULL,9),
(11,'select',NULL,10),
(12,'date',NULL,11);
/*!40000 ALTER TABLE `oc_option` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_option_description`
--

DROP TABLE IF EXISTS `oc_option_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_option_description` (
  `option_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`option_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_option_description`
--

LOCK TABLES `oc_option_description` WRITE;
/*!40000 ALTER TABLE `oc_option_description` DISABLE KEYS */;
INSERT INTO `oc_option_description` VALUES
(1,2,'Переключатель'),
(2,2,'Флажок'),
(4,2,'Текст'),
(5,2,'Список'),
(6,2,'Текстовая область'),
(7,2,'Файл'),
(8,2,'Дата'),
(9,2,'Время'),
(10,2,'Дата и время'),
(11,2,'Размер'),
(12,2,'Дата доставки');
/*!40000 ALTER TABLE `oc_option_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_option_value`
--

DROP TABLE IF EXISTS `oc_option_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_option_value` (
  `option_value_id` int(11) NOT NULL AUTO_INCREMENT,
  `option_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`option_value_id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_option_value`
--

LOCK TABLES `oc_option_value` WRITE;
/*!40000 ALTER TABLE `oc_option_value` DISABLE KEYS */;
INSERT INTO `oc_option_value` VALUES
(23,2,'',1),
(24,2,'',2),
(31,1,'',2),
(32,1,'',1),
(39,5,'',1),
(40,5,'',2),
(41,5,'',3),
(42,5,'',4),
(43,1,'',3),
(44,2,'',3),
(45,2,'',4),
(46,11,'',1),
(47,11,'',2),
(48,11,'',3);
/*!40000 ALTER TABLE `oc_option_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_option_value_description`
--

DROP TABLE IF EXISTS `oc_option_value_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_option_value_description` (
  `option_value_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `option_id` int(11) DEFAULT NULL,
  `name` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`option_value_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_option_value_description`
--

LOCK TABLES `oc_option_value_description` WRITE;
/*!40000 ALTER TABLE `oc_option_value_description` DISABLE KEYS */;
INSERT INTO `oc_option_value_description` VALUES
(23,2,2,'Флажок 1'),
(24,2,2,'Флажок 2'),
(31,2,1,'Средний'),
(32,2,1,'Маленький'),
(39,2,5,'Красный'),
(40,2,5,'Синий'),
(41,2,5,'Зелёный'),
(42,2,5,'Жёлтый'),
(43,2,1,'Большой'),
(44,2,2,'Флажок 3'),
(45,2,2,'Флажок 4'),
(46,2,11,'Маленький'),
(47,2,11,'Средний'),
(48,2,11,'Большой');
/*!40000 ALTER TABLE `oc_option_value_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_order_status`
--

DROP TABLE IF EXISTS `oc_order_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_status` (
  `order_status_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`order_status_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_order_status`
--

LOCK TABLES `oc_order_status` WRITE;
/*!40000 ALTER TABLE `oc_order_status` DISABLE KEYS */;
INSERT INTO `oc_order_status` VALUES
(1,2,'Ожидает обработки'),
(2,2,'В обработке'),
(3,2,'Доставлен'),
(5,2,'Завершен'),
(7,2,'Отменен'),
(8,2,'Отклонен'),
(9,2,'Отмена возврата'),
(10,2,'Ошибка'),
(11,2,'Возвращен'),
(12,2,'Возвратный платеж'),
(13,2,'Возвратный платеж'),
(14,2,'Истек'),
(15,2,'Обработан'),
(16,2,'Аннулирован');
/*!40000 ALTER TABLE `oc_order_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_order_subscription`
--

DROP TABLE IF EXISTS `oc_order_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_subscription` (
  `order_subscription_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_product_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(4) DEFAULT 1,
  `subscription_plan_id` int(11) DEFAULT NULL,
  `trial_price` decimal(10,4) DEFAULT NULL,
  `trial_tax` decimal(15,4) DEFAULT NULL,
  `trial_frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `trial_cycle` smallint(6) DEFAULT NULL,
  `trial_duration` smallint(6) DEFAULT NULL,
  `trial_status` tinyint(1) DEFAULT 0,
  `price` decimal(10,4) DEFAULT NULL,
  `tax` decimal(15,4) DEFAULT NULL,
  `frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `cycle` smallint(6) DEFAULT 1,
  `duration` smallint(6) DEFAULT 0,
  PRIMARY KEY (`order_subscription_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_order_subscription`
--

LOCK TABLES `oc_order_subscription` WRITE;
/*!40000 ALTER TABLE `oc_order_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_order_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product`
--

DROP TABLE IF EXISTS `oc_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `master_id` int(11) DEFAULT 0,
  `model` varchar(64) DEFAULT NULL,
  `location` varchar(128) DEFAULT NULL,
  `variant` text DEFAULT '',
  `override` text DEFAULT '',
  `quantity` int(4) DEFAULT 0,
  `stock_status_id` int(11) DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `manufacturer_id` int(11) DEFAULT 0,
  `shipping` tinyint(1) DEFAULT 1,
  `price` decimal(15,4) DEFAULT 0.0000,
  `points` int(8) DEFAULT 0,
  `tax_class_id` int(11) DEFAULT 0,
  `date_available` date DEFAULT NULL,
  `weight` decimal(15,8) DEFAULT 0.00000000,
  `weight_class_id` int(11) DEFAULT 0,
  `length` decimal(15,8) DEFAULT 0.00000000,
  `width` decimal(15,8) DEFAULT 0.00000000,
  `height` decimal(15,8) DEFAULT 0.00000000,
  `length_class_id` int(11) DEFAULT 0,
  `subtract` tinyint(1) DEFAULT 1,
  `minimum` int(11) DEFAULT 1,
  `rating` int(1) DEFAULT 0,
  `sort_order` int(11) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product`
--

LOCK TABLES `oc_product` WRITE;
/*!40000 ALTER TABLE `oc_product` DISABLE KEYS */;
INSERT INTO `oc_product` VALUES
(1,0,'NRD-DEC-001','','','',12,7,'catalog/nordly/luna.jpg',2,1,8900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,1,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(2,0,'NRD-DEC-002','','','',22,7,'catalog/nordly/wood.jpg',3,1,4500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,2,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(3,0,'NRD-DEC-003','','','',18,7,'catalog/nordly/soft.jpg',1,1,6500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,3,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(4,0,'NRD-DEC-004','','','',9,7,'catalog/nordly/minimal.jpg',4,1,11900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,4,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(5,0,'NRD-DEC-005','','','',11,7,'catalog/nordly/travertine.jpg',2,1,10900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,5,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(6,0,'NRD-DEC-006','','','',7,7,'catalog/nordly/horizon.jpg',2,1,10500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,6,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(7,0,'NRD-DEC-007','','','',12,7,'catalog/nordly/arch.jpg',3,1,7400.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,7,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(8,0,'NRD-DEC-008','','','',16,7,'catalog/nordly/pillar.jpg',3,1,4600.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,8,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(9,0,'NRD-KIT-001','','','',30,7,'catalog/nordly/mug.jpg',3,1,3200.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,9,1,'2026-12-12 14:57:55','2026-12-12 20:03:49'),
(10,0,'NRD-KIT-002','','','',10,7,'catalog/nordly/stone.jpg',2,1,14500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,10,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(11,0,'NRD-KIT-003','','','',15,7,'catalog/nordly/oak.jpg',4,1,8400.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,11,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(12,0,'NRD-KIT-004','','','',8,7,'catalog/nordly/kyoto.jpg',3,1,13500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,12,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(13,0,'NRD-KIT-005','','','',20,7,'catalog/nordly/seal.jpg',1,1,4200.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,13,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(14,0,'NRD-KIT-006','','','',19,7,'catalog/nordly/bowl.jpg',3,1,5800.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,14,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(15,0,'NRD-KIT-007','','','',13,7,'catalog/nordly/pure.jpg',4,1,6900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,15,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(16,0,'NRD-KIT-008','','','',11,7,'catalog/nordly/butter.jpg',1,1,5400.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,16,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(17,0,'NRD-TEX-001','','','',12,7,'catalog/nordly/cloud.jpg',1,1,12900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,17,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(18,0,'NRD-TEX-002','','','',16,7,'catalog/nordly/linen.jpg',1,1,9800.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,18,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(19,0,'NRD-TEX-003','','','',6,7,'catalog/nordly/calm.jpg',2,1,33500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,19,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(20,0,'NRD-TEX-004','','','',9,7,'catalog/nordly/table.jpg',4,1,13400.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,20,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(21,0,'NRD-TEX-005','','','',5,7,'catalog/nordly/dune.jpg',1,1,21500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,21,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(22,0,'NRD-TEX-006','','','',24,7,'catalog/nordly/waffle.jpg',1,1,4900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,22,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(23,0,'NRD-LGT-001','','','',8,7,'catalog/nordly/nora.jpg',2,1,19900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,23,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(24,0,'NRD-LGT-002','','','',14,7,'catalog/nordly/glow.jpg',4,1,11500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,24,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(25,0,'NRD-LGT-003','','','',5,7,'catalog/nordly/dome.jpg',2,1,28900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,25,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(26,0,'NRD-LGT-004','','','',4,7,'catalog/nordly/line.jpg',4,1,34500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,26,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(27,0,'NRD-LGT-005','','','',20,7,'catalog/nordly/warm-light.jpg',1,1,5200.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,27,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(28,0,'NRD-STR-001','','','',15,7,'catalog/nordly/grid.jpg',4,1,7900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,28,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(29,0,'NRD-STR-002','','','',13,7,'catalog/nordly/wave.jpg',1,1,9500.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,29,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(30,0,'NRD-STR-003','','','',18,7,'catalog/nordly/box.jpg',1,1,5600.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,30,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(31,0,'NRD-STR-004','','','',7,7,'catalog/nordly/shelf.jpg',4,1,14900.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,31,1,'2026-12-12 14:57:55','2026-12-12 14:57:55'),
(32,0,'NRD-STR-005','','','',3,7,'catalog/nordly/tray.jpg',2,1,6200.0000,0,0,'2026-01-01',1.00000000,1,20.00000000,20.00000000,20.00000000,1,1,1,5,32,1,'2026-12-12 14:57:55','2026-12-12 14:57:55');
/*!40000 ALTER TABLE `oc_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_attribute`
--

DROP TABLE IF EXISTS `oc_product_attribute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_attribute` (
  `product_id` int(11) NOT NULL,
  `attribute_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `text` text DEFAULT NULL,
  PRIMARY KEY (`product_id`,`attribute_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_attribute`
--

LOCK TABLES `oc_product_attribute` WRITE;
/*!40000 ALTER TABLE `oc_product_attribute` DISABLE KEYS */;
INSERT INTO `oc_product_attribute` VALUES
(1,1,2,'Матовая керамика'),
(1,2,2,'Молочный'),
(1,3,2,'Ø 14 × 24 см'),
(1,4,2,'Декор гостиной и спальни'),
(2,1,2,'Соевый воск, стекло'),
(2,2,2,'Янтарный / песочный'),
(2,3,2,'Ø 8 × 9 см, 200 г'),
(2,4,2,'Ароматизация и вечерний уют'),
(3,1,2,'100% лён, наполнитель холлофайбер'),
(3,2,2,'Тёплый бежевый'),
(3,3,2,'45 × 45 см'),
(3,4,2,'Гостиная и зона отдыха'),
(4,1,2,'Натуральное дерево, металл'),
(4,2,2,'Натуральное дерево'),
(4,3,2,'Ø 30 × 4 см'),
(4,4,2,'Гостиная, кухня, кабинет'),
(5,1,2,'Натуральный камень / дерево'),
(5,2,2,'Песочный'),
(5,3,2,'28 × 16 × 2,5 см'),
(5,4,2,'Сервировка и организация мелочей'),
(6,1,2,'Массив дуба, бумага 250 г/м², стекло'),
(6,2,2,'Бежевый / светлый дуб'),
(6,3,2,'40 × 50 см'),
(6,4,2,'Настенный декор'),
(7,1,2,'Неглазурованная керамика'),
(7,2,2,'Молочный'),
(7,3,2,'16 × 7 × 21 см'),
(7,4,2,'Акцентный декор полок и столов'),
(8,1,2,'Керамика'),
(8,2,2,'Приглушённый оливковый'),
(8,3,2,'Ø 11 × 8 см'),
(8,4,2,'Сервировка и декор'),
(9,1,2,'Каменная керамика'),
(9,2,2,'Молочный'),
(9,3,2,'Ø 8,5 × 9,5 см (320 мл)'),
(9,4,2,'Подача горячих напитков'),
(10,1,2,'Каменная керамика'),
(10,2,2,'Песочный'),
(10,3,2,'Ø 26 см (4 шт.)'),
(10,4,2,'Сервировка основных блюд'),
(11,1,2,'Массив дуба'),
(11,2,2,'Натуральное дерево'),
(11,3,2,'38 × 22 × 2 см'),
(11,4,2,'Нарезка и подача закусок'),
(12,1,2,'Керамика, дерево, сталь'),
(12,2,2,'Графит'),
(12,3,2,'Ø 13 × 14 см (750 мл)'),
(12,4,2,'Заваривание листового чая'),
(13,1,2,'Боросиликатное стекло, бамбук'),
(13,2,2,'Прозрачный / дерево'),
(13,3,2,'Ø 10 × 16 см (1000 мл)'),
(13,4,2,'Хранение сыпучих продуктов'),
(14,1,2,'Каменная керамика'),
(14,2,2,'Бежевый'),
(14,3,2,'Ø 15 × 7 см (550 мл)'),
(14,4,2,'Подача завтраков и супов'),
(15,1,2,'Стекло, натуральная пробка'),
(15,2,2,'Прозрачный'),
(15,3,2,'Ø 9 × 26 см (1100 мл)'),
(15,4,2,'Подача воды и напитков'),
(16,1,2,'Керамика, бамбук'),
(16,2,2,'Молочный / дерево'),
(16,3,2,'16 × 11 × 7 см'),
(16,4,2,'Хранение и подача сливочного масла'),
(17,1,2,'100% органический хлопок'),
(17,2,2,'Тёплый бежевый'),
(17,3,2,'150 × 200 см'),
(17,4,2,'Гостиная и спальня'),
(18,1,2,'70% хлопок, 30% лён'),
(18,2,2,'Песочный'),
(18,3,2,'50×90 см и 70×140 см'),
(18,4,2,'Ванная комната'),
(19,1,2,'100% хлопок-перкаль'),
(19,2,2,'Приглушённый оливковый'),
(19,3,2,'Пододеяльник 200×220 см, простыня 240×260 см, 2 наволочки 50×70 см'),
(19,4,2,'Спальня'),
(20,1,2,'100% умягчённый лён'),
(20,2,2,'Бежевый'),
(20,3,2,'150 × 240 см'),
(20,4,2,'Сервировка обеденного стола'),
(21,1,2,'Хлопок, синтепон 100 г/м²'),
(21,2,2,'Молочный'),
(21,3,2,'220 × 240 см'),
(21,4,2,'Спальня и гостиная'),
(22,1,2,'100% хлопок'),
(22,2,2,'Песочный / оливковый / молочный'),
(22,3,2,'45 × 65 см (3 шт.)'),
(22,4,2,'Кухня'),
(23,1,2,'Керамика, лён'),
(23,2,2,'Молочный / бежевый'),
(23,3,2,'Ø 26 × 38 см, цоколь E27'),
(23,4,2,'Прикроватная тумба, гостиная'),
(24,1,2,'Матовое стекло, ясень'),
(24,2,2,'Молочный / светлое дерево'),
(24,3,2,'Ø 15 × 17 см, USB-C'),
(24,4,2,'Спальня и детская'),
(25,1,2,'Матовый алюминий, текстильный кабель'),
(25,2,2,'Графит'),
(25,3,2,'Ø 36 × 22 см, кабель 150 см'),
(25,4,2,'Освещение обеденной зоны'),
(26,1,2,'Окрашенная сталь, латунные детали'),
(26,2,2,'Оливковый / графит'),
(26,3,2,'Ø 28 × 152 см'),
(26,4,2,'Гостиная и зона чтения'),
(27,1,2,'Хлопковая нить, LED'),
(27,2,2,'Молочный / песочный'),
(27,3,2,'Длина 3 м (20 ламп)'),
(27,4,2,'Декор полок, зеркал и спальни'),
(28,1,2,'Натуральный бамбук'),
(28,2,2,'Натуральное дерево'),
(28,3,2,'26 × 16 × 10 см'),
(28,4,2,'Рабочий стол и прихожая'),
(29,1,2,'Хлопковый шнур, джут'),
(29,2,2,'Песочный / молочный'),
(29,3,2,'Ø 35 × 32 см'),
(29,4,2,'Хранение пледов и вещей'),
(30,1,2,'Плотный льняной текстиль, картон'),
(30,2,2,'Бежевый'),
(30,3,2,'33 × 33 × 28 см'),
(30,4,2,'Гардероб и стеллажи'),
(31,1,2,'Массив дуба'),
(31,2,2,'Натуральное дерево'),
(31,3,2,'60 × 18 × 3 см'),
(31,4,2,'Хранение книг и декора'),
(32,1,2,'Влагостойкий бамбук'),
(32,2,2,'Натуральное дерево'),
(32,3,2,'24 × 12 × 3 см'),
(32,4,2,'Ванная комната и туалетный столик');
/*!40000 ALTER TABLE `oc_product_attribute` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_code`
--

DROP TABLE IF EXISTS `oc_product_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_code` (
  `product_code_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `code` varchar(48) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_code_id`),
  KEY `code` (`code`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_code`
--

LOCK TABLES `oc_product_code` WRITE;
/*!40000 ALTER TABLE `oc_product_code` DISABLE KEYS */;
INSERT INTO `oc_product_code` VALUES
(1,1,'SKU','NRD-DEC-001'),
(2,2,'SKU','NRD-DEC-002'),
(3,3,'SKU','NRD-DEC-003'),
(4,4,'SKU','NRD-DEC-004'),
(5,5,'SKU','NRD-DEC-005'),
(6,6,'SKU','NRD-DEC-006'),
(7,7,'SKU','NRD-DEC-007'),
(8,8,'SKU','NRD-DEC-008'),
(10,10,'SKU','NRD-KIT-002'),
(11,11,'SKU','NRD-KIT-003'),
(12,12,'SKU','NRD-KIT-004'),
(13,13,'SKU','NRD-KIT-005'),
(14,14,'SKU','NRD-KIT-006'),
(15,15,'SKU','NRD-KIT-007'),
(16,16,'SKU','NRD-KIT-008'),
(17,17,'SKU','NRD-TEX-001'),
(18,18,'SKU','NRD-TEX-002'),
(19,19,'SKU','NRD-TEX-003'),
(20,20,'SKU','NRD-TEX-004'),
(21,21,'SKU','NRD-TEX-005'),
(22,22,'SKU','NRD-TEX-006'),
(23,23,'SKU','NRD-LGT-001'),
(24,24,'SKU','NRD-LGT-002'),
(25,25,'SKU','NRD-LGT-003'),
(26,26,'SKU','NRD-LGT-004'),
(27,27,'SKU','NRD-LGT-005'),
(28,28,'SKU','NRD-STR-001'),
(29,29,'SKU','NRD-STR-002'),
(30,30,'SKU','NRD-STR-003'),
(31,31,'SKU','NRD-STR-004'),
(32,32,'SKU','NRD-STR-005'),
(34,9,'SKU','NRD-KIT-001');
/*!40000 ALTER TABLE `oc_product_code` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_description`
--

DROP TABLE IF EXISTS `oc_product_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_description` (
  `product_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `tag` text DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_description`
--

LOCK TABLES `oc_product_description` WRITE;
/*!40000 ALTER TABLE `oc_product_description` DISABLE KEYS */;
INSERT INTO `oc_product_description` VALUES
(1,2,'Керамическая ваза LUNA','<p>Матовая керамическая ваза с плавным силуэтом в духе Japandi. Подходит для сухоцветов, живых веток и как самостоятельный акцент на консоли или обеденном столе.</p>','nordly','Керамическая ваза LUNA — купить в NORDLY','Матовая керамическая ваза с плавным силуэтом в духе Japandi. Подходит для сухоцветов, живых веток и как самостоятельный акцент на консоли или обеденном столе.',''),
(2,2,'Ароматическая свеча WOOD','<p>Соевая свеча в стакане из толстого янтарного стекла с мягким древесным ароматом кедра и сандала. Время горения — около 35 часов.</p>','nordly','Ароматическая свеча WOOD — купить в NORDLY','Соевая свеча в стакане из толстого янтарного стекла с мягким древесным ароматом кедра и сандала. Время горения — около 35 часов.',''),
(3,2,'Декоративная подушка SOFT','<p>Прямоугольная подушка со съёмным чехлом из плотного умягчённого льна на скрытой молнии. Приятная фактура для дивана или кресла.</p>','nordly','Декоративная подушка SOFT — купить в NORDLY','Прямоугольная подушка со съёмным чехлом из плотного умягчённого льна на скрытой молнии. Приятная фактура для дивана или кресла.',''),
(4,2,'Настенные часы MINIMAL','<p>Бесшумные настенные часы с плавным ходом стрелок и лаконичным циферблатом без цифр. Корпус выполнен из светлого натурального дерева.</p>','nordly','Настенные часы MINIMAL — купить в NORDLY','Бесшумные настенные часы с плавным ходом стрелок и лаконичным циферблатом без цифр. Корпус выполнен из светлого натурального дерева.',''),
(5,2,'Поднос декоративный TRAVERTINE','<p>Декоративный поднос для хранения украшений, свечей и флаконов. Нежная природная текстура подчёркивает спокойную палитру интерьера.</p>','nordly','Поднос декоративный TRAVERTINE — купить в NORDLY','Декоративный поднос для хранения украшений, свечей и флаконов. Нежная природная текстура подчёркивает спокойную палитру интерьера.',''),
(6,2,'Интерьерный постер HORIZON в раме','<p>Минималистичная графика на плотной хлопковой бумаге, оформленная в тонкую раму из дуба с защитным стеклом.</p>','nordly','Интерьерный постер HORIZON в раме — купить в NORDLY','Минималистичная графика на плотной хлопковой бумаге, оформленная в тонкую раму из дуба с защитным стеклом.',''),
(7,2,'Скульптурная статуэтка ARCH','<p>Декоративный арт-объект в виде двойной арки с шероховатой тактильной поверхностью. Дополнит книжную полку или рабочий стол.</p>','nordly','Скульптурная статуэтка ARCH — купить в NORDLY','Декоративный арт-объект в виде двойной арки с шероховатой тактильной поверхностью. Дополнит книжную полку или рабочий стол.',''),
(8,2,'Подсвечник керамический PILLAR','<p>Лаконичный подсвечник для тонких столовых свечей с широким блюдцем-основанием, защищающим поверхность от капель воска.</p>','nordly','Подсвечник керамический PILLAR — купить в NORDLY','Лаконичный подсвечник для тонких столовых свечей с широким блюдцем-основанием, защищающим поверхность от капель воска.',''),
(9,2,'Керамическая чашка MUG','&lt;p&gt;Удобная чашка из толстостенной керамики объёмом 320 мл, которая долго сохраняет тепло кофе или чая. Подходит для посудомоечной машины.&lt;/p&gt;','nordly','Керамическая чашка MUG — купить в NORDLY','Удобная чашка из толстостенной керамики объёмом 320 мл, которая долго сохраняет тепло кофе или чая. Подходит для посудомоечной машины.',''),
(10,2,'Набор тарелок STONE','<p>Комплект из 4 обеденных тарелок с невысоким бортом и живой матовой глазурью. Универсальный диаметр 26 см для повседневной и праздничной сервировки.</p>','nordly','Набор тарелок STONE — купить в NORDLY','Комплект из 4 обеденных тарелок с невысоким бортом и живой матовой глазурью. Универсальный диаметр 26 см для повседневной и праздничной сервировки.',''),
(11,2,'Разделочная доска OAK','<p>Прочная разделочная и сервировочная доска из массива дуба, пропитанная пищевым минеральным маслом.</p>','nordly','Разделочная доска OAK — купить в NORDLY','Прочная разделочная и сервировочная доска из массива дуба, пропитанная пищевым минеральным маслом.',''),
(12,2,'Заварочный чайник KYOTO','<p>Керамический чайник объёмом 750 мл с деревянной ручкой и съёмным ситечком из нержавеющей стали.</p>','nordly','Заварочный чайник KYOTO — купить в NORDLY','Керамический чайник объёмом 750 мл с деревянной ручкой и съёмным ситечком из нержавеющей стали.',''),
(13,2,'Банка для сыпучих продуктов SEAL','<p>Ёмкость из боросиликатного стекла с бамбуковой крышкой и силиконовым уплотнителем для хранения круп, кофе или специй.</p>','nordly','Банка для сыпучих продуктов SEAL — купить в NORDLY','Ёмкость из боросиликатного стекла с бамбуковой крышкой и силиконовым уплотнителем для хранения круп, кофе или специй.',''),
(14,2,'Набор пиал BOWL (2 шт.)','<p>Две глубокие керамические пиалы для супов, боулов, салатов и завтраков. Приятная матовая внешняя фактура.</p>','nordly','Набор пиал BOWL (2 шт.) — купить в NORDLY','Две глубокие керамические пиалы для супов, боулов, салатов и завтраков. Приятная матовая внешняя фактура.',''),
(15,2,'Графин для воды PURE','<p>Лёгкий стеклянный графин с пробковой крышкой для воды, лимонадов и холодного чая. Удобно помещается в дверцу холодильника.</p>','nordly','Графин для воды PURE — купить в NORDLY','Лёгкий стеклянный графин с пробковой крышкой для воды, лимонадов и холодного чая. Удобно помещается в дверцу холодильника.',''),
(16,2,'Маслёнка керамическая BUTTER','<p>Минималистичная маслёнка с крышкой из натурального дерева, которая также может использоваться как мини-доска при подаче.</p>','nordly','Маслёнка керамическая BUTTER — купить в NORDLY','Минималистичная маслёнка с крышкой из натурального дерева, которая также может использоваться как мини-доска при подаче.',''),
(17,2,'Хлопковый плед CLOUD','<p>Лёгкий вафельный плед из 100% органического хлопка. Дышащая объёмная ткань дарит мягкое тепло в любое время года.</p>','nordly','Хлопковый плед CLOUD — купить в NORDLY','Лёгкий вафельный плед из 100% органического хлопка. Дышащая объёмная ткань дарит мягкое тепло в любое время года.',''),
(18,2,'Набор банных полотенец LINEN (2 шт.)','<p>Комплект из двух мягких полотенец для лица и тела из смеси хлопка и льна с петелькой для подвешивания.</p>','nordly','Набор банных полотенец LINEN (2 шт.) — купить в NORDLY','Комплект из двух мягких полотенец для лица и тела из смеси хлопка и льна с петелькой для подвешивания.',''),
(19,2,'Комплект постельного белья CALM','<p>Двуспальный комплект из умягчённого хлопкового перкаля: пододеяльник на пуговицах, простыня и две наволочки.</p>','nordly','Комплект постельного белья CALM — купить в NORDLY','Двуспальный комплект из умягчённого хлопкового перкаля: пододеяльник на пуговицах, простыня и две наволочки.',''),
(20,2,'Льняная скатерть TABLE','<p>Благородная скатерть из плотного мытого льна, не требующая идеальной глажки — естественные складки подчёркивают фактуру ткани.</p>','nordly','Льняная скатерть TABLE — купить в NORDLY','Благородная скатерть из плотного мытого льна, не требующая идеальной глажки — естественные складки подчёркивают фактуру ткани.',''),
(21,2,'Стёганое покрывало DUNE','<p>Двустороннее стёганое покрывало с тонкой линейной простёжкой. Аккуратно застилает кровать или широкий диван.</p>','nordly','Стёганое покрывало DUNE — купить в NORDLY','Двустороннее стёганое покрывало с тонкой линейной простёжкой. Аккуратно застилает кровать или широкий диван.',''),
(22,2,'Набор кухонных полотенец WAFFLE (3 шт.)','<p>Практичный набор из трёх вафельных кухонных полотенец, которые быстро впитывают влагу и быстро сохнут.</p>','nordly','Набор кухонных полотенец WAFFLE (3 шт.) — купить в NORDLY','Практичный набор из трёх вафельных кухонных полотенец, которые быстро впитывают влагу и быстро сохнут.',''),
(23,2,'Настольная лампа NORA','<p>Настольная лампа с округлым керамическим основанием и тканевым абажуром из льна, создающим мягкое рассеянное свечение.</p>','nordly','Настольная лампа NORA — купить в NORDLY','Настольная лампа с округлым керамическим основанием и тканевым абажуром из льна, создающим мягкое рассеянное свечение.',''),
(24,2,'Ночник с тёплым светом GLOW','<p>Компактный ночник из матового молочного стекла на деревянной подставке с сенсорным диммером и тёплым светом 2700K.</p>','nordly','Ночник с тёплым светом GLOW — купить в NORDLY','Компактный ночник из матового молочного стекла на деревянной подставке с сенсорным диммером и тёплым светом 2700K.',''),
(25,2,'Подвесной светильник DOME','<p>Лаконичный подвесной светильник с матовым металлическим плафоном и текстильным шнуром регулируемой длины.</p>','nordly','Подвесной светильник DOME — купить в NORDLY','Лаконичный подвесной светильник с матовым металлическим плафоном и текстильным шнуром регулируемой длины.',''),
(26,2,'Торшер минималистичный LINE','<p>Стройный напольный светильник с поворотным плафоном для чтения и уютного бокового освещения в гостиной.</p>','nordly','Торшер минималистичный LINE — купить в NORDLY','Стройный напольный светильник с поворотным плафоном для чтения и уютного бокового освещения в гостиной.',''),
(27,2,'Декоративная гирлянда WARM LIGHT','<p>Светодиодная гирлянда с 20 хлопковыми шариками мягкого тёплого свечения. Работает от USB или батареек AA.</p>','nordly','Декоративная гирлянда WARM LIGHT — купить в NORDLY','Светодиодная гирлянда с 20 хлопковыми шариками мягкого тёплого свечения. Работает от USB или батареек AA.',''),
(28,2,'Деревянный органайзер GRID','<p>Настольный органайзер со съёмными перегородками из бамбука для канцелярии, гаджетов и мелочей на рабочем столе.</p>','nordly','Деревянный органайзер GRID — купить в NORDLY','Настольный органайзер со съёмными перегородками из бамбука для канцелярии, гаджетов и мелочей на рабочем столе.',''),
(29,2,'Корзина для хранения WAVE','<p>Плетёная корзина из хлопкового шнура и джута с удобными ручками. Держит форму, подходит для пледов, журналов и белья.</p>','nordly','Корзина для хранения WAVE — купить в NORDLY','Плетёная корзина из хлопкового шнура и джута с удобными ручками. Держит форму, подходит для пледов, журналов и белья.',''),
(30,2,'Коробка для хранения с крышкой BOX','<p>Складной тканевый короб с жёсткими стенками и крышкой, защищающей содержимое от пыли. Помещается на стандартные полки стеллажей.</p>','nordly','Коробка для хранения с крышкой BOX — купить в NORDLY','Складной тканевый короб с жёсткими стенками и крышкой, защищающей содержимое от пыли. Помещается на стандартные полки стеллажей.',''),
(31,2,'Настенная полка SHELF 60','<p>Прямая настенная полка из массива дуба со скрытым креплением в комплекте. Выдерживает нагрузку до 12 кг.</p>','nordly','Настенная полка SHELF 60 — купить в NORDLY','Прямая настенная полка из массива дуба со скрытым креплением в комплекте. Выдерживает нагрузку до 12 кг.',''),
(32,2,'Органайзер для ванной TRAY','<p>Влагостойкий поднос-органайзер из термообработанного бамбука для дозаторов, щёток и уходовых средств в ванной.</p>','nordly','Органайзер для ванной TRAY — купить в NORDLY','Влагостойкий поднос-органайзер из термообработанного бамбука для дозаторов, щёток и уходовых средств в ванной.','');
/*!40000 ALTER TABLE `oc_product_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_discount`
--

DROP TABLE IF EXISTS `oc_product_discount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_discount` (
  `product_discount_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `customer_group_id` int(11) DEFAULT NULL,
  `quantity` int(4) DEFAULT 0,
  `priority` int(5) DEFAULT 1,
  `price` decimal(15,4) DEFAULT 0.0000,
  `type` char(1) DEFAULT 'P',
  `special` tinyint(1) DEFAULT 0,
  `date_start` date DEFAULT NULL,
  `date_end` date DEFAULT NULL,
  PRIMARY KEY (`product_discount_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_discount`
--

LOCK TABLES `oc_product_discount` WRITE;
/*!40000 ALTER TABLE `oc_product_discount` DISABLE KEYS */;
INSERT INTO `oc_product_discount` VALUES
(1,5,1,1,1,9200.0000,'F',1,'0000-00-00','0000-00-00'),
(2,8,1,1,1,3800.0000,'F',1,'0000-00-00','0000-00-00'),
(3,12,1,1,1,11200.0000,'F',1,'0000-00-00','0000-00-00'),
(4,19,1,1,1,28900.0000,'F',1,'0000-00-00','0000-00-00'),
(5,25,1,1,1,24900.0000,'F',1,'0000-00-00','0000-00-00'),
(6,31,1,1,1,12400.0000,'F',1,'0000-00-00','0000-00-00');
/*!40000 ALTER TABLE `oc_product_discount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_filter`
--

DROP TABLE IF EXISTS `oc_product_filter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_filter` (
  `product_id` int(11) NOT NULL,
  `filter_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`filter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_filter`
--

LOCK TABLES `oc_product_filter` WRITE;
/*!40000 ALTER TABLE `oc_product_filter` DISABLE KEYS */;
INSERT INTO `oc_product_filter` VALUES
(1,1),
(1,5),
(1,12),
(2,1),
(2,6),
(2,11),
(3,3),
(3,7),
(3,12),
(4,2),
(4,10),
(4,12),
(5,4),
(5,6),
(5,12),
(6,2),
(6,7),
(6,12),
(7,1),
(7,5),
(7,12),
(8,1),
(8,8),
(8,11),
(9,1),
(9,5),
(9,11),
(10,1),
(10,6),
(10,13),
(11,2),
(11,10),
(11,12),
(12,1),
(12,9),
(12,12),
(13,1),
(13,10),
(13,11),
(14,1),
(14,7),
(14,12),
(15,1),
(15,5),
(15,12),
(16,1),
(16,5),
(16,12),
(17,3),
(17,7),
(17,13),
(18,3),
(18,6),
(18,12),
(19,3),
(19,8),
(19,13),
(20,3),
(20,7),
(20,13),
(21,3),
(21,5),
(21,13),
(22,3),
(22,6),
(22,11),
(23,1),
(23,5),
(23,13),
(24,4),
(24,6),
(24,12),
(25,4),
(25,9),
(25,13),
(26,4),
(26,8),
(26,13),
(27,3),
(27,5),
(27,12),
(28,2),
(28,10),
(28,12),
(29,3),
(29,6),
(29,12),
(30,3),
(30,7),
(30,12),
(31,2),
(31,10),
(31,13),
(32,2),
(32,10),
(32,12);
/*!40000 ALTER TABLE `oc_product_filter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_image`
--

DROP TABLE IF EXISTS `oc_product_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_image` (
  `product_image_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`product_image_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_image`
--

LOCK TABLES `oc_product_image` WRITE;
/*!40000 ALTER TABLE `oc_product_image` DISABLE KEYS */;
INSERT INTO `oc_product_image` VALUES
(1,1,'catalog/nordly/luna-2.jpg',1),
(2,10,'catalog/nordly/stone-2.jpg',1),
(3,17,'catalog/nordly/cloud-2.jpg',1),
(4,23,'catalog/nordly/nora-2.jpg',1);
/*!40000 ALTER TABLE `oc_product_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_option`
--

DROP TABLE IF EXISTS `oc_product_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_option` (
  `product_option_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `option_id` int(11) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `required` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`product_option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_option`
--

LOCK TABLES `oc_product_option` WRITE;
/*!40000 ALTER TABLE `oc_product_option` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_option` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_option_value`
--

DROP TABLE IF EXISTS `oc_product_option_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_option_value` (
  `product_option_value_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_option_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `option_id` int(11) DEFAULT NULL,
  `option_value_id` int(11) DEFAULT 0,
  `quantity` int(3) DEFAULT 0,
  `subtract` tinyint(1) DEFAULT 0,
  `price` decimal(15,4) DEFAULT NULL,
  `price_prefix` varchar(1) DEFAULT NULL,
  `points` int(8) DEFAULT 0,
  `points_prefix` varchar(1) DEFAULT NULL,
  `weight` decimal(15,8) DEFAULT NULL,
  `weight_prefix` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`product_option_value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_option_value`
--

LOCK TABLES `oc_product_option_value` WRITE;
/*!40000 ALTER TABLE `oc_product_option_value` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_option_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_related`
--

DROP TABLE IF EXISTS `oc_product_related`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_related` (
  `product_id` int(11) NOT NULL,
  `related_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`related_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_related`
--

LOCK TABLES `oc_product_related` WRITE;
/*!40000 ALTER TABLE `oc_product_related` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_related` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_report`
--

DROP TABLE IF EXISTS `oc_product_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_report` (
  `product_report_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `country` varchar(2) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`product_report_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_report`
--

LOCK TABLES `oc_product_report` WRITE;
/*!40000 ALTER TABLE `oc_product_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_reward`
--

DROP TABLE IF EXISTS `oc_product_reward`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_reward` (
  `product_reward_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT 0,
  `customer_group_id` int(11) DEFAULT 0,
  `points` int(8) DEFAULT 0,
  PRIMARY KEY (`product_reward_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_reward`
--

LOCK TABLES `oc_product_reward` WRITE;
/*!40000 ALTER TABLE `oc_product_reward` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_reward` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_subscription`
--

DROP TABLE IF EXISTS `oc_product_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_subscription` (
  `product_id` int(11) NOT NULL,
  `subscription_plan_id` int(11) NOT NULL,
  `customer_group_id` int(11) NOT NULL,
  `trial_price` decimal(10,4) DEFAULT NULL,
  `price` decimal(10,4) DEFAULT NULL,
  PRIMARY KEY (`product_id`,`subscription_plan_id`,`customer_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_subscription`
--

LOCK TABLES `oc_product_subscription` WRITE;
/*!40000 ALTER TABLE `oc_product_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_to_category`
--

DROP TABLE IF EXISTS `oc_product_to_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_to_category` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`category_id`),
  KEY `category_id` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_to_category`
--

LOCK TABLES `oc_product_to_category` WRITE;
/*!40000 ALTER TABLE `oc_product_to_category` DISABLE KEYS */;
INSERT INTO `oc_product_to_category` VALUES
(1,1),
(2,1),
(3,1),
(4,1),
(5,1),
(6,1),
(7,1),
(8,1),
(9,2),
(10,2),
(11,2),
(12,2),
(13,2),
(14,2),
(15,2),
(16,2),
(17,3),
(18,3),
(19,3),
(20,3),
(21,3),
(22,3),
(23,4),
(24,4),
(25,4),
(26,4),
(27,4),
(28,5),
(29,5),
(30,5),
(31,5),
(32,5);
/*!40000 ALTER TABLE `oc_product_to_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_to_download`
--

DROP TABLE IF EXISTS `oc_product_to_download`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_to_download` (
  `product_id` int(11) NOT NULL,
  `download_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`download_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_to_download`
--

LOCK TABLES `oc_product_to_download` WRITE;
/*!40000 ALTER TABLE `oc_product_to_download` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_to_download` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_to_layout`
--

DROP TABLE IF EXISTS `oc_product_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_to_layout` (
  `product_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`product_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_to_layout`
--

LOCK TABLES `oc_product_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_product_to_layout` DISABLE KEYS */;
INSERT INTO `oc_product_to_layout` VALUES
(1,0,2),
(2,0,2),
(3,0,2),
(4,0,2),
(5,0,2),
(6,0,2),
(7,0,2),
(8,0,2),
(9,0,2),
(10,0,2),
(11,0,2),
(12,0,2),
(13,0,2),
(14,0,2),
(15,0,2),
(16,0,2),
(17,0,2),
(18,0,2),
(19,0,2),
(20,0,2),
(21,0,2),
(22,0,2),
(23,0,2),
(24,0,2),
(25,0,2),
(26,0,2),
(27,0,2),
(28,0,2),
(29,0,2),
(30,0,2),
(31,0,2),
(32,0,2);
/*!40000 ALTER TABLE `oc_product_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_to_store`
--

DROP TABLE IF EXISTS `oc_product_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_to_store` (
  `product_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`product_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_to_store`
--

LOCK TABLES `oc_product_to_store` WRITE;
/*!40000 ALTER TABLE `oc_product_to_store` DISABLE KEYS */;
INSERT INTO `oc_product_to_store` VALUES
(1,0),
(2,0),
(3,0),
(4,0),
(5,0),
(6,0),
(7,0),
(8,0),
(9,0),
(10,0),
(11,0),
(12,0),
(13,0),
(14,0),
(15,0),
(16,0),
(17,0),
(18,0),
(19,0),
(20,0),
(21,0),
(22,0),
(23,0),
(24,0),
(25,0),
(26,0),
(27,0),
(28,0),
(29,0),
(30,0),
(31,0),
(32,0);
/*!40000 ALTER TABLE `oc_product_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_product_viewed`
--

DROP TABLE IF EXISTS `oc_product_viewed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_product_viewed` (
  `product_id` int(11) NOT NULL,
  `viewed` int(11) DEFAULT 0,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_product_viewed`
--

LOCK TABLES `oc_product_viewed` WRITE;
/*!40000 ALTER TABLE `oc_product_viewed` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_product_viewed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_return`
--

DROP TABLE IF EXISTS `oc_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_return` (
  `return_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `firstname` varchar(32) DEFAULT NULL,
  `lastname` varchar(32) DEFAULT NULL,
  `email` varchar(96) DEFAULT NULL,
  `telephone` varchar(32) DEFAULT NULL,
  `product_id` int(11) DEFAULT 0,
  `product` varchar(255) DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `quantity` int(4) DEFAULT 0,
  `opened` tinyint(1) DEFAULT 0,
  `return_reason_id` int(11) DEFAULT 0,
  `return_action_id` int(11) DEFAULT 0,
  `return_status_id` int(11) DEFAULT 0,
  `comment` text DEFAULT NULL,
  `date_ordered` date DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`return_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_return`
--

LOCK TABLES `oc_return` WRITE;
/*!40000 ALTER TABLE `oc_return` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_return` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_return_action`
--

DROP TABLE IF EXISTS `oc_return_action`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_return_action` (
  `return_action_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`return_action_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_return_action`
--

LOCK TABLES `oc_return_action` WRITE;
/*!40000 ALTER TABLE `oc_return_action` DISABLE KEYS */;
INSERT INTO `oc_return_action` VALUES
(1,2,'Ожидание возврата'),
(2,2,'Выдан кредит'),
(3,2,'Отправлена замена'),
(4,2,'Возмещено');
/*!40000 ALTER TABLE `oc_return_action` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_return_history`
--

DROP TABLE IF EXISTS `oc_return_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_return_history` (
  `return_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `return_id` int(11) DEFAULT NULL,
  `return_status_id` int(11) DEFAULT 0,
  `notify` tinyint(1) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`return_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_return_history`
--

LOCK TABLES `oc_return_history` WRITE;
/*!40000 ALTER TABLE `oc_return_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_return_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_return_reason`
--

DROP TABLE IF EXISTS `oc_return_reason`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_return_reason` (
  `return_reason_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(128) DEFAULT NULL,
  PRIMARY KEY (`return_reason_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_return_reason`
--

LOCK TABLES `oc_return_reason` WRITE;
/*!40000 ALTER TABLE `oc_return_reason` DISABLE KEYS */;
INSERT INTO `oc_return_reason` VALUES
(1,2,'Неисправен при получении'),
(2,2,'Получен другой товар'),
(3,2,'Ошибка заказа'),
(4,2,'Неисправен, укажите подробности'),
(5,2,'Другое, укажите подробности');
/*!40000 ALTER TABLE `oc_return_reason` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_return_status`
--

DROP TABLE IF EXISTS `oc_return_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_return_status` (
  `return_status_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL DEFAULT 0,
  `name` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`return_status_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_return_status`
--

LOCK TABLES `oc_return_status` WRITE;
/*!40000 ALTER TABLE `oc_return_status` DISABLE KEYS */;
INSERT INTO `oc_return_status` VALUES
(1,2,'Ожидание'),
(2,2,'Ожидание товара'),
(3,2,'Завершено');
/*!40000 ALTER TABLE `oc_return_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_review`
--

DROP TABLE IF EXISTS `oc_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_review` (
  `review_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `author` varchar(64) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `rating` int(1) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_review`
--

LOCK TABLES `oc_review` WRITE;
/*!40000 ALTER TABLE `oc_review` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_seo_url`
--

DROP TABLE IF EXISTS `oc_seo_url`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_seo_url` (
  `seo_url_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `language_id` int(11) DEFAULT NULL,
  `key` varchar(64) DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `keyword` varchar(768) DEFAULT NULL,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`seo_url_id`),
  KEY `store` (`store_id`),
  KEY `language` (`language_id`),
  KEY `keyword` (`keyword`),
  KEY `query` (`key`,`value`)
) ENGINE=InnoDB AUTO_INCREMENT=165 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_seo_url`
--

LOCK TABLES `oc_seo_url` WRITE;
/*!40000 ALTER TABLE `oc_seo_url` DISABLE KEYS */;
INSERT INTO `oc_seo_url` VALUES
(70,0,2,'language','en-gb','en-gb',-2),
(71,0,2,'route','information/information.info','info',0),
(72,0,2,'route','information/information','information',-1),
(73,0,2,'route','product/product','product',-1),
(74,0,2,'route','product/category','catalog',-1),
(75,0,2,'route','product/manufacturer','brands',-1),
(76,0,2,'route','product/manufacturer.info','brand',-2),
(77,0,2,'route','cms/blog','blog',-1),
(78,0,2,'route','cms/blog.info','article',-1),
(121,0,2,'path','1','dekor',0),
(122,0,2,'path','2','kuhnya',0),
(123,0,2,'path','3','tekstil',0),
(124,0,2,'path','4','osveshchenie',0),
(125,0,2,'path','5','hranenie-i-organizaciya',0),
(126,0,2,'product_id','1','keramicheskaya-vaza-luna',0),
(127,0,2,'product_id','2','aromaticheskaya-svecha-wood',0),
(128,0,2,'product_id','3','dekorativnaya-podushka-soft',0),
(129,0,2,'product_id','4','nastennye-chasy-minimal',0),
(130,0,2,'product_id','5','podnos-dekorativnyj-travertine',0),
(131,0,2,'product_id','6','interernyj-poster-horizon-v-rame',0),
(132,0,2,'product_id','7','skulpturnaya-statuetka-arch',0),
(133,0,2,'product_id','8','podsvechnik-keramicheskij-pillar',0),
(135,0,2,'product_id','10','nabor-tarelok-stone',0),
(136,0,2,'product_id','11','razdelochnaya-doska-oak',0),
(137,0,2,'product_id','12','zavarochnyj-chajnik-kyoto',0),
(138,0,2,'product_id','13','banka-dlya-sypuchih-produktov-seal',0),
(139,0,2,'product_id','14','nabor-pial-bowl-2-sht',0),
(140,0,2,'product_id','15','grafin-dlya-vody-pure',0),
(141,0,2,'product_id','16','maslenka-keramicheskaya-butter',0),
(142,0,2,'product_id','17','hlopkovyj-pled-cloud',0),
(143,0,2,'product_id','18','nabor-bannyh-polotenec-linen-2-sht',0),
(144,0,2,'product_id','19','komplekt-postelnogo-belya-calm',0),
(145,0,2,'product_id','20','lnyanaya-skatert-table',0),
(146,0,2,'product_id','21','steganoe-pokryvalo-dune',0),
(147,0,2,'product_id','22','nabor-kuhonnyh-polotenec-waffle-3-sht',0),
(148,0,2,'product_id','23','nastolnaya-lampa-nora',0),
(149,0,2,'product_id','24','nochnik-s-teplym-svetom-glow',0),
(150,0,2,'product_id','25','podvesnoj-svetilnik-dome',0),
(151,0,2,'product_id','26','torsher-minimalistichnyj-line',0),
(152,0,2,'product_id','27','dekorativnaya-girlyanda-warm-light',0),
(153,0,2,'product_id','28','derevyannyj-organajzer-grid',0),
(154,0,2,'product_id','29','korzina-dlya-hraneniya-wave',0),
(155,0,2,'product_id','30','korobka-dlya-hraneniya-s-kryshkoj-box',0),
(156,0,2,'product_id','31','nastennaya-polka-shelf-60',0),
(157,0,2,'product_id','32','organajzer-dlya-vannoj-tray',0),
(158,0,2,'information_id','1','o-magazine',0),
(159,0,2,'information_id','2','dostavka-i-oplata',0),
(160,0,2,'information_id','3','politika-konfidencialnosti',0),
(161,0,2,'route','extension/nordly/product/catalog','katalog',-1),
(162,0,2,'route','information/contact','kontakty',-1),
(164,0,2,'product_id','9','keramicheskaya-chashka-mug',0);
/*!40000 ALTER TABLE `oc_seo_url` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_setting`
--

DROP TABLE IF EXISTS `oc_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_setting` (
  `setting_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `code` varchar(128) DEFAULT NULL,
  `key` varchar(128) DEFAULT NULL,
  `value` mediumtext DEFAULT NULL,
  `serialized` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`setting_id`)
) ENGINE=InnoDB AUTO_INCREMENT=705 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_setting`
--

LOCK TABLES `oc_setting` WRITE;
/*!40000 ALTER TABLE `oc_setting` DISABLE KEYS */;
INSERT INTO `oc_setting` VALUES
(133,0,'currency_ecb','currency_ecb_status','1',0),
(134,0,'dashboard_activity','dashboard_activity_status','1',0),
(135,0,'dashboard_activity','dashboard_activity_sort_order','7',0),
(136,0,'dashboard_sale','dashboard_sale_status','1',0),
(137,0,'dashboard_sale','dashboard_sale_width','3',0),
(138,0,'dashboard_chart','dashboard_chart_status','1',0),
(139,0,'dashboard_chart','dashboard_chart_width','6',0),
(140,0,'dashboard_customer','dashboard_customer_status','1',0),
(141,0,'dashboard_customer','dashboard_customer_width','3',0),
(142,0,'dashboard_map','dashboard_map_status','1',0),
(143,0,'dashboard_map','dashboard_map_width','6',0),
(144,0,'dashboard_online','dashboard_online_status','1',0),
(145,0,'dashboard_online','dashboard_online_width','3',0),
(146,0,'dashboard_order','dashboard_order_sort_order','1',0),
(147,0,'dashboard_order','dashboard_order_status','1',0),
(148,0,'dashboard_order','dashboard_order_width','3',0),
(149,0,'dashboard_sale','dashboard_sale_sort_order','2',0),
(150,0,'dashboard_customer','dashboard_customer_sort_order','3',0),
(151,0,'dashboard_online','dashboard_online_sort_order','4',0),
(152,0,'dashboard_map','dashboard_map_sort_order','5',0),
(153,0,'dashboard_chart','dashboard_chart_sort_order','6',0),
(154,0,'dashboard_recent','dashboard_recent_status','1',0),
(155,0,'dashboard_recent','dashboard_recent_sort_order','8',0),
(156,0,'dashboard_activity','dashboard_activity_width','4',0),
(157,0,'dashboard_recent','dashboard_recent_width','8',0),
(158,0,'developer','developer_sass','1',0),
(160,0,'module_account','module_account_status','1',0),
(161,0,'module_topic','module_topic_status','1',0),
(170,0,'report_customer_activity','report_customer_activity_status','1',0),
(171,0,'report_customer_activity','report_customer_activity_sort_order','1',0),
(172,0,'report_customer_order','report_customer_order_status','1',0),
(173,0,'report_customer_order','report_customer_order_sort_order','2',0),
(174,0,'report_customer_reward','report_customer_reward_status','1',0),
(175,0,'report_customer_reward','report_customer_reward_sort_order','3',0),
(176,0,'report_customer_search','report_customer_search_status','1',0),
(177,0,'report_customer_search','report_customer_search_sort_order','4',0),
(178,0,'report_customer_transaction','report_customer_transaction_status','1',0),
(179,0,'report_customer_transaction','report_customer_transaction_sort_order','5',0),
(180,0,'report_customer','report_customer_status','1',0),
(181,0,'report_customer','report_customer_sort_order','6',0),
(182,0,'report_sale_tax','report_sale_tax_status','1',0),
(183,0,'report_sale_tax','report_sale_tax_sort_order','8',0),
(184,0,'report_sale_shipping','report_sale_shipping_status','1',0),
(185,0,'report_sale_shipping','report_sale_shipping_sort_order','9',0),
(186,0,'report_sale_return','report_sale_return_status','1',0),
(187,0,'report_sale_return','report_sale_return_sort_order','10',0),
(188,0,'report_sale_order','report_sale_order_status','1',0),
(189,0,'report_sale_order','report_sale_order_sort_order','11',0),
(190,0,'report_sale_coupon','report_sale_coupon_status','1',0),
(191,0,'report_sale_coupon','report_sale_coupon_sort_order','12',0),
(192,0,'report_product_viewed','report_product_viewed_status','1',0),
(193,0,'report_product_viewed','report_product_viewed_sort_order','13',0),
(194,0,'report_product_purchased','report_product_purchased_status','1',0),
(195,0,'report_product_purchased','report_product_purchased_sort_order','14',0),
(196,0,'report_marketing','report_marketing_status','1',0),
(197,0,'report_marketing','report_marketing_sort_order','15',0),
(198,0,'report_subscription','report_subscription_status','1',0),
(199,0,'report_subscription','report_subscription_sort_order','16',0),
(205,0,'theme_basic','theme_basic_status','1',0),
(206,0,'total_shipping','total_shipping_sort_order','3',0),
(207,0,'total_sub_total','total_sub_total_sort_order','1',0),
(208,0,'total_sub_total','total_sub_total_status','1',0),
(209,0,'total_tax','total_tax_sort_order','5',0),
(210,0,'total_tax','total_tax_status','1',0),
(211,0,'total_total','total_total_sort_order','9',0),
(212,0,'total_total','total_total_status','1',0),
(213,0,'total_credit','total_credit_sort_order','7',0),
(214,0,'total_credit','total_credit_status','1',0),
(215,0,'total_reward','total_reward_sort_order','2',0),
(216,0,'total_reward','total_reward_status','1',0),
(217,0,'total_shipping','total_shipping_status','1',0),
(218,0,'total_shipping','total_shipping_estimator','1',0),
(219,0,'total_coupon','total_coupon_sort_order','4',0),
(220,0,'total_coupon','total_coupon_status','1',0),
(221,0,'language_russian','language_russian_status','1',0),
(545,0,'config','config_shared','0',0),
(546,0,'config','config_fraud_detection','0',0),
(547,0,'config','config_description','{\"2\":{\"meta_title\":\"NORDLY — Home & Lifestyle Store | Пространство для жизни\",\"meta_description\":\"Интернет-магазин NORDLY: предметы декора, посуда для кухни, домашний текстиль, освещение и системы хранения в стиле скандинавского минимализма и Japandi.\",\"meta_keyword\":\"NORDLY, товары для дома, декор, кухня, текстиль, освещение, хранение\"}}',1),
(548,0,'config','config_session_expire','86400',0),
(549,0,'config','config_session_samesite','Strict',0),
(550,0,'config','config_theme','nordly',0),
(551,0,'config','config_layout_id','4',0),
(552,0,'config','config_country_id','109',0),
(553,0,'config','config_zone_id','1717',0),
(554,0,'config','config_timezone','Asia/Almaty',0),
(555,0,'config','config_language_catalog','ru-ru',0),
(556,0,'config','config_language_admin','ru-ru',0),
(557,0,'config','config_currency','KZT',0),
(558,0,'config','config_currency_auto','0',0),
(559,0,'config','config_currency_engine','ecb',0),
(560,0,'config','config_length_class_id','1',0),
(561,0,'config','config_weight_class_id','1',0),
(562,0,'config','config_product_description_length','100',0),
(563,0,'config','config_article_description_length','600',0),
(564,0,'config','config_pagination','12',0),
(565,0,'config','config_pagination_admin','10',0),
(566,0,'config','config_autocomplete_limit','5',0),
(567,0,'config','config_product_count','1',0),
(568,0,'config','config_product_filters','and',0),
(569,0,'config','config_product_search','and',0),
(570,0,'config','config_product_search_admin','and',0),
(571,0,'config','config_review_status','1',0),
(572,0,'config','config_review_guest','1',0),
(573,0,'config','config_cookie_id','0',0),
(574,0,'config','config_gdpr_id','0',0),
(575,0,'config','config_gdpr_limit','180',0),
(576,0,'config','config_tax','1',0),
(577,0,'config','config_tax_default','shipping',0),
(578,0,'config','config_tax_customer','shipping',0),
(579,0,'config','config_customer_online','0',0),
(580,0,'config','config_customer_online_expire','1',0),
(581,0,'config','config_customer_activity','0',0),
(582,0,'config','config_customer_search','0',0),
(583,0,'config','config_customer_group_id','1',0),
(584,0,'config','config_customer_group_display','[\"1\"]',1),
(585,0,'config','config_customer_price','0',0),
(586,0,'config','config_address_format_id','1',0),
(587,0,'config','config_account_id','3',0),
(588,0,'config','config_invoice_prefix','INV-2026-00',0),
(589,0,'config','config_cart_weight','1',0),
(590,0,'config','config_checkout_guest','1',0),
(591,0,'config','config_checkout_id','0',0),
(592,0,'config','config_order_status_id','1',0),
(593,0,'config','config_processing_status','[\"5\",\"1\",\"2\",\"12\",\"3\"]',1),
(594,0,'config','config_complete_status','[\"5\",\"3\"]',1),
(595,0,'config','config_void_status_id','16',0),
(596,0,'config','config_fraud_status_id','8',0),
(597,0,'config','config_subscription_status_id','1',0),
(598,0,'config','config_subscription_active_status_id','2',0),
(599,0,'config','config_subscription_expired_status_id','3',0),
(600,0,'config','config_subscription_suspended_status_id','4',0),
(601,0,'config','config_subscription_canceled_status_id','5',0),
(602,0,'config','config_subscription_failed_status_id','6',0),
(603,0,'config','config_subscription_denied_status_id','7',0),
(604,0,'config','config_stock_display','1',0),
(605,0,'config','config_stock_warning','1',0),
(606,0,'config','config_stock_checkout','0',0),
(607,0,'config','config_stock_status_id','7',0),
(608,0,'config','config_affiliate_status','1',0),
(609,0,'config','config_affiliate_approval','0',0),
(610,0,'config','config_affiliate_auto','0',0),
(611,0,'config','config_affiliate_commission','5',0),
(612,0,'config','config_affiliate_id','4',0),
(613,0,'config','config_return_id','0',0),
(614,0,'config','config_return_status_id','2',0),
(615,0,'config','config_logo','',0),
(616,0,'config','config_icon','catalog/opencart.ico',0),
(617,0,'config','config_image_default_width','300',0),
(618,0,'config','config_image_default_height','300',0),
(619,0,'config','config_image_thumb_width','800',0),
(620,0,'config','config_image_thumb_height','800',0),
(621,0,'config','config_image_popup_width','1000',0),
(622,0,'config','config_image_popup_height','1000',0),
(623,0,'config','config_image_category_width','800',0),
(624,0,'config','config_image_category_height','600',0),
(625,0,'config','config_image_article_width','1140',0),
(626,0,'config','config_image_article_height','380',0),
(627,0,'config','config_image_topic_width','1140',0),
(628,0,'config','config_image_topic_height','380',0),
(629,0,'config','config_image_product_width','600',0),
(630,0,'config','config_image_product_height','600',0),
(631,0,'config','config_image_additional_width','160',0),
(632,0,'config','config_image_additional_height','160',0),
(633,0,'config','config_image_related_width','250',0),
(634,0,'config','config_image_related_height','250',0),
(635,0,'config','config_image_compare_width','90',0),
(636,0,'config','config_image_compare_height','90',0),
(637,0,'config','config_image_wishlist_width','47',0),
(638,0,'config','config_image_wishlist_height','47',0),
(639,0,'config','config_image_cart_height','120',0),
(640,0,'config','config_image_cart_width','120',0),
(641,0,'config','config_image_location_height','268',0),
(642,0,'config','config_image_location_width','268',0),
(643,0,'config','config_open','Пн–Пт: 10:00–19:00, Сб: 11:00–17:00',0),
(644,0,'config','config_image','',0),
(645,0,'config','config_fax','',0),
(646,0,'config','config_telephone','+7 (700) 000-00-00',0),
(647,0,'config','config_geocode','',0),
(648,0,'config','config_owner','NORDLY — Home & Lifestyle Store',0),
(649,0,'config','config_address','г. Алматы, ул. Примерная, д. 12',0),
(650,0,'config','config_name','NORDLY',0),
(651,0,'config','config_seo_url','1',0),
(652,0,'config','config_file_max_size','20',0),
(653,0,'config','config_file_ext_allowed','zip\r\ntxt\r\npng\r\njpe\r\njpeg\r\nwebp\r\njpg\r\ngif\r\nbmp\r\nico\r\ntiff\r\ntif\r\nsvg\r\nsvgz\r\nzip\r\nrar\r\nmsi\r\ncab\r\nmp3\r\nmp4\r\nqt\r\nmov\r\npdf\r\npsd\r\nai\r\neps\r\nps\r\ndoc',0),
(654,0,'config','config_file_mime_allowed','text/plain\r\nimage/png\r\nimage/webp\r\nimage/jpeg\r\nimage/gif\r\nimage/bmp\r\nimage/tiff\r\nimage/svg+xml\r\napplication/zip\r\napplication/x-zip\r\napplication/x-zip-compressed\r\napplication/rar\r\napplication/x-rar\r\napplication/x-rar-compressed\r\napplication/octet-stream\r\naudio/mpeg\r\nvideo/mp4\r\nvideo/quicktime\r\napplication/pdf',0),
(655,0,'config','config_maintenance','0',0),
(656,0,'config','config_compression','0',0),
(657,0,'config','config_error_display','1',0),
(658,0,'config','config_error_log','1',0),
(659,0,'config','config_error_filename','error.log',0),
(660,0,'config','config_mail_engine','',0),
(661,0,'config','config_mail_parameter','',0),
(662,0,'config','config_mail_smtp_hostname','',0),
(663,0,'config','config_mail_smtp_username','',0),
(664,0,'config','config_mail_smtp_password','',0),
(665,0,'config','config_mail_smtp_port','25',0),
(666,0,'config','config_mail_smtp_timeout','5',0),
(667,0,'config','config_mail_alert_email','',0),
(668,0,'config','config_mail_alert','[\"order\"]',1),
(669,0,'config','config_captcha','basic',0),
(670,0,'config','config_captcha_page','[\"review\",\"return\",\"contact\"]',1),
(671,0,'config','config_2fa_expire','90',0),
(672,0,'config','config_login_attempts','5',0),
(673,0,'config','config_password_length','6',0),
(674,0,'config','config_email','hello@nordly.local',0),
(675,0,'config','config_encryption','fa65e89a05d5282f6eb9a7e5d0aec9dda05bd2472f70c5151578a21a975eb30f6a14c89eaffdab883a3649885e3ae0884f7ece4c0319fd0bfab95078d5a6727b20396164bc179ff7ed8020dabb00bdeceb7ef19edc6aad60e67b4b9d8c9b6987f90a0726db46e750ea042142648f60e995bca2ee7ab23f500b5118c70e5e2afbf08c40b95910b1fa957a8a172bb078a40f2e08e29aefcb8a19e9f824ad577bb86f5770408b1047064c4b1a082532356c087772a6793f6c6d6f356eef867b30dc618849d1b8a2353fd129a776e45354bbdc3ea53a49340ed50b03864910d6a54c13cdd24ff6a0b9ff90660cfebbb682f3caf9e0e80c75e67f01f53b35f0c26cb2fa0c6a80b62d77b3965073bbdc13904c0b28895dd79e730683815c5325428304a3ca3868a3b4b16f9105cf4d7b1f5e04dbd0214d0a1379b07b7d90ab7e4e910d950261b801f601ce37589baa9592a587fb1f46f358804d6d641e29b45f7c8aa531a4ff5a754f207d065f85bcd4d69b33a10641c7bd9389c5dd99ca28d91faf684a96596bb3b4ae23bcb122182de63bc18ff4d8435506602fd2995298bca75106f0f339a5c8b7a91f5c77182688512e4861a1deeaa4abe752ad84046d1a2a6de7a57641abaebff9aa8b502a1e53eb888257706422999b94b65c8fef547d8da718b9984dc0e5678394c405d79989f17ae4e414bed64951bac85b36f88796ba6806',0),
(676,0,'config','config_api_id','1',0),
(677,0,'config','config_meta_title','NORDLY — Home & Lifestyle Store | Пространство для жизни',0),
(678,0,'config','config_meta_description','Интернет-магазин NORDLY: предметы декора, посуда для кухни, домашний текстиль, освещение и системы хранения в стиле скандинавского минимализма и Japandi.',0),
(679,0,'config','config_meta_keyword','NORDLY, товары для дома, декор, кухня, текстиль, освещение, хранение',0),
(680,0,'config','config_comment','Самовывоз из шоурума в Алматы и курьерская доставка по городу.',0),
(681,0,'config','config_checkout_payment_address','0',0),
(682,0,'config','config_telephone_display','1',0),
(683,0,'config','config_telephone_required','1',0),
(684,0,'theme_nordly','theme_nordly_status','1',0),
(685,0,'shipping_pickup','shipping_pickup_status','1',0),
(686,0,'shipping_pickup','shipping_pickup_geo_zone_id','0',0),
(687,0,'shipping_pickup','shipping_pickup_sort_order','1',0),
(688,0,'shipping_flat','shipping_flat_status','1',0),
(689,0,'shipping_flat','shipping_flat_cost','1500',0),
(690,0,'shipping_flat','shipping_flat_tax_class_id','0',0),
(691,0,'shipping_flat','shipping_flat_geo_zone_id','0',0),
(692,0,'shipping_flat','shipping_flat_sort_order','2',0),
(693,0,'payment_cod','payment_cod_status','1',0),
(694,0,'payment_cod','payment_cod_order_status_id','1',0),
(695,0,'payment_cod','payment_cod_geo_zone_id','0',0),
(696,0,'payment_cod','payment_cod_sort_order','1',0),
(697,0,'payment_bank_transfer','payment_bank_transfer_status','1',0),
(698,0,'payment_bank_transfer','payment_bank_transfer_order_status_id','1',0),
(699,0,'payment_bank_transfer','payment_bank_transfer_geo_zone_id','0',0),
(700,0,'payment_bank_transfer','payment_bank_transfer_sort_order','2',0),
(701,0,'payment_bank_transfer','payment_bank_transfer_bank_2','После подтверждения заказа менеджер свяжется с вами и направит реквизиты для оплаты.',0),
(702,0,'payment_free_checkout','payment_free_checkout_status','0',0),
(703,0,'module_category','module_category_status','1',0),
(704,0,'module_filter','module_filter_status','1',0);
/*!40000 ALTER TABLE `oc_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_startup`
--

DROP TABLE IF EXISTS `oc_startup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_startup` (
  `startup_id` int(11) NOT NULL AUTO_INCREMENT,
  `description` text DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `action` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`startup_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_startup`
--

LOCK TABLES `oc_startup` WRITE;
/*!40000 ALTER TABLE `oc_startup` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_startup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_statistics`
--

DROP TABLE IF EXISTS `oc_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_statistics` (
  `statistics_id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(64) DEFAULT NULL,
  `value` decimal(15,4) DEFAULT NULL,
  PRIMARY KEY (`statistics_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_statistics`
--

LOCK TABLES `oc_statistics` WRITE;
/*!40000 ALTER TABLE `oc_statistics` DISABLE KEYS */;
INSERT INTO `oc_statistics` VALUES
(1,'order_sale',17800.0000),
(2,'order_processing',1.0000),
(3,'order_complete',0.0000),
(4,'order_other',0.0000),
(5,'returns',0.0000),
(6,'product',0.0000),
(7,'review',0.0000);
/*!40000 ALTER TABLE `oc_statistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_stock_status`
--

DROP TABLE IF EXISTS `oc_stock_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_stock_status` (
  `stock_status_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`stock_status_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_stock_status`
--

LOCK TABLES `oc_stock_status` WRITE;
/*!40000 ALTER TABLE `oc_stock_status` DISABLE KEYS */;
INSERT INTO `oc_stock_status` VALUES
(5,2,'Нет в наличии'),
(6,2,'2–3 дня'),
(7,2,'В наличии'),
(8,2,'Предзаказ');
/*!40000 ALTER TABLE `oc_stock_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_store`
--

DROP TABLE IF EXISTS `oc_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_store` (
  `store_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_store`
--

LOCK TABLES `oc_store` WRITE;
/*!40000 ALTER TABLE `oc_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription`
--

DROP TABLE IF EXISTS `oc_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription` (
  `subscription_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT 0,
  `store_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT NULL,
  `payment_address_id` int(11) DEFAULT 0,
  `payment_method` text DEFAULT NULL,
  `shipping_address_id` int(11) DEFAULT 0,
  `shipping_method` text DEFAULT NULL,
  `subscription_plan_id` int(11) DEFAULT 0,
  `trial_price` decimal(10,4) DEFAULT NULL,
  `trial_tax` decimal(10,4) DEFAULT NULL,
  `trial_frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `trial_cycle` smallint(6) DEFAULT 0,
  `trial_duration` smallint(6) DEFAULT 0,
  `trial_remaining` smallint(6) DEFAULT 0,
  `trial_status` tinyint(1) DEFAULT 0,
  `price` decimal(10,4) DEFAULT NULL,
  `tax` decimal(10,4) DEFAULT NULL,
  `frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `cycle` smallint(6) DEFAULT 0,
  `duration` smallint(6) DEFAULT 0,
  `remaining` smallint(6) DEFAULT 0,
  `date_next` datetime DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `subscription_status_id` int(11) DEFAULT 0,
  `language` varchar(5) DEFAULT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`subscription_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription`
--

LOCK TABLES `oc_subscription` WRITE;
/*!40000 ALTER TABLE `oc_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_history`
--

DROP TABLE IF EXISTS `oc_subscription_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_history` (
  `subscription_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `subscription_id` int(11) DEFAULT NULL,
  `subscription_status_id` int(11) DEFAULT 0,
  `notify` tinyint(1) DEFAULT 0,
  `comment` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`subscription_history_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_history`
--

LOCK TABLES `oc_subscription_history` WRITE;
/*!40000 ALTER TABLE `oc_subscription_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_subscription_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_log`
--

DROP TABLE IF EXISTS `oc_subscription_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_log` (
  `subscription_log_id` int(11) NOT NULL AUTO_INCREMENT,
  `subscription_id` int(11) DEFAULT NULL,
  `code` varchar(128) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`subscription_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_log`
--

LOCK TABLES `oc_subscription_log` WRITE;
/*!40000 ALTER TABLE `oc_subscription_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_subscription_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_option`
--

DROP TABLE IF EXISTS `oc_subscription_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_option` (
  `subscription_option_id` int(11) NOT NULL AUTO_INCREMENT,
  `subscription_id` int(11) DEFAULT NULL,
  `subscription_product_id` int(11) DEFAULT NULL,
  `product_option_id` int(11) DEFAULT NULL,
  `product_option_value_id` int(11) DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`subscription_option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_option`
--

LOCK TABLES `oc_subscription_option` WRITE;
/*!40000 ALTER TABLE `oc_subscription_option` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_subscription_option` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_plan`
--

DROP TABLE IF EXISTS `oc_subscription_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_plan` (
  `subscription_plan_id` int(11) NOT NULL AUTO_INCREMENT,
  `trial_frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `trial_duration` int(10) DEFAULT 0,
  `trial_cycle` int(10) DEFAULT 0,
  `trial_status` tinyint(4) DEFAULT 0,
  `frequency` enum('day','week','semi_month','month','year') DEFAULT NULL,
  `duration` int(10) DEFAULT 0,
  `cycle` int(10) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`subscription_plan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_plan`
--

LOCK TABLES `oc_subscription_plan` WRITE;
/*!40000 ALTER TABLE `oc_subscription_plan` DISABLE KEYS */;
INSERT INTO `oc_subscription_plan` VALUES
(1,NULL,0,0,0,'day',0,1,1,0),
(2,NULL,0,0,0,'month',10,1,1,0),
(3,NULL,0,0,0,'day',0,1,1,0);
/*!40000 ALTER TABLE `oc_subscription_plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_plan_description`
--

DROP TABLE IF EXISTS `oc_subscription_plan_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_plan_description` (
  `subscription_plan_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`subscription_plan_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_plan_description`
--

LOCK TABLES `oc_subscription_plan_description` WRITE;
/*!40000 ALTER TABLE `oc_subscription_plan_description` DISABLE KEYS */;
INSERT INTO `oc_subscription_plan_description` VALUES
(1,2,'Ежедневно'),
(2,2,'Еженедельно'),
(3,2,'Ежемесячно');
/*!40000 ALTER TABLE `oc_subscription_plan_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_product`
--

DROP TABLE IF EXISTS `oc_subscription_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_product` (
  `subscription_product_id` int(11) NOT NULL AUTO_INCREMENT,
  `subscription_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT 0,
  `order_product_id` int(11) DEFAULT 0,
  `product_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `model` varchar(255) DEFAULT NULL,
  `quantity` int(4) DEFAULT 0,
  `trial_price` decimal(10,4) DEFAULT NULL,
  `trial_tax` decimal(15,4) DEFAULT 0.0000,
  `price` decimal(10,4) DEFAULT NULL,
  `tax` decimal(15,4) DEFAULT 0.0000,
  PRIMARY KEY (`subscription_product_id`),
  KEY `subscription_id` (`subscription_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_product`
--

LOCK TABLES `oc_subscription_product` WRITE;
/*!40000 ALTER TABLE `oc_subscription_product` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_subscription_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_subscription_status`
--

DROP TABLE IF EXISTS `oc_subscription_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_subscription_status` (
  `subscription_status_id` int(11) NOT NULL AUTO_INCREMENT,
  `language_id` int(11) NOT NULL,
  `name` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`subscription_status_id`,`language_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_subscription_status`
--

LOCK TABLES `oc_subscription_status` WRITE;
/*!40000 ALTER TABLE `oc_subscription_status` DISABLE KEYS */;
INSERT INTO `oc_subscription_status` VALUES
(1,2,'Ожидание'),
(2,2,'Активна'),
(3,2,'Истекла'),
(4,2,'Приостановлена'),
(5,2,'Отменена'),
(6,2,'Ошибка'),
(7,2,'Отклонена');
/*!40000 ALTER TABLE `oc_subscription_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_tax_class`
--

DROP TABLE IF EXISTS `oc_tax_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_tax_class` (
  `tax_class_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(32) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`tax_class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_tax_class`
--

LOCK TABLES `oc_tax_class` WRITE;
/*!40000 ALTER TABLE `oc_tax_class` DISABLE KEYS */;
INSERT INTO `oc_tax_class` VALUES
(9,'Taxable Goods','Taxed goods'),
(10,'Downloadable Products','Downloadable');
/*!40000 ALTER TABLE `oc_tax_class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_tax_rate`
--

DROP TABLE IF EXISTS `oc_tax_rate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_tax_rate` (
  `tax_rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `geo_zone_id` int(11) DEFAULT 0,
  `name` varchar(32) DEFAULT NULL,
  `rate` decimal(15,4) DEFAULT 0.0000,
  `type` char(1) DEFAULT NULL,
  PRIMARY KEY (`tax_rate_id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_tax_rate`
--

LOCK TABLES `oc_tax_rate` WRITE;
/*!40000 ALTER TABLE `oc_tax_rate` DISABLE KEYS */;
INSERT INTO `oc_tax_rate` VALUES
(86,3,'VAT (20%)',20.0000,'P'),
(87,3,'Eco Tax (-2.00)',2.0000,'F');
/*!40000 ALTER TABLE `oc_tax_rate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_tax_rate_to_customer_group`
--

DROP TABLE IF EXISTS `oc_tax_rate_to_customer_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_tax_rate_to_customer_group` (
  `tax_rate_id` int(11) NOT NULL,
  `customer_group_id` int(11) NOT NULL,
  PRIMARY KEY (`tax_rate_id`,`customer_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_tax_rate_to_customer_group`
--

LOCK TABLES `oc_tax_rate_to_customer_group` WRITE;
/*!40000 ALTER TABLE `oc_tax_rate_to_customer_group` DISABLE KEYS */;
INSERT INTO `oc_tax_rate_to_customer_group` VALUES
(86,1),
(87,1);
/*!40000 ALTER TABLE `oc_tax_rate_to_customer_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_tax_rule`
--

DROP TABLE IF EXISTS `oc_tax_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_tax_rule` (
  `tax_rule_id` int(11) NOT NULL AUTO_INCREMENT,
  `tax_class_id` int(11) DEFAULT NULL,
  `tax_rate_id` int(11) DEFAULT NULL,
  `based` varchar(10) DEFAULT NULL,
  `priority` int(5) DEFAULT 1,
  PRIMARY KEY (`tax_rule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_tax_rule`
--

LOCK TABLES `oc_tax_rule` WRITE;
/*!40000 ALTER TABLE `oc_tax_rule` DISABLE KEYS */;
INSERT INTO `oc_tax_rule` VALUES
(120,10,87,'store',0),
(121,10,86,'payment',1),
(127,9,87,'shipping',2),
(128,9,86,'shipping',1);
/*!40000 ALTER TABLE `oc_tax_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_theme`
--

DROP TABLE IF EXISTS `oc_theme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_theme` (
  `theme_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `route` varchar(64) DEFAULT NULL,
  `code` mediumtext DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`theme_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_theme`
--

LOCK TABLES `oc_theme` WRITE;
/*!40000 ALTER TABLE `oc_theme` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_theme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_topic`
--

DROP TABLE IF EXISTS `oc_topic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_topic` (
  `topic_id` int(11) NOT NULL AUTO_INCREMENT,
  `sort_order` int(3) DEFAULT 0,
  `status` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`topic_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_topic`
--

LOCK TABLES `oc_topic` WRITE;
/*!40000 ALTER TABLE `oc_topic` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_topic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_topic_description`
--

DROP TABLE IF EXISTS `oc_topic_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_topic_description` (
  `topic_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_keyword` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`topic_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_topic_description`
--

LOCK TABLES `oc_topic_description` WRITE;
/*!40000 ALTER TABLE `oc_topic_description` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_topic_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_topic_to_layout`
--

DROP TABLE IF EXISTS `oc_topic_to_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_topic_to_layout` (
  `topic_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  `layout_id` int(11) DEFAULT 0,
  PRIMARY KEY (`topic_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_topic_to_layout`
--

LOCK TABLES `oc_topic_to_layout` WRITE;
/*!40000 ALTER TABLE `oc_topic_to_layout` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_topic_to_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_topic_to_store`
--

DROP TABLE IF EXISTS `oc_topic_to_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_topic_to_store` (
  `topic_id` int(11) NOT NULL,
  `store_id` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`topic_id`,`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_topic_to_store`
--

LOCK TABLES `oc_topic_to_store` WRITE;
/*!40000 ALTER TABLE `oc_topic_to_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_topic_to_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_translation`
--

DROP TABLE IF EXISTS `oc_translation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_translation` (
  `translation_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `language_id` int(11) DEFAULT NULL,
  `route` varchar(64) DEFAULT NULL,
  `key` varchar(64) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`translation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_translation`
--

LOCK TABLES `oc_translation` WRITE;
/*!40000 ALTER TABLE `oc_translation` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_translation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_upload`
--

DROP TABLE IF EXISTS `oc_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_upload` (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`upload_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_upload`
--

LOCK TABLES `oc_upload` WRITE;
/*!40000 ALTER TABLE `oc_upload` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_upload` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_user_authorize`
--

DROP TABLE IF EXISTS `oc_user_authorize`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_user_authorize` (
  `user_authorize_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `token` varchar(96) DEFAULT NULL,
  `total` int(1) DEFAULT 0,
  `ip` varchar(40) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  `date_expire` datetime DEFAULT NULL,
  PRIMARY KEY (`user_authorize_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_user_authorize`
--

LOCK TABLES `oc_user_authorize` WRITE;
/*!40000 ALTER TABLE `oc_user_authorize` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_user_authorize` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_user_group`
--

DROP TABLE IF EXISTS `oc_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_user_group` (
  `user_group_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) DEFAULT NULL,
  `permission` text DEFAULT NULL,
  PRIMARY KEY (`user_group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_user_group`
--

LOCK TABLES `oc_user_group` WRITE;
/*!40000 ALTER TABLE `oc_user_group` DISABLE KEYS */;
INSERT INTO `oc_user_group` VALUES
(1,'Administrator','{\"access\":[\"catalog/attribute\",\"catalog/attribute_group\",\"catalog/category\",\"catalog/download\",\"catalog/filter\",\"catalog/filter_group\",\"catalog/identifier\",\"catalog/information\",\"catalog/manufacturer\",\"catalog/option\",\"catalog/product\",\"catalog/review\",\"catalog/subscription_plan\",\"cms/antispam\",\"cms/article\",\"cms/comment\",\"cms/topic\",\"common/developer\",\"common/filemanager\",\"common/security\",\"customer/address\",\"customer/custom_field\",\"customer/customer\",\"customer/customer_approval\",\"customer/customer_group\",\"customer/gdpr\",\"design/banner\",\"design/layout\",\"design/seo_url\",\"design/theme\",\"design/translation\",\"error/exception\",\"event/modification\",\"extension/analytics\",\"extension/captcha\",\"extension/currency\",\"extension/dashboard\",\"extension/feed\",\"extension/fraud\",\"extension/language\",\"extension/ocn_language_russian/language/russian\",\"extension/marketplace\",\"extension/module\",\"extension/other\",\"extension/payment\",\"extension/report\",\"extension/shipping\",\"extension/theme\",\"extension/total\",\"localisation/address_format\",\"localisation/country\",\"localisation/currency\",\"localisation/geo_zone\",\"localisation/language\",\"localisation/length_class\",\"localisation/location\",\"localisation/order_status\",\"localisation/return_action\",\"localisation/return_reason\",\"localisation/return_status\",\"localisation/stock_status\",\"localisation/subscription_status\",\"localisation/tax_class\",\"localisation/tax_rate\",\"localisation/weight_class\",\"localisation/zone\",\"mail/affiliate\",\"mail/authorize\",\"mail/customer\",\"mail/forgotten\",\"mail/gdpr\",\"mail/returns\",\"mail/reward\",\"mail/subscription\",\"mail/transaction\",\"marketing/affiliate\",\"marketing/contact\",\"marketing/coupon\",\"marketing/marketing\",\"marketplace/api\",\"marketplace/cron\",\"marketplace/event\",\"marketplace/extension\",\"marketplace/installer\",\"marketplace/marketplace\",\"marketplace/modification\",\"marketplace/promotion\",\"marketplace/startup\",\"report/online\",\"report/report\",\"report/statistics\",\"sale/order\",\"sale/returns\",\"sale/subscription\",\"setting/setting\",\"setting/store\",\"tool/backup\",\"tool/log\",\"tool/notification\",\"tool/upgrade\",\"tool/upload\",\"user/api\",\"user/profile\",\"user/user\",\"user/user_permission\",\"extension/opencart/api/coupon\",\"extension/opencart/api/reward\",\"extension/opencart/captcha/basic\",\"extension/opencart/currency/ecb\",\"extension/opencart/currency/fixer\",\"extension/opencart/dashboard/activity\",\"extension/opencart/dashboard/chart\",\"extension/opencart/dashboard/customer\",\"extension/opencart/dashboard/map\",\"extension/opencart/dashboard/online\",\"extension/opencart/dashboard/order\",\"extension/opencart/dashboard/recent\",\"extension/opencart/dashboard/sale\",\"extension/opencart/fraud/ddos\",\"extension/opencart/fraud/ip\",\"extension/opencart/module/account\",\"extension/opencart/module/banner\",\"extension/opencart/module/bestseller\",\"extension/opencart/module/blog\",\"extension/opencart/module/category\",\"extension/opencart/module/featured\",\"extension/opencart/module/filter\",\"extension/opencart/module/html\",\"extension/opencart/module/information\",\"extension/opencart/module/latest\",\"extension/opencart/module/special\",\"extension/opencart/module/store\",\"extension/opencart/module/topic\",\"extension/opencart/payment/bank_transfer\",\"extension/opencart/payment/cheque\",\"extension/opencart/payment/cod\",\"extension/opencart/payment/free_checkout\",\"extension/opencart/report/customer\",\"extension/opencart/report/customer_activity\",\"extension/opencart/report/customer_order\",\"extension/opencart/report/customer_reward\",\"extension/opencart/report/customer_search\",\"extension/opencart/report/customer_transaction\",\"extension/opencart/report/marketing\",\"extension/opencart/report/product_purchased\",\"extension/opencart/report/product_viewed\",\"extension/opencart/report/sale_coupon\",\"extension/opencart/report/sale_order\",\"extension/opencart/report/sale_return\",\"extension/opencart/report/sale_shipping\",\"extension/opencart/report/sale_tax\",\"extension/opencart/report/subscription\",\"extension/opencart/shipping/flat\",\"extension/opencart/shipping/free\",\"extension/opencart/shipping/item\",\"extension/opencart/shipping/pickup\",\"extension/opencart/shipping/weight\",\"extension/opencart/theme/basic\",\"extension/opencart/total/coupon\",\"extension/opencart/total/credit\",\"extension/opencart/total/handling\",\"extension/opencart/total/low_order_fee\",\"extension/opencart/total/reward\",\"extension/opencart/total/shipping\",\"extension/opencart/total/sub_total\",\"extension/opencart/total/tax\",\"extension/opencart/total/total\",\"extension/nordly/theme/nordly\"],\"modify\":[\"catalog/attribute\",\"catalog/attribute_group\",\"catalog/category\",\"catalog/download\",\"catalog/filter\",\"catalog/filter_group\",\"catalog/identifier\",\"catalog/information\",\"catalog/manufacturer\",\"catalog/option\",\"catalog/product\",\"catalog/review\",\"catalog/subscription_plan\",\"cms/antispam\",\"cms/article\",\"cms/comment\",\"cms/topic\",\"common/developer\",\"common/filemanager\",\"common/security\",\"customer/address\",\"customer/custom_field\",\"customer/customer\",\"customer/customer_approval\",\"customer/customer_group\",\"customer/gdpr\",\"design/banner\",\"design/layout\",\"design/seo_url\",\"design/theme\",\"design/translation\",\"error/exception\",\"event/modification\",\"extension/analytics\",\"extension/captcha\",\"extension/currency\",\"extension/dashboard\",\"extension/feed\",\"extension/fraud\",\"extension/language\",\"extension/ocn_language_russian/language/russian\",\"extension/marketplace\",\"extension/module\",\"extension/other\",\"extension/payment\",\"extension/report\",\"extension/shipping\",\"extension/theme\",\"extension/total\",\"localisation/address_format\",\"localisation/country\",\"localisation/currency\",\"localisation/geo_zone\",\"localisation/language\",\"localisation/length_class\",\"localisation/location\",\"localisation/order_status\",\"localisation/return_action\",\"localisation/return_reason\",\"localisation/return_status\",\"localisation/stock_status\",\"localisation/subscription_status\",\"localisation/tax_class\",\"localisation/tax_rate\",\"localisation/weight_class\",\"localisation/zone\",\"mail/affiliate\",\"mail/authorize\",\"mail/customer\",\"mail/forgotten\",\"mail/gdpr\",\"mail/returns\",\"mail/reward\",\"mail/subscription\",\"mail/transaction\",\"marketing/affiliate\",\"marketing/contact\",\"marketing/coupon\",\"marketing/marketing\",\"marketplace/api\",\"marketplace/cron\",\"marketplace/event\",\"marketplace/extension\",\"marketplace/installer\",\"marketplace/marketplace\",\"marketplace/modification\",\"marketplace/promotion\",\"marketplace/startup\",\"report/online\",\"report/report\",\"report/statistics\",\"sale/order\",\"sale/returns\",\"sale/subscription\",\"setting/setting\",\"setting/store\",\"tool/backup\",\"tool/log\",\"tool/notification\",\"tool/upgrade\",\"tool/upload\",\"user/api\",\"user/profile\",\"user/user\",\"user/user_permission\",\"extension/opencart/api/coupon\",\"extension/opencart/api/reward\",\"extension/opencart/captcha/basic\",\"extension/opencart/currency/ecb\",\"extension/opencart/currency/fixer\",\"extension/opencart/dashboard/activity\",\"extension/opencart/dashboard/chart\",\"extension/opencart/dashboard/customer\",\"extension/opencart/dashboard/map\",\"extension/opencart/dashboard/online\",\"extension/opencart/dashboard/order\",\"extension/opencart/dashboard/recent\",\"extension/opencart/dashboard/sale\",\"extension/opencart/fraud/ddos\",\"extension/opencart/fraud/ip\",\"extension/opencart/module/account\",\"extension/opencart/module/banner\",\"extension/opencart/module/bestseller\",\"extension/opencart/module/blog\",\"extension/opencart/module/category\",\"extension/opencart/module/featured\",\"extension/opencart/module/filter\",\"extension/opencart/module/html\",\"extension/opencart/module/information\",\"extension/opencart/module/latest\",\"extension/opencart/module/special\",\"extension/opencart/module/store\",\"extension/opencart/module/topic\",\"extension/opencart/payment/bank_transfer\",\"extension/opencart/payment/cheque\",\"extension/opencart/payment/cod\",\"extension/opencart/payment/free_checkout\",\"extension/opencart/report/customer\",\"extension/opencart/report/customer_activity\",\"extension/opencart/report/customer_order\",\"extension/opencart/report/customer_reward\",\"extension/opencart/report/customer_search\",\"extension/opencart/report/customer_transaction\",\"extension/opencart/report/marketing\",\"extension/opencart/report/product_purchased\",\"extension/opencart/report/product_viewed\",\"extension/opencart/report/sale_coupon\",\"extension/opencart/report/sale_order\",\"extension/opencart/report/sale_return\",\"extension/opencart/report/sale_shipping\",\"extension/opencart/report/sale_tax\",\"extension/opencart/report/subscription\",\"extension/opencart/shipping/flat\",\"extension/opencart/shipping/free\",\"extension/opencart/shipping/item\",\"extension/opencart/shipping/pickup\",\"extension/opencart/shipping/weight\",\"extension/opencart/theme/basic\",\"extension/opencart/total/coupon\",\"extension/opencart/total/credit\",\"extension/opencart/total/handling\",\"extension/opencart/total/low_order_fee\",\"extension/opencart/total/reward\",\"extension/opencart/total/shipping\",\"extension/opencart/total/sub_total\",\"extension/opencart/total/tax\",\"extension/opencart/total/total\",\"extension/nordly/theme/nordly\"]}'),
(2,'Demonstration',''),
(3,'Marketing',''),
(4,'Product Data Entry',''),
(5,'Order Processing',''),
(6,'Accounting',''),
(7,'Customer Service',''),
(8,'Analysis',''),
(9,'Content WritIng','');
/*!40000 ALTER TABLE `oc_user_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_user_login`
--

DROP TABLE IF EXISTS `oc_user_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_user_login` (
  `user_login_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`user_login_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_user_login`
--

LOCK TABLES `oc_user_login` WRITE;
/*!40000 ALTER TABLE `oc_user_login` DISABLE KEYS */;
INSERT INTO `oc_user_login` VALUES
(1,1,'172.19.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.7977.167 Safari/537.36 Antigravity/2.38.0','2026-12-12 20:02:01');
/*!40000 ALTER TABLE `oc_user_login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_user_token`
--

DROP TABLE IF EXISTS `oc_user_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_user_token` (
  `user_token_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `code` text DEFAULT NULL,
  `type` varchar(10) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`user_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_user_token`
--

LOCK TABLES `oc_user_token` WRITE;
/*!40000 ALTER TABLE `oc_user_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `oc_user_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_weight_class`
--

DROP TABLE IF EXISTS `oc_weight_class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_weight_class` (
  `weight_class_id` int(11) NOT NULL AUTO_INCREMENT,
  `value` decimal(15,8) DEFAULT 0.00000000,
  PRIMARY KEY (`weight_class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_weight_class`
--

LOCK TABLES `oc_weight_class` WRITE;
/*!40000 ALTER TABLE `oc_weight_class` DISABLE KEYS */;
INSERT INTO `oc_weight_class` VALUES
(1,1.00000000),
(2,1000.00000000),
(3,2.20460000),
(4,35.27400000);
/*!40000 ALTER TABLE `oc_weight_class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_weight_class_description`
--

DROP TABLE IF EXISTS `oc_weight_class_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_weight_class_description` (
  `weight_class_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `title` varchar(32) DEFAULT NULL,
  `unit` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`weight_class_id`,`language_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_weight_class_description`
--

LOCK TABLES `oc_weight_class_description` WRITE;
/*!40000 ALTER TABLE `oc_weight_class_description` DISABLE KEYS */;
INSERT INTO `oc_weight_class_description` VALUES
(1,2,'Килограмм','кг'),
(2,2,'Грамм','г'),
(3,2,'Фунт','фунт'),
(4,2,'Унция','унц.');
/*!40000 ALTER TABLE `oc_weight_class_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_zone`
--

DROP TABLE IF EXISTS `oc_zone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_zone` (
  `zone_id` int(11) NOT NULL AUTO_INCREMENT,
  `country_id` int(11) DEFAULT NULL,
  `code` varchar(32) DEFAULT NULL,
  `status` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4474 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_zone`
--

LOCK TABLES `oc_zone` WRITE;
/*!40000 ALTER TABLE `oc_zone` DISABLE KEYS */;
INSERT INTO `oc_zone` VALUES
(1,1,'BDS',1),
(2,1,'BDG',1),
(3,1,'BGL',1),
(4,1,'BAL',1),
(5,1,'BAM',1),
(6,1,'FRA',1),
(7,1,'FYB',1),
(8,1,'GHA',1),
(9,1,'GHO',1),
(10,1,'HEL',1),
(11,1,'HER',1),
(12,1,'JOW',1),
(13,1,'KAB',1),
(14,1,'KAN',1),
(15,1,'KAP',1),
(16,1,'KHO',1),
(17,1,'KNR',1),
(18,1,'KDZ',1),
(19,1,'LAG',1),
(20,1,'LOW',1),
(21,1,'NAN',1),
(22,1,'NIM',1),
(23,1,'NUR',1),
(24,1,'ORU',1),
(25,1,'PIA',1),
(26,1,'PKA',1),
(27,1,'PAR',1),
(28,1,'SAM',1),
(29,1,'SAR',1),
(30,1,'TAK',1),
(31,1,'WAR',1),
(32,1,'ZAB',1),
(33,2,'BR',1),
(34,2,'BU',1),
(35,2,'DL',1),
(36,2,'DV',1),
(37,2,'DI',1),
(38,2,'DR',1),
(39,2,'EL',1),
(40,2,'ER',1),
(41,2,'FR',1),
(42,2,'GJ',1),
(43,2,'GR',1),
(44,2,'HA',1),
(45,2,'KA',1),
(46,2,'KB',1),
(47,2,'KC',1),
(48,2,'KO',1),
(49,2,'KR',1),
(50,2,'KU',1),
(51,2,'LB',1),
(52,2,'LE',1),
(53,2,'LU',1),
(54,2,'MM',1),
(55,2,'MK',1),
(56,2,'MT',1),
(57,2,'MR',1),
(58,2,'PQ',1),
(59,2,'PR',1),
(60,2,'PG',1),
(61,2,'PU',1),
(62,2,'SH',1),
(63,2,'SK',1),
(64,2,'SR',1),
(65,2,'TE',1),
(66,2,'TP',1),
(67,2,'TR',1),
(68,2,'VL',1),
(69,3,'01',1),
(70,3,'44',1),
(71,3,'46',1),
(72,3,'16',1),
(73,3,'23',1),
(74,3,'05',1),
(75,3,'08',1),
(76,3,'06',1),
(77,3,'07',1),
(78,3,'09',1),
(79,3,'34',1),
(80,3,'10',1),
(81,3,'35',1),
(82,3,'02',1),
(83,3,'26',1),
(84,3,'17',1),
(85,3,'32',1),
(86,3,'39',1),
(87,3,'36',1),
(88,3,'47',1),
(89,3,'24',1),
(90,3,'33',1),
(91,3,'18',1),
(92,3,'40',1),
(93,3,'03',1),
(94,3,'29',1),
(95,3,'26',1),
(96,3,'43',1),
(97,3,'27',1),
(98,3,'28',1),
(99,3,'45',1),
(100,3,'31',1),
(101,3,'30',1),
(102,3,'04',1),
(103,3,'48',1),
(104,3,'20',1),
(105,3,'19',1),
(106,3,'22',1),
(107,3,'21',1),
(108,3,'41',1),
(109,3,'11',1),
(110,3,'12',1),
(111,3,'14',1),
(112,3,'37',1),
(113,3,'42',1),
(114,3,'38',1),
(115,3,'15',1),
(116,3,'13',1),
(117,4,'E',1),
(118,4,'M',1),
(119,4,'R',1),
(120,4,'S',1),
(121,4,'W',1),
(122,5,'ALV',1),
(123,5,'CAN',1),
(124,5,'ENC',1),
(125,5,'ESE',1),
(126,5,'LMA',1),
(127,5,'ORD',1),
(128,5,'SJL',1),
(129,6,'BGO',1),
(130,6,'BGU',1),
(131,6,'BIE',1),
(132,6,'CAB',1),
(133,6,'CCU',1),
(134,6,'CNO',1),
(135,6,'CUS',1),
(136,6,'CNN',1),
(137,6,'HUA',1),
(138,6,'HUI',1),
(139,6,'LUA',1),
(140,6,'LNO',1),
(141,6,'LSU',1),
(142,6,'MAL',1),
(143,6,'MOX',1),
(144,6,'NAM',1),
(145,6,'UIG',1),
(146,6,'ZAI',1),
(147,9,'ASG',1),
(148,9,'ASJ',1),
(149,9,'ASM',1),
(150,9,'ASL',1),
(151,9,'ASR',1),
(152,9,'ASH',1),
(153,9,'BAR',1),
(154,9,'RED',1),
(155,10,'AN',1),
(156,10,'B',1),
(157,10,'K',1),
(158,10,'H',1),
(159,10,'U',1),
(160,10,'X',1),
(161,10,'W',1),
(162,10,'C',1),
(163,10,'E',1),
(164,10,'P',1),
(165,10,'Y',1),
(166,10,'L',1),
(167,10,'F',1),
(168,10,'M',1),
(169,10,'N',1),
(170,10,'Q',1),
(171,10,'R',1),
(172,10,'A',1),
(173,10,'J',1),
(174,10,'D',1),
(175,10,'Z',1),
(176,10,'S',1),
(177,10,'G',1),
(178,10,'V',1),
(179,10,'T',1),
(180,11,'AGT',1),
(181,11,'ARR',1),
(182,11,'ARM',1),
(183,11,'GEG',1),
(184,11,'KOT',1),
(185,11,'LOR',1),
(186,11,'SHI',1),
(187,11,'SYU',1),
(188,11,'TAV',1),
(189,11,'VAY',1),
(190,11,'YER',1),
(191,13,'ACT',1),
(192,13,'NSW',1),
(193,13,'NT',1),
(194,13,'QLD',1),
(195,13,'SA',1),
(196,13,'TAS',1),
(197,13,'VIC',1),
(198,13,'WA',1),
(199,14,'1',1),
(200,14,'2',1),
(201,14,'3',1),
(202,14,'4',1),
(203,14,'5',1),
(204,14,'6',1),
(205,14,'7',1),
(206,14,'8',1),
(207,14,'9',1),
(208,15,'AB',1),
(209,15,'ABS',1),
(210,15,'AGC',1),
(211,15,'AGM',1),
(212,15,'AGS',1),
(213,15,'AGA',1),
(214,15,'AGU',1),
(215,15,'AST',1),
(216,15,'BA',1),
(217,15,'BAB',1),
(218,15,'BAL',1),
(219,15,'BAR',1),
(220,15,'BEY',1),
(221,15,'BIL',1),
(222,15,'CAB',1),
(223,15,'CAL',1),
(224,15,'CUL',1),
(225,15,'DAS',1),
(226,15,'DAV',1),
(227,15,'FUZ',1),
(228,15,'GA',1),
(229,15,'GAD',1),
(230,15,'GOR',1),
(231,15,'GOY',1),
(232,15,'HAC',1),
(233,15,'IMI',1),
(234,15,'ISM',1),
(235,15,'KAL',1),
(236,15,'KUR',1),
(237,15,'LA',1),
(238,15,'LAC',1),
(239,15,'LAN',1),
(240,15,'LER',1),
(241,15,'MAS',1),
(242,15,'MI',1),
(243,15,'NA',1),
(244,15,'NEF',1),
(245,15,'OGU',1),
(246,15,'ORD',1),
(247,15,'QAB',1),
(248,15,'QAX',1),
(249,15,'QAZ',1),
(250,15,'QOB',1),
(251,15,'QBA',1),
(252,15,'QBI',1),
(253,15,'QUS',1),
(254,15,'SA',1),
(255,15,'SAT',1),
(256,15,'SAB',1),
(257,15,'SAD',1),
(258,15,'SAH',1),
(259,15,'SAK',1),
(260,15,'SAL',1),
(261,15,'SM',1),
(262,15,'SMI',1),
(263,15,'SKR',1),
(264,15,'SMX',1),
(265,15,'SAR',1),
(266,15,'SIY',1),
(267,15,'SS',1),
(268,15,'SUS',1),
(269,15,'TAR',1),
(270,15,'TOV',1),
(271,15,'UCA',1),
(272,15,'XA',1),
(273,15,'XAC',1),
(274,15,'XAN',1),
(275,15,'XIZ',1),
(276,15,'XCI',1),
(277,15,'XVD',1),
(278,15,'YAR',1),
(279,15,'YEV',1),
(280,15,'ZAN',1),
(281,15,'ZAQ',1),
(282,15,'ZAR',1),
(283,15,'NX',1),
(284,16,'ACK',1),
(285,16,'BER',1),
(286,16,'BIM',1),
(287,16,'BLK',1),
(288,16,'CAT',1),
(289,16,'CAB',1),
(290,16,'CAN',1),
(291,16,'CEL',1),
(292,16,'FRE',1),
(293,16,'CRO',1),
(294,16,'EGB',1),
(295,16,'EXU',1),
(296,16,'GRD',1),
(297,16,'HAR',1),
(298,16,'HOP',1),
(299,16,'INA',1),
(300,16,'LNG',1),
(301,16,'MAN',1),
(302,16,'MAY',1),
(303,16,'MOO',1),
(304,16,'NAB',1),
(305,16,'NAN',1),
(306,16,'NEL',1),
(307,16,'RAG',1),
(308,16,'RUM',1),
(309,16,'SAL',1),
(310,16,'SAB',1),
(311,16,'SAN',1),
(312,16,'SEL',1),
(313,16,'SWE',1),
(314,16,'WGB',1),
(315,17,'CAP',1),
(316,17,'CEN',1),
(317,17,'MUH',1),
(318,17,'NOR',1),
(319,17,'SOU',1),
(320,18,'BAR',1),
(321,18,'CHI',1),
(322,18,'DHA',1),
(323,18,'KHU',1),
(324,18,'RAJ',1),
(325,18,'SYL',1),
(326,19,'CC',1),
(327,19,'AND',1),
(328,19,'GEO',1),
(329,19,'JAM',1),
(330,19,'JOH',1),
(331,19,'JOS',1),
(332,19,'LUC',1),
(333,19,'MIC',1),
(334,19,'PET',1),
(335,19,'PHI',1),
(336,19,'THO',1),
(337,20,'BR',1),
(338,20,'HO',1),
(339,20,'HM',1),
(340,20,'HR',1),
(341,20,'MA',1),
(342,20,'MI',1),
(343,20,'VI',1),
(344,21,'VAN',1),
(345,21,'WBR',1),
(346,21,'WHT',1),
(347,21,'WLG',1),
(348,21,'VLI',1),
(349,21,'WLX',1),
(350,21,'WNA',1),
(351,21,'VOV',1),
(352,21,'VBR',1),
(353,21,'VWV',1),
(354,22,'BZ',1),
(355,22,'CY',1),
(356,22,'CR',1),
(357,22,'OW',1),
(358,22,'SC',1),
(359,22,'TO',1),
(360,23,'AL',1),
(361,23,'AK',1),
(362,23,'AQ',1),
(363,23,'BO',1),
(364,23,'CO',1),
(365,23,'DO',1),
(366,23,'KO',1),
(367,23,'LI',1),
(368,23,'MO',1),
(369,23,'OU',1),
(370,23,'PL',1),
(371,23,'ZO',1),
(372,24,'DS',1),
(373,24,'HC',1),
(374,24,'HA',1),
(375,24,'PG',1),
(376,24,'PB',1),
(377,24,'GC',1),
(378,24,'SG',1),
(379,24,'SA',1),
(380,24,'SM',1),
(381,24,'SH',1),
(382,24,'WA',1),
(383,25,'BUM',1),
(384,25,'CHU',1),
(385,25,'DAG',1),
(386,25,'GAS',1),
(387,25,'HAA',1),
(388,25,'LHU',1),
(389,25,'MON',1),
(390,25,'PAR',1),
(391,25,'PEM',1),
(392,25,'PUN',1),
(393,25,'SJO',1),
(394,25,'SAT',1),
(395,25,'SAR',1),
(396,25,'THI',1),
(397,25,'TRG',1),
(398,25,'TRY',1),
(399,25,'TRO',1),
(400,25,'TSI',1),
(401,25,'WPH',1),
(402,25,'ZHE',1),
(403,26,'BEN',1),
(404,26,'CHU',1),
(405,26,'COC',1),
(406,26,'LPZ',1),
(407,26,'ORU',1),
(408,26,'PAN',1),
(409,26,'POT',1),
(410,26,'SCZ',1),
(411,26,'TAR',1),
(412,27,'BRO',1),
(413,27,'FUS',1),
(414,27,'FPO',1),
(415,27,'FTU',1),
(416,27,'FZE',1),
(417,27,'FBP',1),
(418,27,'FSB',1),
(419,27,'FHN',1),
(420,27,'FZH',1),
(421,27,'FSA',1),
(422,27,'FZA',1),
(423,27,'SBL',1),
(424,27,'SDO',1),
(425,27,'SBI',1),
(426,27,'SVL',1),
(427,27,'SSR',1),
(428,27,'SFO',1),
(429,27,'STR',1),
(430,28,'CE',1),
(431,28,'GH',1),
(432,28,'KD',1),
(433,28,'KT',1),
(434,28,'KW',1),
(435,28,'NG',1),
(436,28,'NE',1),
(437,28,'NW',1),
(438,28,'SE',1),
(439,28,'SO',1),
(440,30,'AC',1),
(441,30,'AL',1),
(442,30,'AP',1),
(443,30,'AM',1),
(444,30,'BA',1),
(445,30,'CE',1),
(446,30,'DF',1),
(447,30,'ES',1),
(448,30,'GO',1),
(449,30,'MA',1),
(450,30,'MT',1),
(451,30,'MS',1),
(452,30,'MG',1),
(453,30,'PA',1),
(454,30,'PB',1),
(455,30,'PR',1),
(456,30,'PE',1),
(457,30,'PI',1),
(458,30,'RJ',1),
(459,30,'RN',1),
(460,30,'RS',1),
(461,30,'RO',1),
(462,30,'RR',1),
(463,30,'SC',1),
(464,30,'SP',1),
(465,30,'SE',1),
(466,30,'TO',1),
(467,31,'PB',1),
(468,31,'SI',1),
(469,31,'NI',1),
(470,31,'TB',1),
(471,31,'EA',1),
(472,31,'DI',1),
(473,31,'EG',1),
(474,31,'DG',1),
(475,32,'BEL',1),
(476,32,'BRM',1),
(477,32,'TEM',1),
(478,32,'TUT',1),
(479,33,'',1),
(480,33,'',1),
(481,33,'',1),
(482,33,'',1),
(483,33,'',1),
(484,33,'',1),
(485,33,'',1),
(486,33,'',1),
(487,33,'',1),
(488,33,'',1),
(489,33,'',1),
(490,33,'',1),
(491,33,'',1),
(492,33,'',1),
(493,33,'',1),
(494,33,'',1),
(495,33,'',1),
(496,33,'',1),
(497,33,'',1),
(498,33,'',1),
(499,33,'',1),
(500,33,'',1),
(501,33,'',1),
(502,33,'',1),
(503,33,'',1),
(504,33,'',1),
(505,33,'',1),
(506,34,'BAL',1),
(507,34,'BAM',1),
(508,34,'BAN',1),
(509,34,'BAZ',1),
(510,34,'BOR',1),
(511,34,'BLG',1),
(512,34,'BOK',1),
(513,34,'COM',1),
(514,34,'GAN',1),
(515,34,'GNA',1),
(516,34,'GOU',1),
(517,34,'HOU',1),
(518,34,'IOA',1),
(519,34,'KAD',1),
(520,34,'KEN',1),
(521,34,'KOD',1),
(522,34,'KOP',1),
(523,34,'KOS',1),
(524,34,'KOL',1),
(525,34,'KOT',1),
(526,34,'KOW',1),
(527,34,'LER',1),
(528,34,'LOR',1),
(529,34,'MOU',1),
(530,34,'NAH',1),
(531,34,'NAM',1),
(532,34,'NAY',1),
(533,34,'NOU',1),
(534,34,'OUB',1),
(535,34,'OUD',1),
(536,34,'PAS',1),
(537,34,'PON',1),
(538,34,'SAG',1),
(539,34,'SAM',1),
(540,34,'SEN',1),
(541,34,'SIS',1),
(542,34,'SOM',1),
(543,34,'SOR',1),
(544,34,'TAP',1),
(545,34,'TUY',1),
(546,34,'YAG',1),
(547,34,'YAT',1),
(548,34,'ZIR',1),
(549,34,'ZOD',1),
(550,34,'ZOW',1),
(551,35,'BB',1),
(552,35,'BJ',1),
(553,35,'BR',1),
(554,35,'CA',1),
(555,35,'CI',1),
(556,35,'GI',1),
(557,35,'KR',1),
(558,35,'KY',1),
(559,35,'KI',1),
(560,35,'MA',1),
(561,35,'MU',1),
(562,35,'MY',1),
(563,35,'MW',1),
(564,35,'NG',1),
(565,35,'RT',1),
(566,35,'RY',1),
(567,36,'PP',1),
(568,36,'PS',1),
(569,36,'PA',1),
(570,36,'KB',1),
(571,36,'BM',1),
(572,36,'BA',1),
(573,36,'KM',1),
(574,36,'KN',1),
(575,36,'KU',1),
(576,36,'KO',1),
(577,36,'KT',1),
(578,36,'KP',1),
(579,36,'KL',1),
(580,36,'KK',1),
(581,36,'KR',1),
(582,36,'MK',1),
(583,36,'OM',1),
(584,36,'PU',1),
(585,36,'PR',1),
(586,36,'PG',1),
(587,36,'RK',1),
(588,36,'SI',1),
(589,36,'ST',1),
(590,36,'SR',1),
(591,36,'TK',1),
(592,37,'ADA',1),
(593,37,'CEN',1),
(594,37,'EST',1),
(595,37,'EXN',1),
(596,37,'LIT',1),
(597,37,'NOR',1),
(598,37,'NOT',1),
(599,37,'OUE',1),
(600,37,'SUD',1),
(601,37,'SOU',1),
(602,38,'AB',1),
(603,38,'BC',1),
(604,38,'MB',1),
(605,38,'NB',1),
(606,38,'NL',1),
(607,38,'NT',1),
(608,38,'NS',1),
(609,38,'NU',1),
(610,38,'ON',1),
(611,38,'PE',1),
(612,38,'QC',1),
(613,38,'SK',1),
(614,38,'YT',1),
(615,39,'BV',1),
(616,39,'BR',1),
(617,39,'CS',1),
(618,39,'MA',1),
(619,39,'MO',1),
(620,39,'PA',1),
(621,39,'PN',1),
(622,39,'PR',1),
(623,39,'RG',1),
(624,39,'SL',1),
(625,39,'CA',1),
(626,39,'CR',1),
(627,39,'SD',1),
(628,39,'SF',1),
(629,39,'SN',1),
(630,39,'SV',1),
(631,39,'TA',1),
(632,40,'CR',1),
(633,40,'EA',1),
(634,40,'ML',1),
(635,40,'ST',1),
(636,40,'SP',1),
(637,40,'SK',1),
(638,40,'WD',1),
(639,40,'WN',1),
(640,41,'BBA',1),
(641,41,'BKO',1),
(642,41,'HKO',1),
(643,41,'HMB',1),
(644,41,'KEM',1),
(645,41,'LOB',1),
(646,41,'MKD',1),
(647,41,'MBO',1),
(648,41,'NMM',1),
(649,41,'OMP',1),
(650,41,'OUK',1),
(651,41,'OUH',1),
(652,41,'OPE',1),
(653,41,'VAK',1),
(654,41,'NGR',1),
(655,41,'SMB',1),
(656,41,'BAN',1),
(657,42,'BA',1),
(658,42,'BI',1),
(659,42,'BE',1),
(660,42,'CB',1),
(661,42,'GU',1),
(662,42,'KA',1),
(663,42,'LA',1),
(664,42,'LC',1),
(665,42,'LR',1),
(666,42,'MK',1),
(667,42,'MC',1),
(668,42,'OU',1),
(669,42,'SA',1),
(670,42,'TA',1),
(671,43,'AI',1),
(672,43,'AN',1),
(673,43,'AR',1),
(674,43,'AT',1),
(675,43,'BI',1),
(676,43,'CO',1),
(677,43,'LI',1),
(678,43,'LL',1),
(679,43,'MA',1),
(680,43,'ML',1),
(681,43,'RM',1),
(682,43,'TA',1),
(683,43,'VS',1),
(684,44,'AN',1),
(685,44,'BE',1),
(686,44,'CH',1),
(687,44,'FU',1),
(688,44,'GA',1),
(689,44,'GU',1),
(690,44,'GX',1),
(691,44,'GZ',1),
(692,44,'HA',1),
(693,44,'HB',1),
(694,44,'HL',1),
(695,44,'HE',1),
(696,44,'HK',1),
(697,44,'HU',1),
(698,44,'HN',1),
(699,44,'IM',1),
(700,44,'JI',1),
(701,44,'JX',1),
(702,44,'JL',1),
(703,44,'LI',1),
(704,44,'MA',1),
(705,44,'NI',1),
(706,44,'SH',1),
(707,44,'SA',1),
(708,44,'SG',1),
(709,44,'SX',1),
(710,44,'SI',1),
(711,44,'TI',1),
(712,44,'XI',1),
(713,44,'YU',1),
(714,44,'ZH',1),
(715,46,'D',1),
(716,46,'H',1),
(717,46,'O',1),
(718,46,'S',1),
(719,46,'W',1),
(720,47,'AMA',1),
(721,47,'ANT',1),
(722,47,'ARA',1),
(723,47,'ATL',1),
(724,47,'DC',1),
(725,47,'BOL',1),
(726,47,'BOY',1),
(727,47,'CAL',1),
(728,47,'CAQ',1),
(729,47,'CAS',1),
(730,47,'CAU',1),
(731,47,'CES',1),
(732,47,'CHO',1),
(733,47,'COR',1),
(734,47,'CUN',1),
(735,47,'GNA',1),
(736,47,'GJR',1),
(737,47,'GUV',1),
(738,47,'HUI',1),
(739,47,'MAG',1),
(740,47,'MET',1),
(741,47,'NAR',1),
(742,47,'NSA',1),
(743,47,'PUT',1),
(744,47,'QUI',1),
(745,47,'RIS',1),
(746,47,'SAP',1),
(747,47,'SAN',1),
(748,47,'SUC',1),
(749,47,'TOL',1),
(750,47,'VAC',1),
(751,47,'VAU',1),
(752,47,'VID',1),
(753,48,'G',1),
(754,48,'A',1),
(755,48,'M',1),
(756,49,'BO',1),
(757,49,'BR',1),
(758,49,'CU',1),
(759,49,'CO',1),
(760,49,'KO',1),
(761,49,'LE',1),
(762,49,'LI',1),
(763,49,'NI',1),
(764,49,'PL',1),
(765,49,'PO',1),
(766,49,'SA',1),
(767,50,'PU',1),
(768,50,'RK',1),
(769,50,'MK',1),
(770,50,'PE',1),
(771,50,'NI',1),
(772,50,'SU',1),
(773,50,'PA',1),
(774,50,'AI',1),
(775,50,'MA',1),
(776,50,'TA',1),
(777,50,'MT',1),
(778,50,'AT',1),
(779,50,'MU',1),
(780,50,'RR',1),
(781,50,'MG',1),
(782,51,'AL',1),
(783,51,'CA',1),
(784,51,'GU',1),
(785,51,'HE',1),
(786,51,'LI',1),
(787,51,'PU',1),
(788,51,'SJ',1),
(789,52,'ABE',1),
(790,52,'ABI',1),
(791,52,'ABO',1),
(792,52,'ADI',1),
(793,52,'ADZ',1),
(794,52,'AGB',1),
(795,52,'AGN',1),
(796,52,'ALE',1),
(797,52,'BOC',1),
(798,52,'BAN',1),
(799,52,'BEO',1),
(800,52,'BIA',1),
(801,52,'BDK',1),
(802,52,'BGN',1),
(803,52,'BFL',1),
(804,52,'BKE',1),
(805,52,'BNA',1),
(806,52,'BDL',1),
(807,52,'DKL',1),
(808,52,'DBU',1),
(809,52,'DAL',1),
(810,52,'DAN',1),
(811,52,'DAO',1),
(812,52,'DIM',1),
(813,52,'DIV',1),
(814,52,'DUE',1),
(815,52,'FER',1),
(816,52,'GAG',1),
(817,52,'GBA',1),
(818,52,'GLA',1),
(819,52,'GUI',1),
(820,52,'ISS',1),
(821,52,'JAC',1),
(822,52,'KAT',1),
(823,52,'KOR',1),
(824,52,'LAK',1),
(825,52,'MAN',1),
(826,52,'MKN',1),
(827,52,'MBA',1),
(828,52,'ODI',1),
(829,52,'OUM',1),
(830,52,'SAK',1),
(831,52,'SPE',1),
(832,52,'SAS',1),
(833,52,'SEG',1),
(834,52,'SIN',1),
(835,52,'SOU',1),
(836,52,'TAB',1),
(837,52,'TAN',1),
(838,52,'TIE',1),
(839,52,'TIN',1),
(840,52,'TIA',1),
(841,52,'TBA',1),
(842,52,'TLP',1),
(843,52,'TMD',1),
(844,52,'VAV',1),
(845,52,'YAM',1),
(846,52,'ZUE',1),
(847,53,'BB',1),
(848,53,'GZ',1),
(849,53,'DN',1),
(850,53,'IS',1),
(851,53,'KA',1),
(852,53,'KK',1),
(853,53,'KZ',1),
(854,53,'LS',1),
(855,53,'ME',1),
(856,53,'OB',1),
(857,53,'PS',1),
(858,53,'PG',1),
(859,53,'SK',1),
(860,53,'SM',1),
(861,53,'BP',1),
(862,53,'SD',1),
(863,53,'VA',1),
(864,53,'VP',1),
(865,53,'VS',1),
(866,53,'ZA',1),
(867,53,'ZG',1),
(868,54,'CA',1),
(869,54,'CD',1),
(870,54,'CI',1),
(871,54,'CH',1),
(872,54,'GR',1),
(873,54,'GU',1),
(874,54,'HO',1),
(875,54,'IJ',1),
(876,54,'LH',1),
(877,54,'LT',1),
(878,54,'MA',1),
(879,54,'PR',1),
(880,54,'SS',1),
(881,54,'SC',1),
(882,54,'VC',1),
(883,55,'F',1),
(884,55,'K',1),
(885,55,'A',1),
(886,55,'I',1),
(887,55,'N',1),
(888,55,'P',1),
(889,56,'U',1),
(890,56,'C',1),
(891,56,'B',1),
(892,56,'K',1),
(893,56,'H',1),
(894,56,'L',1),
(895,56,'T',1),
(896,56,'M',1),
(897,56,'E',1),
(898,56,'P',1),
(899,56,'A',1),
(900,56,'S',1),
(901,56,'J',1),
(902,56,'Z',1),
(903,57,'81',1),
(904,57,'82',1),
(905,57,'83',1),
(906,57,'FO',1),
(907,57,'84',1),
(908,57,'85',1),
(919,58,'S',1),
(920,58,'K',1),
(921,58,'J',1),
(922,58,'O',1),
(923,58,'T',1),
(924,59,'AND',1),
(925,59,'DAV',1),
(926,59,'GEO',1),
(927,59,'JOH',1),
(928,59,'JOS',1),
(929,59,'LUK',1),
(930,59,'MAR',1),
(931,59,'PAT',1),
(932,59,'PAU',1),
(933,59,'PET',1),
(934,60,'DN',1),
(935,60,'AZ',1),
(936,60,'BC',1),
(937,60,'BH',1),
(938,60,'DJ',1),
(939,60,'DU',1),
(940,60,'EL',1),
(941,60,'SY',1),
(942,60,'ET',1),
(943,60,'HM',1),
(944,60,'IN',1),
(945,60,'AL',1),
(946,60,'RO',1),
(947,60,'VE',1),
(948,60,'MT',1),
(949,60,'MN',1),
(950,60,'MC',1),
(951,60,'MP',1),
(952,60,'PD',1),
(953,60,'PR',1),
(954,60,'PP',1),
(955,60,'SL',1),
(956,60,'SM',1),
(957,60,'SH',1),
(958,60,'SC',1),
(959,60,'JO',1),
(960,60,'SJ',1),
(961,60,'PM',1),
(962,60,'SA',1),
(963,60,'ST',1),
(964,60,'SD',1),
(965,60,'VA',1),
(966,61,'AL',1),
(967,61,'AN',1),
(968,61,'BA',1),
(969,61,'BO',1),
(970,61,'CO',1),
(971,61,'DI',1),
(972,61,'ER',1),
(973,61,'LA',1),
(974,61,'LI',1),
(975,61,'MT',1),
(976,61,'MF',1),
(977,61,'OE',1),
(978,61,'VI',1),
(979,62,'AZU',1),
(980,62,'BOL',1),
(981,62,'CAN',1),
(982,62,'CAR',1),
(983,62,'CHI',1),
(984,62,'COT',1),
(985,62,'EOR',1),
(986,62,'ESM',1),
(987,62,'GPS',1),
(988,62,'GUA',1),
(989,62,'IMB',1),
(990,62,'LOJ',1),
(991,62,'LRO',1),
(992,62,'MAN',1),
(993,62,'MSA',1),
(994,62,'NAP',1),
(995,62,'ORE',1),
(996,62,'PAS',1),
(997,62,'PIC',1),
(998,62,'SUC',1),
(999,62,'TUN',1),
(1000,62,'ZCH',1),
(1001,63,'DHY',1),
(1002,63,'BAM',1),
(1003,63,'BHY',1),
(1004,63,'FYM',1),
(1005,63,'GBY',1),
(1006,63,'IDR',1),
(1007,63,'IML',1),
(1008,63,'JZH',1),
(1009,63,'MFY',1),
(1010,63,'MNY',1),
(1011,63,'QHR',1),
(1012,63,'QLY',1),
(1013,63,'WJD',1),
(1014,63,'SHQ',1),
(1015,63,'SWY',1),
(1016,63,'ASW',1),
(1017,63,'ASY',1),
(1018,63,'BSW',1),
(1019,63,'BSD',1),
(1020,63,'DMY',1),
(1021,63,'JNS',1),
(1022,63,'KSH',1),
(1023,63,'MAT',1),
(1024,63,'QIN',1),
(1025,63,'SHS',1),
(1026,63,'SUH',1),
(1027,64,'AH',1),
(1028,64,'CA',1),
(1029,64,'CH',1),
(1030,64,'CU',1),
(1031,64,'LB',1),
(1032,64,'PZ',1),
(1033,64,'UN',1),
(1034,64,'MO',1),
(1035,64,'SM',1),
(1036,64,'SS',1),
(1037,64,'SV',1),
(1038,64,'SA',1),
(1039,64,'SO',1),
(1040,64,'US',1),
(1041,65,'AN',1),
(1042,65,'BN',1),
(1043,65,'BS',1),
(1044,65,'CS',1),
(1045,65,'KN',1),
(1046,65,'LI',1),
(1047,65,'WN',1),
(1048,66,'MA',1),
(1049,66,'KE',1),
(1050,66,'DK',1),
(1051,66,'SK',1),
(1052,66,'DE',1),
(1053,66,'BR',1),
(1054,67,'HA',1),
(1055,67,'HI',1),
(1056,67,'IV',1),
(1057,67,'JA',1),
(1058,67,'JO',1),
(1059,67,'LV',1),
(1060,67,'LA',1),
(1061,67,'PA',1),
(1062,67,'PO',1),
(1063,67,'RA',1),
(1064,67,'SA',1),
(1065,67,'TA',1),
(1066,67,'VA',1),
(1067,67,'VI',1),
(1068,67,'VO',1),
(1069,68,'AF',1),
(1070,68,'AH',1),
(1071,68,'BG',1),
(1072,68,'GB',1),
(1073,68,'HR',1),
(1074,68,'OR',1),
(1075,68,'SM',1),
(1076,68,'SN',1),
(1077,68,'TG',1),
(1078,68,'AA',1),
(1079,68,'DD',1),
(1080,71,'C',1),
(1081,71,'N',1),
(1082,71,'E',1),
(1083,71,'W',1),
(1084,71,'R',1),
(1085,72,'AL',1),
(1086,72,'ES',1),
(1087,72,'IS',1),
(1088,72,'LS',1),
(1089,72,'LA',1),
(1090,72,'OU',1),
(1114,74,'01',1),
(1115,74,'02',1),
(1116,74,'03',1),
(1117,74,'04',1),
(1118,74,'05',1),
(1119,74,'06',1),
(1120,74,'07',1),
(1121,74,'08',1),
(1122,74,'09',1),
(1123,74,'10',1),
(1124,74,'11',1),
(1125,74,'12',1),
(1126,74,'13',1),
(1127,74,'14',1),
(1128,74,'15',1),
(1129,74,'16',1),
(1130,74,'17',1),
(1131,74,'18',1),
(1132,74,'19',1),
(1133,74,'2A',1),
(1134,74,'2B',1),
(1135,74,'21',1),
(1136,74,'22',1),
(1137,74,'23',1),
(1138,74,'24',1),
(1139,74,'25',1),
(1140,74,'26',1),
(1141,74,'27',1),
(1142,74,'28',1),
(1143,74,'29',1),
(1144,74,'30',1),
(1145,74,'31',1),
(1146,74,'32',1),
(1147,74,'33',1),
(1148,74,'34',1),
(1149,74,'35',1),
(1150,74,'36',1),
(1151,74,'37',1),
(1152,74,'38',1),
(1153,74,'39',1),
(1154,74,'40',1),
(1155,74,'41',1),
(1156,74,'42',1),
(1157,74,'43',1),
(1158,74,'44',1),
(1159,74,'45',1),
(1160,74,'46',1),
(1161,74,'47',1),
(1162,74,'48',1),
(1163,74,'49',1),
(1164,74,'50',1),
(1165,74,'51',1),
(1166,74,'52',1),
(1167,74,'53',1),
(1168,74,'54',1),
(1169,74,'55',1),
(1170,74,'56',1),
(1171,74,'57',1),
(1172,74,'58',1),
(1173,74,'59',1),
(1174,74,'60',1),
(1175,74,'61',1),
(1176,74,'62',1),
(1177,74,'63',1),
(1178,74,'64',1),
(1179,74,'65',1),
(1180,74,'66',1),
(1181,74,'67',1),
(1182,74,'68',1),
(1183,74,'69',1),
(1184,74,'70',1),
(1185,74,'71',1),
(1186,74,'72',1),
(1187,74,'73',1),
(1188,74,'74',1),
(1189,74,'75',1),
(1190,74,'76',1),
(1191,74,'77',1),
(1192,74,'78',1),
(1193,74,'79',1),
(1194,74,'80',1),
(1195,74,'81',1),
(1196,74,'82',1),
(1197,74,'83',1),
(1198,74,'84',1),
(1199,74,'85',1),
(1200,74,'86',1),
(1201,74,'87',1),
(1202,74,'88',1),
(1203,74,'89',1),
(1204,74,'90',1),
(1205,74,'91',1),
(1206,74,'92',1),
(1207,74,'93',1),
(1208,74,'94',1),
(1209,74,'95',1),
(1210,76,'M',1),
(1211,76,'T',1),
(1212,76,'I',1),
(1213,76,'V',1),
(1214,76,'S',1),
(1215,77,'C',1),
(1216,77,'K',1),
(1217,77,'A',1),
(1218,77,'P',1),
(1219,77,'D',1),
(1220,78,'ES',1),
(1221,78,'HO',1),
(1222,78,'MO',1),
(1223,78,'NG',1),
(1224,78,'NY',1),
(1225,78,'OI',1),
(1226,78,'OL',1),
(1227,78,'OM',1),
(1228,78,'WN',1),
(1229,79,'BJ',1),
(1230,79,'BS',1),
(1231,79,'BR',1),
(1232,79,'JA',1),
(1233,79,'KA',1),
(1234,79,'KE',1),
(1235,79,'KU',1),
(1236,79,'MA',1),
(1237,79,'LR',1),
(1238,79,'CR',1),
(1239,79,'NB',1),
(1240,79,'UR',1),
(1241,79,'WE',1),
(1242,80,'AB',1),
(1243,80,'AJ',1),
(1244,80,'TB',1),
(1245,80,'GU',1),
(1246,80,'IM',1),
(1247,80,'KA',1),
(1248,80,'KK',1),
(1249,80,'MM',1),
(1250,80,'RL',1),
(1251,80,'SZ',1),
(1252,80,'SJ',1),
(1253,80,'SK',1),
(1254,81,'BW',1),
(1255,81,'BY',1),
(1256,81,'BE',1),
(1257,81,'BB',1),
(1258,81,'HB',1),
(1259,81,'HH',1),
(1260,81,'HE',1),
(1261,81,'MV',1),
(1262,81,'NI',1),
(1263,81,'NW',1),
(1264,81,'RP',1),
(1265,81,'SL',1),
(1266,81,'SN',1),
(1267,81,'ST',1),
(1268,81,'SH',1),
(1269,81,'TH',1),
(1270,82,'AS',1),
(1271,82,'BA',1),
(1272,82,'CE',1),
(1273,82,'EA',1),
(1274,82,'GA',1),
(1275,82,'NO',1),
(1276,82,'UE',1),
(1277,82,'UW',1),
(1278,82,'VO',1),
(1279,82,'WE',1),
(1280,84,'AT',1),
(1281,84,'CN',1),
(1282,84,'CM',1),
(1283,84,'CR',1),
(1284,84,'EM',1),
(1285,84,'EP',1),
(1286,84,'II',1),
(1287,84,'NA',1),
(1288,84,'PP',1),
(1289,84,'SA',1),
(1290,84,'TH',1),
(1291,84,'WG',1),
(1292,84,'WM',1),
(1293,85,'A',1),
(1294,85,'T',1),
(1295,85,'K',1),
(1296,86,'A',1),
(1297,86,'D',1),
(1298,86,'G',1),
(1299,86,'J',1),
(1300,86,'M',1),
(1301,86,'P',1),
(1302,86,'C',1),
(1303,86,'Q',1),
(1304,89,'AV',1),
(1305,89,'BV',1),
(1306,89,'CM',1),
(1307,89,'CQ',1),
(1308,89,'PE',1),
(1309,89,'PR',1),
(1310,89,'QC',1),
(1311,89,'ES',1),
(1312,89,'GU',1),
(1313,89,'HU',1),
(1314,89,'IZ',1),
(1315,89,'JA',1),
(1316,89,'JU',1),
(1317,89,'QZ',1),
(1318,89,'RE',1),
(1319,89,'ST',1),
(1320,89,'SM',1),
(1321,89,'SR',1),
(1322,89,'SO',1),
(1323,89,'SU',1),
(1324,89,'TO',1),
(1325,89,'ZA',1),
(1326,90,'CNK',1),
(1327,90,'BYL',1),
(1328,90,'BFA',1),
(1329,90,'BOK',1),
(1330,90,'COY',1),
(1331,90,'DBL',1),
(1332,90,'DLB',1),
(1333,90,'DGR',1),
(1334,90,'DBR',1),
(1335,90,'FRN',1),
(1336,90,'FRC',1),
(1337,90,'FRI',1),
(1338,90,'GAO',1),
(1339,90,'GCD',1),
(1340,90,'KNK',1),
(1341,90,'KRN',1),
(1342,90,'KND',1),
(1343,90,'KSD',1),
(1344,90,'KBA',1),
(1345,90,'KDA',1),
(1346,90,'KRA',1),
(1347,90,'LAB',1),
(1348,90,'LLM',1),
(1349,90,'LOL',1),
(1350,90,'MCT',1),
(1351,90,'MAL',1),
(1352,90,'MAM',1),
(1353,90,'MAN',1),
(1354,90,'NZR',1),
(1355,90,'PIT',1),
(1356,90,'SIG',1),
(1357,90,'TLM',1),
(1358,90,'TOG',1),
(1359,90,'YOM',1),
(1360,91,'BF',1),
(1361,91,'BB',1),
(1362,91,'BS',1),
(1363,91,'BL',1),
(1364,91,'CA',1),
(1365,91,'GA',1),
(1366,91,'OI',1),
(1367,91,'QU',1),
(1368,91,'TO',1),
(1369,92,'BW',1),
(1370,92,'CM',1),
(1371,92,'DM',1),
(1372,92,'EC',1),
(1373,92,'EW',1),
(1374,92,'MB',1),
(1375,92,'PM',1),
(1376,92,'PI',1),
(1377,92,'UD',1),
(1378,92,'UT',1),
(1379,93,'AR',1),
(1380,93,'CE',1),
(1381,93,'GA',1),
(1382,93,'ND',1),
(1383,93,'NE',1),
(1384,93,'NO',1),
(1385,93,'OU',1),
(1386,93,'SD',1),
(1387,93,'SE',1),
(1388,94,'F',1),
(1389,94,'M',1),
(1390,94,'S',1),
(1391,94,'H',1),
(1392,95,'AT',1),
(1393,95,'CH',1),
(1394,95,'CL',1),
(1395,95,'CM',1),
(1396,95,'CP',1),
(1397,95,'CR',1),
(1398,95,'PA',1),
(1399,95,'FM',1),
(1400,95,'GD',1),
(1401,95,'IN',1),
(1402,95,'IB',1),
(1403,95,'PZ',1),
(1404,95,'LE',1),
(1405,95,'OC',1),
(1406,95,'OL',1),
(1407,95,'SB',1),
(1408,95,'VA',1),
(1409,95,'YO',1),
(1410,96,'HCW',1),
(1411,96,'HEA',1),
(1412,96,'HSO',1),
(1413,96,'HWC',1),
(1414,96,'KKC',1),
(1415,96,'KKT',1),
(1416,96,'KSS',1),
(1417,96,'KWT',1),
(1418,96,'KYT',1),
(1419,96,'NIS',1),
(1420,96,'NKT',1),
(1421,96,'NNO',1),
(1422,96,'NSK',1),
(1423,96,'NST',1),
(1424,96,'NTP',1),
(1425,96,'NTW',1),
(1426,96,'NTM',1),
(1427,96,'NYL',1),
(1467,98,'AL',1),
(1468,98,'HF',1),
(1469,98,'NE',1),
(1470,98,'NV',1),
(1471,98,'SL',1),
(1472,98,'SN',1),
(1473,98,'VF',1),
(1474,98,'VL',1),
(1475,99,'AN',1),
(1476,99,'AP',1),
(1477,99,'AR',1),
(1478,99,'AS',1),
(1479,99,'BR',1),
(1480,99,'CH',1),
(1481,99,'DH',1),
(1483,99,'DL',1),
(1484,99,'GA',1),
(1485,99,'GJ',1),
(1486,99,'HR',1),
(1487,99,'HP',1),
(1488,99,'JK',1),
(1489,99,'KA',1),
(1490,99,'KL',1),
(1491,99,'LD',1),
(1492,99,'MP',1),
(1493,99,'MH',1),
(1494,99,'MN',1),
(1495,99,'ML',1),
(1496,99,'MZ',1),
(1497,99,'NL',1),
(1498,99,'OR',1),
(1499,99,'PY',1),
(1500,99,'PB',1),
(1501,99,'RJ',1),
(1502,99,'SK',1),
(1503,99,'TN',1),
(1504,99,'TR',1),
(1505,99,'UP',1),
(1506,99,'WB',1),
(1507,100,'AC',1),
(1508,100,'BA',1),
(1509,100,'BT',1),
(1510,100,'BE',1),
(1511,100,'BD',1),
(1512,100,'GO',1),
(1513,100,'JK',1),
(1514,100,'JA',1),
(1515,100,'JB',1),
(1516,100,'JT',1),
(1517,100,'JI',1),
(1518,100,'KB',1),
(1519,100,'KS',1),
(1520,100,'KT',1),
(1521,100,'KI',1),
(1522,100,'BB',1),
(1523,100,'LA',1),
(1524,100,'MA',1),
(1525,100,'MU',1),
(1526,100,'NB',1),
(1527,100,'NT',1),
(1528,100,'PA',1),
(1529,100,'RI',1),
(1530,100,'SN',1),
(1531,100,'ST',1),
(1532,100,'SG',1),
(1533,100,'SA',1),
(1534,100,'SB',1),
(1535,100,'SS',1),
(1536,100,'SU',1),
(1537,100,'YO',1),
(1538,101,'TEH',1),
(1539,101,'QOM',1),
(1540,101,'MKZ',1),
(1541,101,'QAZ',1),
(1542,101,'GIL',1),
(1543,101,'ARD',1),
(1544,101,'ZAN',1),
(1545,101,'EAZ',1),
(1546,101,'WEZ',1),
(1547,101,'KRD',1),
(1548,101,'HMD',1),
(1549,101,'KRM',1),
(1550,101,'ILM',1),
(1551,101,'LRS',1),
(1552,101,'KZT',1),
(1553,101,'CMB',1),
(1554,101,'KBA',1),
(1555,101,'BSH',1),
(1556,101,'FAR',1),
(1557,101,'HRM',1),
(1558,101,'SBL',1),
(1559,101,'KRB',1),
(1560,101,'YZD',1),
(1561,101,'EFH',1),
(1562,101,'SMN',1),
(1563,101,'MZD',1),
(1564,101,'GLS',1),
(1565,101,'NKH',1),
(1566,101,'RKH',1),
(1567,101,'SKH',1),
(1568,102,'BD',1),
(1569,102,'SD',1),
(1570,102,'DY',1),
(1571,102,'WS',1),
(1572,102,'MY',1),
(1573,102,'BA',1),
(1574,102,'DQ',1),
(1575,102,'MU',1),
(1576,102,'QA',1),
(1577,102,'BB',1),
(1578,102,'KB',1),
(1579,102,'NJ',1),
(1580,102,'AB',1),
(1581,102,'NN',1),
(1582,102,'DH',1),
(1583,102,'AL',1),
(1584,102,'KI',1),
(1585,102,'SL',1),
(1586,103,'CA',1),
(1587,103,'CV',1),
(1588,103,'CL',1),
(1589,103,'CO',1),
(1590,103,'DO',1),
(1591,103,'DU',1),
(1592,103,'GA',1),
(1593,103,'KE',1),
(1594,103,'KI',1),
(1595,103,'KL',1),
(1596,103,'LA',1),
(1597,103,'LE',1),
(1598,103,'LI',1),
(1599,103,'LO',1),
(1600,103,'LU',1),
(1601,103,'MA',1),
(1602,103,'ME',1),
(1603,103,'MO',1),
(1604,103,'OF',1),
(1605,103,'RO',1),
(1606,103,'SL',1),
(1607,103,'TI',1),
(1608,103,'WA',1),
(1609,103,'WE',1),
(1610,103,'WX',1),
(1611,103,'WI',1),
(1612,104,'BS',1),
(1613,104,'BH',1),
(1614,104,'EA',1),
(1615,104,'GA',1),
(1616,104,'HA',1),
(1617,104,'JM',1),
(1618,104,'JE',1),
(1619,104,'NE',1),
(1620,104,'SE',1),
(1621,104,'SH',1),
(1622,104,'TA',1),
(1643,106,'CLA',1),
(1644,106,'HAN',1),
(1645,106,'KIN',1),
(1646,106,'MAN',1),
(1647,106,'POR',1),
(1648,106,'AND',1),
(1649,106,'ANN',1),
(1650,106,'CAT',1),
(1651,106,'ELI',1),
(1652,106,'JAM',1),
(1653,106,'MAR',1),
(1654,106,'THO',1),
(1655,106,'TRL',1),
(1656,106,'WML',1),
(1657,107,'AI',1),
(1658,107,'AK',1),
(1659,107,'AO',1),
(1660,107,'CH',1),
(1661,107,'EH',1),
(1662,107,'FK',1),
(1663,107,'FU',1),
(1664,107,'FS',1),
(1665,107,'GI',1),
(1666,107,'GU',1),
(1667,107,'HI',1),
(1668,107,'HO',1),
(1669,107,'HY',1),
(1670,107,'IB',1),
(1671,107,'IS',1),
(1672,107,'IW',1),
(1673,107,'KA',1),
(1674,107,'KG',1),
(1675,107,'KN',1),
(1676,107,'KO',1),
(1677,107,'KU',1),
(1678,107,'KY',1),
(1679,107,'MI',1),
(1680,107,'MY',1),
(1681,107,'MZ',1),
(1682,107,'NA',1),
(1683,107,'NG',1),
(1684,107,'NR',1),
(1685,107,'NI',1),
(1686,107,'OI',1),
(1687,107,'OK',1),
(1688,107,'ON',1),
(1689,107,'OS',1),
(1690,107,'SA',1),
(1691,107,'SI',1),
(1692,107,'SH',1),
(1693,107,'SM',1),
(1694,107,'SZ',1),
(1695,107,'TO',1),
(1696,107,'TS',1),
(1697,107,'TK',1),
(1698,107,'TT',1),
(1699,107,'TY',1),
(1700,107,'WA',1),
(1701,107,'YA',1),
(1702,107,'YM',1),
(1703,107,'YN',1),
(1704,108,'AM',1),
(1705,108,'AJ',1),
(1706,108,'AA',1),
(1707,108,'AB',1),
(1708,108,'AK',1),
(1709,108,'AL',1),
(1710,108,'AT',1),
(1711,108,'AZ',1),
(1712,108,'IR',1),
(1713,108,'JA',1),
(1714,108,'MA',1),
(1715,108,'MD',1),
(1716,109,'AL',1),
(1717,109,'AC',1),
(1718,109,'AM',1),
(1719,109,'AQ',1),
(1720,109,'AS',1),
(1721,109,'AT',1),
(1722,109,'BA',1),
(1723,109,'BY',1),
(1724,109,'MA',1),
(1725,109,'ON',1),
(1726,109,'PA',1),
(1727,109,'QA',1),
(1728,109,'QO',1),
(1729,109,'QY',1),
(1730,109,'SH',1),
(1731,109,'SO',1),
(1732,109,'ZH',1),
(1733,110,'CE',1),
(1734,110,'CO',1),
(1735,110,'EA',1),
(1736,110,'NA',1),
(1737,110,'NE',1),
(1738,110,'NY',1),
(1739,110,'RV',1),
(1740,110,'WE',1),
(1741,111,'AG',1),
(1742,111,'AM',1),
(1743,111,'AK',1),
(1744,111,'AO',1),
(1745,111,'BA',1),
(1746,111,'BE',1),
(1747,111,'bT',1),
(1748,111,'KA',1),
(1749,111,'KR',1),
(1750,111,'KU',1),
(1751,111,'MI',1),
(1752,111,'MN',1),
(1753,111,'ME',1),
(1754,111,'NI',1),
(1755,111,'NO',1),
(1756,111,'ON',1),
(1757,111,'TT',1),
(1758,111,'TR',1),
(1759,111,'TM',1),
(1760,111,'TW',1),
(1761,111,'TE',1),
(1762,112,'CHA',1),
(1763,112,'HAB',1),
(1764,112,'HAN',1),
(1765,112,'HWB',1),
(1766,112,'HWN',1),
(1767,112,'KAN',1),
(1768,112,'PYB',1),
(1769,112,'PYN',1),
(1770,112,'YAN',1),
(1771,112,'NAJ',1),
(1772,112,'PYO',1),
(1788,114,'AL',1),
(1789,114,'AA',1),
(1790,114,'AF',1),
(1791,114,'AJ',1),
(1792,114,'HA',1),
(1793,115,'GB',1),
(1794,115,'B',1),
(1795,115,'C',1),
(1796,115,'J',1),
(1797,115,'N',1),
(1798,115,'O',1),
(1799,115,'T',1),
(1800,115,'Y',1),
(1801,116,'VT',1),
(1802,116,'AT',1),
(1803,116,'BK',1),
(1804,116,'BL',1),
(1805,116,'CH',1),
(1806,116,'HO',1),
(1807,116,'KH',1),
(1808,116,'LM',1),
(1809,116,'LP',1),
(1810,116,'OU',1),
(1811,116,'PH',1),
(1812,116,'SL',1),
(1813,116,'SV',1),
(1814,116,'VI',1),
(1815,116,'XA',1),
(1816,116,'XE',1),
(1817,116,'XI',1),
(1818,116,'XN',1),
(1852,119,'BE',1),
(1853,119,'BB',1),
(1854,119,'LE',1),
(1855,119,'MF',1),
(1856,119,'MS',1),
(1857,119,'MH',1),
(1858,119,'MK',1),
(1859,119,'QN',1),
(1860,119,'QT',1),
(1861,119,'TT',1),
(1862,120,'BI',1),
(1863,120,'BG',1),
(1864,120,'GB',1),
(1865,120,'CM',1),
(1866,120,'GG',1),
(1867,120,'GK',1),
(1868,120,'LO',1),
(1869,120,'MG',1),
(1870,120,'ML',1),
(1871,120,'MS',1),
(1872,120,'NB',1),
(1873,120,'RC',1),
(1874,120,'SN',1),
(1875,121,'AJ',1),
(1876,121,'AZ',1),
(1877,121,'FA',1),
(1878,121,'JA',1),
(1879,121,'JU',1),
(1880,121,'KH',1),
(1881,121,'KU',1),
(1882,121,'NK',1),
(1883,121,'AS',1),
(1884,121,'AW',1),
(1885,121,'ZA',1),
(1886,121,'BA',1),
(1887,121,'DA',1),
(1888,121,'GD',1),
(1889,121,'GY',1),
(1890,121,'MI',1),
(1891,121,'MZ',1),
(1892,121,'SB',1),
(1893,121,'SW',1),
(1894,121,'SU',1),
(1895,121,'TL',1),
(1896,121,'TH',1),
(1897,121,'TU',1),
(1898,121,'YA',1),
(1899,121,'ZL',1),
(1900,122,'V',1),
(1901,122,'A',1),
(1902,122,'B',1),
(1903,122,'N',1),
(1904,122,'E',1),
(1905,122,'M',1),
(1906,122,'T',1),
(1907,122,'R',1),
(1908,122,'G',1),
(1909,122,'L',1),
(1910,122,'P',1),
(1911,123,'AL',1),
(1912,123,'KA',1),
(1913,123,'KL',1),
(1914,123,'MA',1),
(1915,123,'PA',1),
(1916,123,'SI',1),
(1917,123,'TA',1),
(1918,123,'TE',1),
(1919,123,'UT',1),
(1920,123,'VI',1),
(1921,124,'DD',1),
(1922,124,'DC',1),
(1923,124,'DR',1),
(1924,124,'DV',1),
(1925,124,'DW',1),
(1926,124,'GG',1),
(1927,124,'GE',1),
(1928,124,'GR',1),
(1929,124,'LL',1),
(1930,124,'LC',1),
(1931,124,'LE',1),
(1932,124,'LM',1),
(1933,125,'OLF',1),
(1934,125,'ANT',1),
(1935,125,'LAZ',1),
(1936,125,'CAT',1),
(1937,125,'LAW',1),
(1938,127,'AN',1),
(1939,127,'AS',1),
(1940,127,'FN',1),
(1941,127,'MJ',1),
(1942,127,'TM',1),
(1943,127,'TL',1),
(1944,128,'BLK',1),
(1945,128,'BLT',1),
(1946,128,'CKW',1),
(1947,128,'CRD',1),
(1948,128,'CTP',1),
(1949,128,'DDZ',1),
(1950,128,'DWA',1),
(1951,128,'KRG',1),
(1952,128,'KSG',1),
(1953,128,'LKM',1),
(1954,128,'LLG',1),
(1955,128,'MCG',1),
(1956,128,'MGC',1),
(1957,128,'MCH',1),
(1958,128,'MLJ',1),
(1959,128,'MWZ',1),
(1960,128,'MZM',1),
(1961,128,'NTU',1),
(1962,128,'NKB',1),
(1963,128,'NKH',1),
(1964,128,'NSJ',1),
(1965,128,'NTI',1),
(1966,128,'PHL',1),
(1967,128,'RMP',1),
(1968,128,'SLM',1),
(1969,128,'THY',1),
(1970,128,'ZBA',1),
(1971,129,'MY-01',1),
(1972,129,'MY-02',1),
(1973,129,'MY-03',1),
(1974,129,'MY-15',1),
(1975,129,'MY-04',1),
(1976,129,'MY-05',1),
(1977,129,'MY-06',1),
(1978,129,'MY-08',1),
(1979,129,'MY-09',1),
(1980,129,'MY-07',1),
(1981,129,'MY-12',1),
(1982,129,'MY-13',1),
(1983,129,'MY-10',1),
(1984,129,'MY-11',1),
(1985,129,'MY-14',1),
(1986,130,'THU',1),
(1987,130,'THD',1),
(1988,130,'MLU',1),
(1989,130,'MLD',1),
(1990,130,'MAU',1),
(1991,130,'MAD',1),
(1992,130,'FAA',1),
(1993,130,'MAA',1),
(1994,130,'AAU',1),
(1995,130,'AAD',1),
(1996,130,'FEA',1),
(1997,130,'MUA',1),
(1998,130,'NAU',1),
(1999,130,'NAD',1),
(2000,130,'KLH',1),
(2001,130,'HDH',1),
(2002,130,'HAU',1),
(2003,130,'HAD',1),
(2004,130,'FMU',1),
(2005,130,'ADD',1),
(2006,131,'GA',1),
(2007,131,'KY',1),
(2008,131,'KD',1),
(2009,131,'KL',1),
(2010,131,'MP',1),
(2011,131,'SG',1),
(2012,131,'SK',1),
(2013,131,'TB',1),
(2014,131,'CD',1),
(2015,132,'ATT',1),
(2016,132,'BAL',1),
(2017,132,'BGU',1),
(2018,132,'BKK',1),
(2019,132,'BRZ',1),
(2020,132,'BOR',1),
(2021,132,'DIN',1),
(2022,132,'FGU',1),
(2023,132,'FLO',1),
(2024,132,'GDJ',1),
(2025,132,'GZR',1),
(2026,132,'GRG',1),
(2027,132,'GXQ',1),
(2028,132,'HMR',1),
(2029,132,'IKL',1),
(2030,132,'ISL',1),
(2031,132,'KLK',1),
(2032,132,'KRK',1),
(2033,132,'LIJ',1),
(2034,132,'LUQ',1),
(2035,132,'MRS',1),
(2036,132,'MKL',1),
(2037,132,'MXL',1),
(2038,132,'MDN',1),
(2039,132,'MEL',1),
(2040,132,'MGR',1),
(2041,132,'MST',1),
(2042,132,'MQA',1),
(2043,132,'MSI',1),
(2044,132,'MTF',1),
(2045,132,'NAX',1),
(2046,132,'PAO',1),
(2047,132,'PEM',1),
(2048,132,'PIE',1),
(2049,132,'QOR',1),
(2050,132,'QRE',1),
(2051,132,'RAB',1),
(2052,132,'SAF',1),
(2053,132,'SGI',1),
(2054,132,'SLU',1),
(2055,132,'SPB',1),
(2056,132,'SGW',1),
(2057,132,'SVE',1),
(2058,132,'SIG',1),
(2059,132,'SLM',1),
(2060,132,'SWQ',1),
(2061,132,'TXB',1),
(2062,132,'TRX',1),
(2063,132,'VLT',1),
(2064,132,'XGJ',1),
(2065,132,'ZBR',1),
(2066,132,'ZBG',1),
(2067,132,'ZJT',1),
(2068,132,'ZRQ',1),
(2069,132,'FNT',1),
(2070,132,'GHJ',1),
(2071,132,'GHR',1),
(2072,132,'GHS',1),
(2073,132,'KRC',1),
(2074,132,'MUN',1),
(2075,132,'NAD',1),
(2076,132,'QAL',1),
(2077,132,'VIC',1),
(2078,132,'SLA',1),
(2079,132,'SNT',1),
(2080,132,'ZAG',1),
(2081,132,'XEW',1),
(2082,132,'ZEB',1),
(2083,133,'ALG',1),
(2084,133,'ALL',1),
(2085,133,'ALK',1),
(2086,133,'ARN',1),
(2087,133,'AUR',1),
(2088,133,'BKR',1),
(2089,133,'BKN',1),
(2090,133,'BKK',1),
(2091,133,'EBN',1),
(2092,133,'ENT',1),
(2093,133,'EKB',1),
(2094,133,'JBT',1),
(2095,133,'JLT',1),
(2096,133,'JEM',1),
(2097,133,'KIL',1),
(2098,133,'KWJ',1),
(2099,133,'LAE',1),
(2100,133,'LIB',1),
(2101,133,'LKP',1),
(2102,133,'MJR',1),
(2103,133,'MLP',1),
(2104,133,'MJT',1),
(2105,133,'MIL',1),
(2106,133,'NMK',1),
(2107,133,'NAM',1),
(2108,133,'RGL',1),
(2109,133,'RGK',1),
(2110,133,'TOK',1),
(2111,133,'UJA',1),
(2112,133,'UJL',1),
(2113,133,'UTK',1),
(2114,133,'WTH',1),
(2115,133,'WTJ',1),
(2116,135,'AD',1),
(2117,135,'AS',1),
(2118,135,'BR',1),
(2119,135,'DN',1),
(2120,135,'GO',1),
(2121,135,'GM',1),
(2122,135,'HC',1),
(2123,135,'HG',1),
(2124,135,'IN',1),
(2125,135,'TA',1),
(2126,135,'TZ',1),
(2127,135,'TR',1),
(2128,135,'NO',1),
(2129,136,'BR',1),
(2130,136,'CU',1),
(2131,136,'PU',1),
(2132,136,'QB',1),
(2133,136,'VP',1),
(2134,136,'AG',1),
(2135,136,'CC',1),
(2136,136,'RO',1),
(2137,136,'BL',1),
(2138,136,'FL',1),
(2139,136,'GP',1),
(2140,136,'MO',1),
(2141,136,'PA',1),
(2142,136,'PW',1),
(2143,136,'PL',1),
(2144,136,'RR',1),
(2145,136,'SA',1),
(2146,138,'BCN',1),
(2147,138,'BCS',1),
(2148,138,'CAM',1),
(2149,138,'CHP',1),
(2150,138,'CHH',1),
(2151,138,'COA',1),
(2152,138,'COL',1),
(2153,138,'CMX',1),
(2154,138,'DUR',1),
(2155,138,'GUA',1),
(2156,138,'GRO',1),
(2157,138,'HID',1),
(2158,138,'JAL',1),
(2159,138,'MEX',1),
(2160,138,'MIC',1),
(2161,138,'MOR',1),
(2162,138,'NAY',1),
(2163,138,'NLE',1),
(2164,138,'OAX',1),
(2165,138,'PUE',1),
(2166,138,'QUE',1),
(2167,138,'ROO',1),
(2168,138,'SLP',1),
(2169,138,'SIN',1),
(2170,138,'SON',1),
(2171,138,'TAB',1),
(2172,138,'TAM',1),
(2173,138,'TLA',1),
(2174,138,'VER',1),
(2175,138,'YUC',1),
(2176,138,'ZAC',1),
(2177,139,'C',1),
(2178,139,'K',1),
(2179,139,'P',1),
(2180,139,'Y',1),
(2181,140,'GA',1),
(2182,140,'CU',1),
(2183,140,'BA',1),
(2184,140,'CA',1),
(2185,140,'ED',1),
(2186,140,'LA',1),
(2187,140,'OR',1),
(2188,140,'SO',1),
(2189,140,'TI',1),
(2190,140,'UN',1),
(2191,140,'SN',1),
(2192,141,'FV',1),
(2193,141,'LC',1),
(2194,141,'MV',1),
(2195,141,'MC',1),
(2196,142,'1',1),
(2197,142,'035',1),
(2198,142,'037',1),
(2199,142,'039',1),
(2200,142,'041',1),
(2201,142,'043',1),
(2202,142,'046',1),
(2203,142,'047',1),
(2204,142,'049',1),
(2205,142,'051',1),
(2206,142,'053',1),
(2207,142,'055',1),
(2208,142,'057',1),
(2209,142,'059',1),
(2210,142,'061',1),
(2211,142,'063',1),
(2212,142,'064',1),
(2213,142,'065',1),
(2214,142,'067',1),
(2215,142,'069',1),
(2216,142,'071',1),
(2217,142,'073',1),
(2218,143,'A',1),
(2219,143,'G',1),
(2220,143,'P',1),
(2221,144,'AGD',1),
(2222,144,'HOC',1),
(2223,144,'AZI',1),
(2224,144,'BME',1),
(2225,144,'BSL',1),
(2226,144,'BLM',1),
(2227,144,'CBL',1),
(2228,144,'CHA',1),
(2229,144,'EJA',1),
(2230,144,'EKS',1),
(2231,144,'ERA',1),
(2232,144,'ESS',1),
(2233,144,'FES',1),
(2234,144,'FIG',1),
(2235,144,'GLM',1),
(2236,144,'IFR',1),
(2237,144,'KEN',1),
(2238,144,'KHM',1),
(2239,144,'KHN',1),
(2240,144,'KHO',1),
(2241,144,'LYN',1),
(2242,144,'LAR',1),
(2243,144,'MRK',1),
(2244,144,'MKN',1),
(2245,144,'NAD',1),
(2246,144,'ORZ',1),
(2247,144,'OUJ',1),
(2248,144,'RSA',1),
(2249,144,'SAF',1),
(2250,144,'SET',1),
(2251,144,'SKA',1),
(2252,144,'TGR',1),
(2253,144,'TAN',1),
(2254,144,'TAO',1),
(2255,144,'TRD',1),
(2256,144,'TAT',1),
(2257,144,'TAZ',1),
(2258,144,'TET',1),
(2259,144,'TIZ',1),
(2260,144,'ADK',1),
(2261,144,'BJD',1),
(2262,144,'ESM',1),
(2263,145,'CD',1),
(2264,145,'GZ',1),
(2265,145,'IN',1),
(2266,145,'MN',1),
(2267,145,'MC',1),
(2268,145,'MP',1),
(2269,145,'NA',1),
(2270,145,'NI',1),
(2271,145,'SO',1),
(2272,145,'TE',1),
(2273,145,'ZA',1),
(2274,146,'AY',1),
(2275,146,'BG',1),
(2276,146,'MG',1),
(2277,146,'MD',1),
(2278,146,'SG',1),
(2279,146,'TN',1),
(2280,146,'YG',1),
(2281,146,'CH',1),
(2282,146,'KC',1),
(2283,146,'KH',1),
(2284,146,'KN',1),
(2285,146,'MN',1),
(2286,146,'RK',1),
(2287,146,'SH',1),
(2288,147,'CA',1),
(2289,147,'ER',1),
(2290,147,'HA',1),
(2291,147,'KR',1),
(2292,147,'KV',1),
(2293,147,'KH',1),
(2294,147,'KU',1),
(2295,147,'OW',1),
(2296,147,'OK',1),
(2297,147,'OT',1),
(2298,147,'ON',1),
(2299,147,'OO',1),
(2300,147,'OJ',1),
(2301,148,'AO',1),
(2302,148,'AA',1),
(2303,148,'AT',1),
(2304,148,'AI',1),
(2305,148,'BA',1),
(2306,148,'BO',1),
(2307,148,'BU',1),
(2308,148,'DE',1),
(2309,148,'EW',1),
(2310,148,'IJ',1),
(2311,148,'ME',1),
(2312,148,'NI',1),
(2313,148,'UA',1),
(2314,148,'YA',1),
(2315,149,'BA',1),
(2316,149,'BH',1),
(2317,149,'DH',1),
(2318,149,'GA',1),
(2319,149,'JA',1),
(2320,149,'KA',1),
(2321,149,'KO',1),
(2322,149,'LU',1),
(2323,149,'MA',1),
(2324,149,'ME',1),
(2325,149,'NA',1),
(2326,149,'RA',1),
(2327,149,'SA',1),
(2328,149,'SE',1),
(2329,150,'DR',1),
(2330,150,'FL',1),
(2331,150,'FR',1),
(2332,150,'GE',1),
(2333,150,'GR',1),
(2334,150,'LI',1),
(2335,150,'NB',1),
(2336,150,'NH',1),
(2337,150,'OV',1),
(2338,150,'UT',1),
(2339,150,'ZE',1),
(2340,150,'ZH',1),
(2341,152,'L',1),
(2342,152,'N',1),
(2343,152,'S',1),
(2344,153,'AUK',1),
(2345,153,'BOP',1),
(2346,153,'CAN',1),
(2347,153,'COR',1),
(2348,153,'GIS',1),
(2349,153,'FIO',1),
(2350,153,'HKB',1),
(2351,153,'MBH',1),
(2352,153,'MWT',1),
(2353,153,'MCM',1),
(2354,153,'NSN',1),
(2355,153,'NTL',1),
(2356,153,'OTA',1),
(2357,153,'STL',1),
(2358,153,'TKI',1),
(2359,153,'WGN',1),
(2360,153,'WKO',1),
(2361,153,'WAI',1),
(2362,153,'WTC',1),
(2363,154,'AN',1),
(2364,154,'AS',1),
(2365,154,'BO',1),
(2366,154,'CA',1),
(2367,154,'CI',1),
(2368,154,'CO',1),
(2369,154,'ES',1),
(2370,154,'GR',1),
(2371,154,'JI',1),
(2372,154,'LE',1),
(2373,154,'MD',1),
(2374,154,'MN',1),
(2375,154,'MS',1),
(2376,154,'MT',1),
(2377,154,'NS',1),
(2378,154,'RS',1),
(2379,154,'RI',1),
(2380,155,'AG',1),
(2381,155,'DF',1),
(2382,155,'DS',1),
(2383,155,'MA',1),
(2384,155,'NM',1),
(2385,155,'TH',1),
(2386,155,'TL',1),
(2387,155,'ZD',1),
(2388,156,'AB',1),
(2389,156,'CT',1),
(2390,156,'AD',1),
(2391,156,'AK',1),
(2392,156,'AN',1),
(2393,156,'BC',1),
(2394,156,'BY',1),
(2395,156,'BN',1),
(2396,156,'BO',1),
(2397,156,'CR',1),
(2398,156,'DE',1),
(2399,156,'EB',1),
(2400,156,'ED',1),
(2401,156,'EK',1),
(2402,156,'EN',1),
(2403,156,'GO',1),
(2404,156,'IM',1),
(2405,156,'JI',1),
(2406,156,'KD',1),
(2407,156,'KN',1),
(2408,156,'KT',1),
(2409,156,'KE',1),
(2410,156,'KO',1),
(2411,156,'KW',1),
(2412,156,'LA',1),
(2413,156,'NA',1),
(2414,156,'NI',1),
(2415,156,'OG',1),
(2416,156,'ONG',1),
(2417,156,'OS',1),
(2418,156,'OY',1),
(2419,156,'PL',1),
(2420,156,'RI',1),
(2421,156,'SO',1),
(2422,156,'TA',1),
(2423,156,'YO',1),
(2424,156,'ZA',1),
(2425,159,'N',1),
(2426,159,'R',1),
(2427,159,'S',1),
(2428,159,'T',1),
(2429,160,'AK',1),
(2430,160,'AA',1),
(2431,160,'BU',1),
(2432,160,'FM',1),
(2433,160,'HM',1),
(2434,160,'HL',1),
(2435,160,'MR',1),
(2436,160,'NT',1),
(2437,160,'NL',1),
(2438,160,'OF',1),
(2439,160,'OP',1),
(2440,160,'OL',1),
(2441,160,'RL',1),
(2442,160,'ST',1),
(2443,160,'SJ',1),
(2444,160,'SV',1),
(2445,160,'TM',1),
(2446,160,'TR',1),
(2447,160,'VA',1),
(2448,160,'VF',1),
(2449,161,'DA',1),
(2450,161,'BA',1),
(2451,161,'WU',1),
(2452,161,'SH',1),
(2453,161,'ZA',1),
(2454,161,'MA',1),
(2455,161,'MU',1),
(2456,161,'ZU',1),
(2457,162,'B',1),
(2458,162,'T',1),
(2459,162,'I',1),
(2460,162,'N',1),
(2461,162,'P',1),
(2462,162,'S',1),
(2463,163,'AM',1),
(2464,163,'AR',1),
(2465,163,'AN',1),
(2466,163,'HA',1),
(2467,163,'KA',1),
(2468,163,'KO',1),
(2469,163,'ME',1),
(2470,163,'NA',1),
(2471,163,'NG',1),
(2472,163,'ND',1),
(2473,163,'NT',1),
(2474,163,'NC',1),
(2475,163,'NR',1),
(2476,163,'NW',1),
(2477,163,'PE',1),
(2478,163,'SO',1),
(2479,164,'BT',1),
(2480,164,'CH',1),
(2481,164,'CC',1),
(2482,164,'CL',1),
(2483,164,'DA',1),
(2484,164,'HE',1),
(2485,164,'LS',1),
(2486,164,'PA',1),
(2487,164,'SB',1),
(2488,164,'VG',1),
(2489,165,'BV',1),
(2490,165,'CE',1),
(2491,165,'CH',1),
(2492,165,'EH',1),
(2493,165,'EB',1),
(2494,165,'ES',1),
(2495,165,'EN',1),
(2496,165,'GU',1),
(2497,165,'MD',1),
(2498,165,'MN',1),
(2499,165,'MB',1),
(2500,165,'MR',1),
(2501,165,'NC',1),
(2502,165,'NI',1),
(2503,165,'NO',1),
(2504,165,'SA',1),
(2505,165,'SH',1),
(2506,165,'WE',1),
(2507,165,'WH',1),
(2508,165,'WB',1),
(2509,166,'AG',1),
(2510,166,'AN',1),
(2511,166,'AM',1),
(2512,166,'AS',1),
(2513,166,'BO',1),
(2514,166,'CG',1),
(2515,166,'CZ',1),
(2516,166,'CN',1),
(2517,166,'CE',1),
(2518,166,'CC',1),
(2519,166,'CD',1),
(2520,166,'GU',1),
(2521,166,'IT',1),
(2522,166,'MI',1),
(2523,166,'NE',1),
(2524,166,'PA',1),
(2525,166,'PH',1),
(2526,166,'SP',1),
(2527,167,'AM',1),
(2528,167,'AN',1),
(2529,167,'AP',1),
(2530,167,'AR',1),
(2531,167,'AY',1),
(2532,167,'CJ',1),
(2533,167,'CL',1),
(2534,167,'CU',1),
(2535,167,'HV',1),
(2536,167,'HO',1),
(2537,167,'IC',1),
(2538,167,'JU',1),
(2539,167,'LD',1),
(2540,167,'LY',1),
(2541,167,'LI',1),
(2542,167,'LO',1),
(2543,167,'MD',1),
(2544,167,'MO',1),
(2545,167,'PA',1),
(2546,167,'PI',1),
(2547,167,'PU',1),
(2548,167,'SM',1),
(2549,167,'TA',1),
(2550,167,'TU',1),
(2551,167,'UC',1),
(2552,168,'ABR',1),
(2553,168,'ANO',1),
(2554,168,'ASU',1),
(2555,168,'AKL',1),
(2556,168,'ALB',1),
(2557,168,'ANT',1),
(2558,168,'APY',1),
(2559,168,'AUR',1),
(2560,168,'BAS',1),
(2561,168,'BTA',1),
(2562,168,'BTE',1),
(2563,168,'BTG',1),
(2564,168,'BLR',1),
(2565,168,'BEN',1),
(2566,168,'BOL',1),
(2567,168,'BUK',1),
(2568,168,'BUL',1),
(2569,168,'CAG',1),
(2570,168,'CNO',1),
(2571,168,'CSU',1),
(2572,168,'CAM',1),
(2573,168,'CAP',1),
(2574,168,'CAT',1),
(2575,168,'CAV',1),
(2576,168,'CEB',1),
(2577,168,'CMP',1),
(2578,168,'DNO',1),
(2579,168,'DSU',1),
(2580,168,'DOR',1),
(2581,168,'ESA',1),
(2582,168,'GUI',1),
(2583,168,'IFU',1),
(2584,168,'INO',1),
(2585,168,'ISU',1),
(2586,168,'ILO',1),
(2587,168,'ISA',1),
(2588,168,'KAL',1),
(2589,168,'LAG',1),
(2590,168,'LNO',1),
(2591,168,'LSU',1),
(2592,168,'UNI',1),
(2593,168,'LEY',1),
(2594,168,'MAG',1),
(2595,168,'MRN',1),
(2596,168,'MSB',1),
(2597,168,'MIC',1),
(2598,168,'MIR',1),
(2599,168,'MSC',1),
(2600,168,'MOR',1),
(2601,168,'MOP',1),
(2602,168,'NOC',1),
(2603,168,'NOR',1),
(2604,168,'NCT',1),
(2605,168,'NSM',1),
(2606,168,'NEC',1),
(2607,168,'NVZ',1),
(2608,168,'PLW',1),
(2609,168,'PMP',1),
(2610,168,'PNG',1),
(2611,168,'QZN',1),
(2612,168,'QRN',1),
(2613,168,'RIZ',1),
(2614,168,'ROM',1),
(2615,168,'SMR',1),
(2616,168,'SRG',1),
(2617,168,'SQJ',1),
(2618,168,'SRS',1),
(2619,168,'SCO',1),
(2620,168,'SLE',1),
(2621,168,'SKU',1),
(2622,168,'SLU',1),
(2623,168,'SNO',1),
(2624,168,'SSU',1),
(2625,168,'TAR',1),
(2626,168,'TAW',1),
(2627,168,'ZBL',1),
(2628,168,'ZNO',1),
(2629,168,'ZSU',1),
(2630,168,'ZSI',1),
(2631,170,'DO',1),
(2632,170,'KP',1),
(2633,170,'LO',1),
(2634,170,'LL',1),
(2635,170,'LU',1),
(2636,170,'ML',1),
(2637,170,'MZ',1),
(2638,170,'OP',1),
(2639,170,'PP',1),
(2640,170,'PL',1),
(2641,170,'PM',1),
(2642,170,'SL',1),
(2643,170,'SW',1),
(2644,170,'WM',1),
(2645,170,'WP',1),
(2646,170,'ZA',1),
(2647,198,'P',1),
(2648,198,'M',1),
(2649,171,'20',1),
(2650,171,'01',1),
(2651,171,'02',1),
(2652,171,'03',1),
(2653,171,'04',1),
(2654,171,'05',1),
(2655,171,'06',1),
(2656,171,'07',1),
(2657,171,'08',1),
(2658,171,'09',1),
(2659,171,'10',1),
(2660,171,'11',1),
(2661,171,'30',1),
(2662,171,'12',1),
(2663,171,'13',1),
(2664,171,'14',1),
(2665,171,'15',1),
(2666,171,'16',1),
(2667,171,'17',1),
(2668,171,'VI',1),
(2669,173,'DW',1),
(2670,173,'GW',1),
(2671,173,'JM',1),
(2672,173,'KR',1),
(2673,173,'WK',1),
(2674,173,'RN',1),
(2675,173,'JB',1),
(2676,173,'MS',1),
(2677,173,'UD',1),
(2678,173,'UL',1),
(2679,175,'AB',1),
(2680,175,'AR',1),
(2681,175,'AG',1),
(2682,175,'BC',1),
(2683,175,'BH',1),
(2684,175,'BN',1),
(2685,175,'BT',1),
(2686,175,'BV',1),
(2687,175,'BR',1),
(2688,175,'B',1),
(2689,175,'BZ',1),
(2690,175,'CS',1),
(2691,175,'CL',1),
(2692,175,'CJ',1),
(2693,175,'CT',1),
(2694,175,'CV',1),
(2695,175,'DB',1),
(2696,175,'DJ',1),
(2697,175,'GL',1),
(2698,175,'GR',1),
(2699,175,'GJ',1),
(2700,175,'HR',1),
(2701,175,'HD',1),
(2702,175,'IL',1),
(2703,175,'IS',1),
(2704,175,'IF',1),
(2705,175,'MM',1),
(2706,175,'MH',1),
(2707,175,'MS',1),
(2708,175,'NT',1),
(2709,175,'OT',1),
(2710,175,'PH',1),
(2711,175,'SM',1),
(2712,175,'SJ',1),
(2713,175,'SB',1),
(2714,175,'SV',1),
(2715,175,'TR',1),
(2716,175,'TM',1),
(2717,175,'TL',1),
(2718,175,'VS',1),
(2719,175,'VL',1),
(2720,175,'VN',1),
(2809,177,'BU',1),
(2810,177,'BY',1),
(2811,177,'CY',1),
(2812,177,'GK',1),
(2813,177,'GS',1),
(2814,177,'GT',1),
(2815,177,'KG',1),
(2816,177,'KY',1),
(2817,177,'KR',1),
(2818,177,'KV',1),
(2819,177,'RU',1),
(2820,177,'UM',1),
(2821,178,'CCN',1),
(2822,178,'SAS',1),
(2823,178,'SGB',1),
(2824,178,'SGG',1),
(2825,178,'SJW',1),
(2826,178,'SJC',1),
(2827,178,'SJF',1),
(2828,178,'SMC',1),
(2829,178,'CAP',1),
(2830,178,'CHA',1),
(2831,178,'SPB',1),
(2832,178,'STL',1),
(2833,178,'STM',1),
(2834,178,'TPP',1),
(2835,179,'AR',1),
(2836,179,'CA',1),
(2837,179,'CH',1),
(2838,179,'DA',1),
(2839,179,'DE',1),
(2840,179,'GI',1),
(2841,179,'LA',1),
(2842,179,'MI',1),
(2843,179,'PR',1),
(2844,179,'SO',1),
(2845,179,'VF',1),
(2846,180,'C',1),
(2847,180,'R',1),
(2848,180,'A',1),
(2849,180,'D',1),
(2850,180,'G',1),
(2851,180,'P',1),
(2852,181,'AN',1),
(2853,181,'AI',1),
(2854,181,'AT',1),
(2855,181,'FA',1),
(2856,181,'GE',1),
(2857,181,'GF',1),
(2858,181,'PA',1),
(2859,181,'SA',1),
(2860,181,'TU',1),
(2861,181,'VF',1),
(2862,181,'VS',1),
(2863,182,'AC',1),
(2864,182,'BM',1),
(2865,182,'CH',1),
(2866,182,'DO',1),
(2867,182,'FA',1),
(2868,182,'FI',1),
(2869,182,'MO',1),
(2870,182,'SM',1),
(2871,182,'SE',1),
(2872,183,'S',1),
(2873,183,'P',1),
(2874,184,'BH',1),
(2875,184,'HS',1),
(2876,184,'JF',1),
(2877,184,'MD',1),
(2878,184,'QS',1),
(2879,184,'RD',1),
(2880,184,'AQ',1),
(2881,184,'AS',1),
(2882,184,'HL',1),
(2883,184,'JZ',1),
(2884,184,'ML',1),
(2885,184,'NR',1),
(2886,184,'TB',1),
(2887,185,'DA',1),
(2888,185,'DI',1),
(2889,185,'FA',1),
(2890,185,'KA',1),
(2891,185,'KO',1),
(2892,185,'LO',1),
(2893,185,'MA',1),
(2894,185,'SL',1),
(2895,185,'TA',1),
(2896,185,'TH',1),
(2897,185,'ZI',1),
(2898,186,'AP',1),
(2899,186,'AB',1),
(2900,186,'AE',1),
(2901,186,'AL',1),
(2902,186,'AR',1),
(2903,186,'BL',1),
(2904,186,'BS',1),
(2905,186,'BV',1),
(2906,186,'BA',1),
(2907,186,'BO',1),
(2908,186,'CA',1),
(2909,186,'GL',1),
(2910,186,'GM',1),
(2911,186,'GP',1),
(2912,186,'DG',1),
(2913,186,'RA',1),
(2914,186,'MB',1),
(2915,186,'MF',1),
(2916,186,'PL',1),
(2917,186,'PR',1),
(2918,186,'PG',1),
(2919,186,'SL',1),
(2920,186,'TA',1),
(2921,187,'E',1),
(2922,187,'N',1),
(2923,187,'S',1),
(2924,187,'W',1),
(2925,189,'BC',1),
(2926,189,'BL',1),
(2927,189,'KI',1),
(2928,189,'NI',1),
(2929,189,'PV',1),
(2930,189,'TC',1),
(2931,189,'TA',1),
(2932,189,'ZI',1),
(2933,191,'CE',1),
(2934,191,'CH',1),
(2935,191,'GC',1),
(2936,191,'HO',1),
(2937,191,'IS',1),
(2938,191,'MK',1),
(2939,191,'ML',1),
(2940,191,'RB',1),
(2941,191,'TM',1),
(2942,191,'WE',1),
(2943,192,'AW',1),
(2944,192,'BK',1),
(2945,192,'BN',1),
(2946,192,'BR',1),
(2947,192,'BY',1),
(2948,192,'GA',1),
(2949,192,'GE',1),
(2950,192,'HI',1),
(2951,192,'JD',1),
(2952,192,'JH',1),
(2953,192,'MU',1),
(2954,192,'NU',1),
(2955,192,'SA',1),
(2956,192,'SD',1),
(2957,192,'SH',1),
(2958,192,'SL',1),
(2959,192,'TO',1),
(2960,192,'WG',1),
(2961,193,'EC',1),
(2962,193,'FS',1),
(2963,193,'GP',1),
(2964,193,'KZN',1),
(2965,193,'LP',1),
(2966,193,'MP',1),
(2967,193,'NW',1),
(2968,193,'NC',1),
(2969,193,'WC',1),
(2970,195,'C',1),
(2971,195,'VI',1),
(2972,195,'AB',1),
(2973,195,'A',1),
(2974,195,'AL',1),
(2975,195,'O',1),
(2976,195,'AV',1),
(2977,195,'BA',1),
(2978,195,'IB',1),
(2979,195,'B',1),
(2980,195,'BU',1),
(2981,195,'CC',1),
(2982,195,'CA',1),
(2983,195,'S',1),
(2984,195,'CS',1),
(2985,195,'CE',1),
(2986,195,'CR',1),
(2987,195,'CO',1),
(2988,195,'CU',1),
(2989,195,'GI',1),
(2990,195,'GR',1),
(2991,195,'GU',1),
(2992,195,'SS',1),
(2993,195,'H',1),
(2994,195,'HU',1),
(2995,195,'J',1),
(2996,195,'LO',1),
(2997,195,'GC',1),
(2998,195,'CL',1),
(2999,195,'L',1),
(3000,195,'LU',1),
(3001,195,'M',1),
(3002,195,'MA',1),
(3003,195,'ML',1),
(3004,195,'MU',1),
(3005,195,'NA',1),
(3006,195,'OR',1),
(3007,195,'P',1),
(3008,195,'PO',1),
(3009,195,'SA',1),
(3010,195,'TF',1),
(3011,195,'SG',1),
(3012,195,'SE',1),
(3013,195,'SO',1),
(3014,195,'T',1),
(3015,195,'TE',1),
(3016,195,'TO',1),
(3017,195,'V',1),
(3018,195,'VA',1),
(3019,195,'BI',1),
(3020,195,'ZA',1),
(3021,195,'Z',1),
(3022,196,'CE',1),
(3023,196,'EA',1),
(3024,196,'NC',1),
(3025,196,'NO',1),
(3026,196,'NW',1),
(3027,196,'SA',1),
(3028,196,'SO',1),
(3029,196,'UV',1),
(3030,196,'WE',1),
(3032,197,'S',1),
(3034,199,'ANL',1),
(3035,199,'BAM',1),
(3036,199,'BRT',1),
(3037,199,'JZR',1),
(3038,199,'KRT',1),
(3039,199,'QDR',1),
(3040,199,'WDH',1),
(3041,199,'ANB',1),
(3042,199,'ANZ',1),
(3043,199,'ASH',1),
(3044,199,'BJA',1),
(3045,199,'GIS',1),
(3046,199,'GBG',1),
(3047,199,'GDA',1),
(3048,199,'GKU',1),
(3049,199,'JDA',1),
(3050,199,'JKU',1),
(3051,199,'JQL',1),
(3052,199,'KSL',1),
(3053,199,'NNL',1),
(3054,199,'SBG',1),
(3055,199,'SDA',1),
(3056,199,'SKU',1),
(3057,199,'SIS',1),
(3058,199,'SNR',1),
(3059,199,'WRB',1),
(3060,200,'BR',1),
(3061,200,'CM',1),
(3062,200,'CR',1),
(3063,200,'MA',1),
(3064,200,'NI',1),
(3065,200,'PA',1),
(3066,200,'PM',1),
(3067,200,'SA',1),
(3068,200,'SI',1),
(3069,200,'WA',1),
(3070,202,'H',1),
(3071,202,'L',1),
(3072,202,'M',1),
(3073,202,'S',1),
(3074,203,'K',1),
(3075,203,'W',1),
(3076,203,'X',1),
(3077,203,'I',1),
(3078,203,'N',1),
(3079,203,'Z',1),
(3080,203,'F',1),
(3081,203,'H',1),
(3082,203,'G',1),
(3083,203,'BD',1),
(3084,203,'T',1),
(3085,203,'E',1),
(3086,203,'M',1),
(3087,203,'D',1),
(3088,203,'AB',1),
(3089,203,'C',1),
(3090,203,'S',1),
(3091,203,'AC',1),
(3092,203,'Y',1),
(3093,203,'U',1),
(3094,203,'O',1),
(3095,204,'AG',1),
(3096,204,'AR',1),
(3097,204,'AI',1),
(3098,204,'BS',1),
(3099,204,'BL',1),
(3100,204,'BE',1),
(3101,204,'FR',1),
(3102,204,'GE',1),
(3103,204,'GL',1),
(3104,204,'GR',1),
(3105,204,'JU',1),
(3106,204,'LU',1),
(3107,204,'NE',1),
(3108,204,'NW',1),
(3109,204,'OW',1),
(3110,204,'SG',1),
(3111,204,'SH',1),
(3112,204,'SZ',1),
(3113,204,'SO',1),
(3114,204,'TG',1),
(3115,204,'TI',1),
(3116,204,'UR',1),
(3117,204,'VS',1),
(3118,204,'VD',1),
(3119,204,'ZG',1),
(3120,204,'ZH',1),
(3121,205,'HA',1),
(3122,205,'LA',1),
(3123,205,'QU',1),
(3124,205,'RQ',1),
(3125,205,'SU',1),
(3126,205,'DA',1),
(3127,205,'DZ',1),
(3128,205,'DI',1),
(3129,205,'HL',1),
(3130,205,'HM',1),
(3131,205,'HI',1),
(3132,205,'ID',1),
(3133,205,'RD',1),
(3134,205,'TA',1),
(3135,206,'CH',1),
(3136,206,'CI',1),
(3137,206,'HS',1),
(3138,206,'HL',1),
(3139,206,'IL',1),
(3140,206,'KH',1),
(3141,206,'KM',1),
(3142,206,'LC',1),
(3143,206,'ML',1),
(3144,206,'NT',1),
(3145,206,'PH',1),
(3146,206,'PT',1),
(3147,206,'TG',1),
(3148,206,'TA',1),
(3149,206,'TP',1),
(3150,206,'TT',1),
(3151,206,'TY',1),
(3152,206,'YL',1),
(3153,206,'CC',1),
(3154,206,'CL',1),
(3155,206,'HC',1),
(3156,206,'TH',1),
(3157,206,'TN',1),
(3158,206,'KC',1),
(3159,206,'TC',1),
(3160,207,'GB',1),
(3161,207,'KT',1),
(3162,207,'SU',1),
(3163,208,'AR',1),
(3164,208,'DS',1),
(3165,208,'DO',1),
(3166,208,'IR',1),
(3167,208,'KA',1),
(3168,208,'KI',1),
(3169,208,'KJ',1),
(3170,208,'LN',1),
(3171,208,'MY',1),
(3172,208,'MR',1),
(3173,208,'MB',1),
(3174,208,'MO',1),
(3175,208,'MT',1),
(3176,208,'MW',1),
(3177,208,'PN',1),
(3178,208,'PS',1),
(3179,208,'PW',1),
(3180,208,'RK',1),
(3181,208,'RV',1),
(3182,208,'SH',1),
(3183,208,'SI',1),
(3184,208,'TB',1),
(3185,208,'TN',1),
(3186,208,'ZC',1),
(3187,208,'ZN',1),
(3188,208,'ZU',1),
(3189,209,'37',1),
(3190,209,'15',1),
(3192,209,'10',1),
(3193,209,'31',1),
(3194,209,'24',1),
(3195,209,'18',1),
(3196,209,'36',1),
(3197,209,'22',1),
(3198,209,'50',1),
(3199,209,'57',1),
(3200,209,'20',1),
(3201,209,'86',1),
(3202,209,'46',1),
(3203,209,'62',1),
(3204,209,'71',1),
(3205,209,'40',1),
(3206,209,'81',1),
(3207,209,'52',1),
(3208,209,'51',1),
(3209,209,'42',1),
(3210,209,'1',1),
(3211,209,'55',1),
(3212,209,'44',1),
(3213,209,'49',1),
(3214,209,'26',1),
(3215,209,'73',1),
(3216,209,'48',1),
(3217,209,'30',1),
(3218,209,'60',1),
(3219,209,'80',1),
(3220,209,'55',1),
(3221,209,'96',1),
(3222,209,'39',1),
(3223,209,'43',1),
(3224,209,'12',1),
(3225,209,'13',1),
(3226,209,'94',1),
(3227,209,'82',1),
(3228,209,'93',1),
(3229,209,'Phayao',1),
(3230,209,'67',1),
(3231,209,'76',1),
(3232,209,'66',1),
(3233,209,'65',1),
(3234,209,'54',1),
(3235,209,'83',1),
(3236,209,'25',1),
(3237,209,'77',1),
(3238,209,'21',1),
(3239,209,'70',1),
(3240,209,'21',1),
(3241,209,'45',1),
(3242,209,'27',1),
(3243,209,'47',1),
(3244,209,'11',1),
(3245,209,'74',1),
(3246,209,'75',1),
(3247,209,'19',1),
(3248,209,'91',1),
(3249,209,'17',1),
(3250,209,'33',1),
(3251,209,'90',1),
(3252,209,'64',1),
(3253,209,'72',1),
(3254,209,'84',1),
(3255,209,'32',1),
(3256,209,'63',1),
(3257,209,'92',1),
(3258,209,'23',1),
(3259,209,'34',1),
(3260,209,'41',1),
(3261,209,'61',1),
(3262,209,'53',1),
(3263,209,'95',1),
(3264,209,'35',1),
(3265,210,'K',1),
(3266,210,'P',1),
(3267,210,'S',1),
(3268,210,'C',1),
(3269,210,'M',1),
(3270,211,'A',1),
(3271,211,'F',1),
(3272,211,'N',1),
(3273,212,'H',1),
(3274,212,'T',1),
(3275,212,'V',1),
(3276,213,'CT',1),
(3277,213,'DM',1),
(3278,213,'MR',1),
(3279,213,'PD',1),
(3280,213,'PT',1),
(3281,213,'SG',1),
(3282,213,'SL',1),
(3283,213,'SI',1),
(3284,213,'TP',1),
(3285,213,'PS',1),
(3286,213,'SF',1),
(3287,213,'AR',1),
(3288,213,'PF',1),
(3289,213,'CH',1),
(3290,213,'TO',1),
(3291,214,'AR',1),
(3292,214,'BJ',1),
(3293,214,'BA',1),
(3294,214,'BI',1),
(3295,214,'GB',1),
(3296,214,'GF',1),
(3297,214,'JE',1),
(3298,214,'KR',1),
(3299,214,'KS',1),
(3300,214,'KB',1),
(3301,214,'KF',1),
(3302,214,'MH',1),
(3303,214,'MN',1),
(3304,214,'ME',1),
(3305,214,'MO',1),
(3306,214,'NA',1),
(3307,214,'SF',1),
(3308,214,'SD',1),
(3309,214,'SL',1),
(3310,214,'SO',1),
(3311,214,'TA',1),
(3312,214,'TO',1),
(3313,214,'TU',1),
(3314,214,'ZA',1),
(3315,215,'TR-01',1),
(3316,215,'TR-02',1),
(3317,215,'TR-03',1),
(3318,215,'TR-04',1),
(3319,215,'TR-68',1),
(3320,215,'TR-05',1),
(3321,215,'TR-06',1),
(3322,215,'TR-07',1),
(3323,215,'TR-75',1),
(3324,215,'TR-08',1),
(3325,215,'TR-09',1),
(3326,215,'TR-10',1),
(3327,215,'TR-74',1),
(3328,215,'TR-72',1),
(3329,215,'TR-69',1),
(3330,215,'TR-11',1),
(3331,215,'TR-12',1),
(3332,215,'TR-13',1),
(3333,215,'TR-14',1),
(3334,215,'TR-15',1),
(3335,215,'TR-16',1),
(3336,215,'TR-17',1),
(3337,215,'TR-18',1),
(3338,215,'TR-19',1),
(3339,215,'TR-20',1),
(3340,215,'TR-21',1),
(3341,215,'TR-81',1),
(3342,215,'TR-22',1),
(3343,215,'TR-23',1),
(3344,215,'TR-24',1),
(3345,215,'TR-25',1),
(3346,215,'TR-26',1),
(3347,215,'TR-27',1),
(3348,215,'TR-28',1),
(3349,215,'TR-29',1),
(3350,215,'TR-30',1),
(3351,215,'TR-31',1),
(3352,215,'TR-76',1),
(3353,215,'TR-32',1),
(3354,215,'TR-34',1),
(3355,215,'TR-35',1),
(3356,215,'TR-46',1),
(3357,215,'TR-78',1),
(3358,215,'TR-70',1),
(3359,215,'TR-36',1),
(3360,215,'TR-37',1),
(3361,215,'TR-38',1),
(3362,215,'TR-79',1),
(3363,215,'TR-71',1),
(3364,215,'TR-39',1),
(3365,215,'TR-40',1),
(3366,215,'TR-41',1),
(3367,215,'TR-42',1),
(3368,215,'TR-43',1),
(3369,215,'TR-44',1),
(3370,215,'TR-45',1),
(3371,215,'TR-47',1),
(3372,215,'TR-33',1),
(3373,215,'TR-48',1),
(3374,215,'TR-49',1),
(3375,215,'TR-50',1),
(3376,215,'TR-51',1),
(3377,215,'TR-52',1),
(3378,215,'TR-80',1),
(3379,215,'TR-53',1),
(3380,215,'TR-54',1),
(3381,215,'TR-55',1),
(3382,215,'TR-63',1),
(3383,215,'TR-56',1),
(3384,215,'TR-57',1),
(3385,215,'TR-73',1),
(3386,215,'TR-58',1),
(3387,215,'TR-59',1),
(3388,215,'TR-60',1),
(3389,215,'TR-61',1),
(3390,215,'TR-62',1),
(3391,215,'TR-64',1),
(3392,215,'TR-65',1),
(3393,215,'TR-77',1),
(3394,215,'TR-66',1),
(3395,215,'TR-67',1),
(3396,216,'A',1),
(3397,216,'B',1),
(3398,216,'D',1),
(3399,216,'L',1),
(3400,216,'M',1),
(3401,217,'AC',1),
(3402,217,'DC',1),
(3403,217,'FC',1),
(3404,217,'LW',1),
(3405,217,'RC',1),
(3406,217,'PN',1),
(3407,217,'SL',1),
(3408,217,'GT',1),
(3409,217,'SC',1),
(3410,217,'EC',1),
(3411,217,'MC',1),
(3412,217,'NC',1),
(3413,217,'PR',1),
(3414,217,'WC',1),
(3415,218,'NMG',1),
(3416,218,'NLK',1),
(3417,218,'NTO',1),
(3418,218,'FUN',1),
(3419,218,'NME',1),
(3420,218,'NUI',1),
(3421,218,'NFT',1),
(3422,218,'NLL',1),
(3423,218,'VAI',1),
(3424,219,'KAL',1),
(3425,219,'KMP',1),
(3426,219,'KAY',1),
(3427,219,'KIB',1),
(3428,219,'LUW',1),
(3429,219,'MAS',1),
(3430,219,'MPI',1),
(3431,219,'MUB',1),
(3432,219,'MUK',1),
(3433,219,'NKS',1),
(3434,219,'RAK',1),
(3435,219,'SEM',1),
(3436,219,'WAK',1),
(3437,219,'BUG',1),
(3438,219,'BUS',1),
(3439,219,'IGA',1),
(3440,219,'JIN',1),
(3441,219,'KAB',1),
(3442,219,'KML',1),
(3443,219,'KPC',1),
(3444,219,'KTK',1),
(3445,219,'KUM',1),
(3446,219,'MAY',1),
(3447,219,'MBA',1),
(3448,219,'PAL',1),
(3449,219,'SIR',1),
(3450,219,'SOR',1),
(3451,219,'TOR',1),
(3452,219,'ADJ',1),
(3453,219,'APC',1),
(3454,219,'ARU',1),
(3455,219,'GUL',1),
(3456,219,'KIT',1),
(3457,219,'KOT',1),
(3458,219,'LIR',1),
(3459,219,'MRT',1),
(3460,219,'MOY',1),
(3461,219,'NAK',1),
(3462,219,'NEB',1),
(3463,219,'PAD',1),
(3464,219,'YUM',1),
(3465,219,'BUN',1),
(3466,219,'BSH',1),
(3467,219,'HOI',1),
(3468,219,'KBL',1),
(3469,219,'KAR',1),
(3470,219,'KAM',1),
(3471,219,'KAN',1),
(3472,219,'KAS',1),
(3473,219,'KBA',1),
(3474,219,'KIS',1),
(3475,219,'KYE',1),
(3476,219,'MSN',1),
(3477,219,'MBR',1),
(3478,219,'NTU',1),
(3479,219,'RUK',1),
(3480,220,'23',1),
(3481,220,'25',1),
(3482,220,'24',1),
(3483,220,'27',1),
(3484,220,'04',1),
(3485,220,'05',1),
(3486,220,'09',1),
(3487,220,'21',1),
(3488,220,'22',1),
(3489,220,'35',1),
(3490,220,'26',1),
(3491,220,'10',1),
(3492,220,'12',1),
(3493,220,'13',1),
(3494,220,'14',1),
(3495,220,'15',1),
(3496,220,'16',1),
(3497,220,'17',1),
(3498,220,'28',1),
(3499,220,'18',1),
(3500,220,'19',1),
(3501,220,'02',1),
(3502,220,'03',1),
(3503,220,'07',1),
(3504,220,'08',1),
(3505,220,'06',1),
(3506,221,'ADH',1),
(3507,221,'AJ',1),
(3508,221,'FU',1),
(3509,221,'SH',1),
(3510,221,'DU',1),
(3511,221,'RK',1),
(3512,221,'UQ',1),
(3513,222,'ABN',1),
(3514,222,'ABNS',1),
(3515,222,'ANG',1),
(3516,222,'AGS',1),
(3517,222,'ARY',1),
(3518,222,'BEDS',1),
(3519,222,'BERKS',1),
(3520,222,'BLA',1),
(3521,222,'BRI',1),
(3522,222,'BSTL',1),
(3523,222,'BUCKS',1),
(3524,222,'CAE',1),
(3525,222,'CAMBS',1),
(3526,222,'CDF',1),
(3527,222,'CARM',1),
(3528,222,'CDGN',1),
(3529,222,'CHES',1),
(3530,222,'CLACK',1),
(3531,222,'CON',1),
(3532,222,'CORN',1),
(3533,222,'DNBG',1),
(3534,222,'DERBY',1),
(3535,222,'DVN',1),
(3536,222,'DOR',1),
(3537,222,'DGL',1),
(3538,222,'DUND',1),
(3539,222,'DHM',1),
(3540,222,'ARYE',1),
(3541,222,'DUNBE',1),
(3542,222,'LOTE',1),
(3543,222,'RENE',1),
(3544,222,'ERYS',1),
(3545,222,'SXE',1),
(3546,222,'EDIN',1),
(3547,222,'ESX',1),
(3548,222,'FALK',1),
(3549,222,'FFE',1),
(3550,222,'FLINT',1),
(3551,222,'GLAS',1),
(3552,222,'GLOS',1),
(3553,222,'LDN',1),
(3554,222,'MCH',1),
(3555,222,'GDD',1),
(3556,222,'HANTS',1),
(3557,222,'HWR',1),
(3558,222,'HERTS',1),
(3559,222,'HLD',1),
(3560,222,'IVER',1),
(3561,222,'IOW',1),
(3562,222,'KNT',1),
(3563,222,'LANCS',1),
(3564,222,'LEICS',1),
(3565,222,'LINCS',1),
(3566,222,'MSY',1),
(3567,222,'MERT',1),
(3568,222,'MLOT',1),
(3569,222,'MMOUTH',1),
(3570,222,'MORAY',1),
(3571,222,'NPRTAL',1),
(3572,222,'NEWPT',1),
(3573,222,'NOR',1),
(3574,222,'ARYN',1),
(3575,222,'LANN',1),
(3576,222,'YSN',1),
(3577,222,'NHM',1),
(3578,222,'NLD',1),
(3579,222,'NOT',1),
(3580,222,'ORK',1),
(3581,222,'OFE',1),
(3582,222,'PEM',1),
(3583,222,'PERTH',1),
(3584,222,'PWS',1),
(3585,222,'REN',1),
(3586,222,'RHON',1),
(3587,222,'RUT',1),
(3588,222,'BOR',1),
(3589,222,'SHET',1),
(3590,222,'SPE',1),
(3591,222,'SOM',1),
(3592,222,'ARYS',1),
(3593,222,'LANS',1),
(3594,222,'YSS',1),
(3595,222,'SFD',1),
(3596,222,'STIR',1),
(3597,222,'SFK',1),
(3598,222,'SRY',1),
(3599,222,'SWAN',1),
(3600,222,'TORF',1),
(3601,222,'TWR',1),
(3602,222,'VGLAM',1),
(3603,222,'WARKS',1),
(3604,222,'WDUN',1),
(3605,222,'WLOT',1),
(3606,222,'WMD',1),
(3607,222,'SXW',1),
(3608,222,'YSW',1),
(3609,222,'WIL',1),
(3610,222,'WLT',1),
(3611,222,'WORCS',1),
(3612,222,'WRX',1),
(3613,223,'AL',1),
(3614,223,'AK',1),
(3615,223,'AS',1),
(3616,223,'AZ',1),
(3617,223,'AR',1),
(3618,223,'AF',1),
(3619,223,'AA',1),
(3620,223,'AC',1),
(3621,223,'AE',1),
(3622,223,'AM',1),
(3623,223,'AP',1),
(3624,223,'CA',1),
(3625,223,'CO',1),
(3626,223,'CT',1),
(3627,223,'DE',1),
(3628,223,'DC',1),
(3629,223,'FM',1),
(3630,223,'FL',1),
(3631,223,'GA',1),
(3632,223,'GU',1),
(3633,223,'HI',1),
(3634,223,'ID',1),
(3635,223,'IL',1),
(3636,223,'IN',1),
(3637,223,'IA',1),
(3638,223,'KS',1),
(3639,223,'KY',1),
(3640,223,'LA',1),
(3641,223,'ME',1),
(3642,223,'MH',1),
(3643,223,'MD',1),
(3644,223,'MA',1),
(3645,223,'MI',1),
(3646,223,'MN',1),
(3647,223,'MS',1),
(3648,223,'MO',1),
(3649,223,'MT',1),
(3650,223,'NE',1),
(3651,223,'NV',1),
(3652,223,'NH',1),
(3653,223,'NJ',1),
(3654,223,'NM',1),
(3655,223,'NY',1),
(3656,223,'NC',1),
(3657,223,'ND',1),
(3658,223,'MP',1),
(3659,223,'OH',1),
(3660,223,'OK',1),
(3661,223,'OR',1),
(3662,223,'PW',1),
(3663,223,'PA',1),
(3664,223,'PR',1),
(3665,223,'RI',1),
(3666,223,'SC',1),
(3667,223,'SD',1),
(3668,223,'TN',1),
(3669,223,'TX',1),
(3670,223,'UT',1),
(3671,223,'VT',1),
(3672,223,'VI',1),
(3673,223,'VA',1),
(3674,223,'WA',1),
(3675,223,'WV',1),
(3676,223,'WI',1),
(3677,223,'WY',1),
(3678,224,'BI',1),
(3679,224,'HI',1),
(3680,224,'JI',1),
(3681,224,'JA',1),
(3682,224,'KR',1),
(3683,224,'MA',1),
(3684,224,'NI',1),
(3685,224,'PA',1),
(3686,224,'WI',1),
(3687,225,'AR',1),
(3688,225,'CA',1),
(3689,225,'CL',1),
(3690,225,'CO',1),
(3691,225,'DU',1),
(3692,225,'FS',1),
(3693,225,'FA',1),
(3694,225,'LA',1),
(3695,225,'MA',1),
(3696,225,'MO',1),
(3697,225,'PA',1),
(3698,225,'RN',1),
(3699,225,'RV',1),
(3700,225,'RO',1),
(3701,225,'SL',1),
(3702,225,'SJ',1),
(3703,225,'SO',1),
(3704,225,'TA',1),
(3705,225,'TT',1),
(3706,226,'AN',1),
(3707,226,'BU',1),
(3708,226,'FA',1),
(3709,226,'JI',1),
(3710,226,'NG',1),
(3711,226,'NW',1),
(3712,226,'QA',1),
(3713,226,'QR',1),
(3714,226,'SA',1),
(3715,226,'SI',1),
(3716,226,'SU',1),
(3717,226,'TK',1),
(3718,226,'TO',1),
(3719,226,'XO',1),
(3720,227,'MA',1),
(3721,227,'PE',1),
(3722,227,'SA',1),
(3723,227,'SH',1),
(3724,227,'TA',1),
(3725,227,'TO',1),
(3726,229,'Z',1),
(3727,229,'B',1),
(3728,229,'C',1),
(3729,229,'D',1),
(3730,229,'E',1),
(3731,229,'F',1),
(3732,229,'G',1),
(3733,229,'H',1),
(3734,229,'Y',1),
(3735,229,'W',1),
(3736,229,'A',1),
(3737,229,'I',1),
(3738,229,'J',1),
(3739,229,'K',1),
(3740,229,'L',1),
(3741,229,'M',1),
(3742,229,'N',1),
(3743,229,'O',1),
(3744,229,'P',1),
(3745,229,'R',1),
(3746,229,'S',1),
(3747,229,'T',1),
(3748,229,'X',1),
(3749,229,'U',1),
(3750,229,'V',1),
(3751,230,'AG',1),
(3752,230,'BG',1),
(3753,230,'BK',1),
(3754,230,'BL',1),
(3755,230,'BC',1),
(3756,230,'BR',1),
(3757,230,'BN',1),
(3758,230,'BH',1),
(3759,230,'BU',1),
(3760,230,'BP',1),
(3761,230,'BT',1),
(3762,230,'CM',1),
(3763,230,'CT',1),
(3764,230,'CB',1),
(3765,230,'DL',1),
(3766,230,'DG',1),
(3767,230,'DN',1),
(3768,230,'DB',1),
(3769,230,'DI',1),
(3770,230,'DT',1),
(3771,230,'GL',1),
(3772,230,'HG',1),
(3773,230,'HD',1),
(3774,230,'HP',1),
(3775,230,'HM',1),
(3776,230,'HI',1),
(3777,230,'HT',1),
(3778,230,'HH',1),
(3779,230,'HB',1),
(3780,230,'HC',1),
(3781,230,'HU',1),
(3782,230,'HY',1),
(3783,232,'C',1),
(3784,232,'J',1),
(3785,232,'T',1),
(3786,233,'A',1),
(3787,233,'S',1),
(3788,233,'W',1),
(3789,235,'AB',1),
(3790,235,'AD',1),
(3791,235,'AM',1),
(3792,235,'BA',1),
(3793,235,'DA',1),
(3794,235,'DH',1),
(3795,235,'HD',1),
(3796,235,'HJ',1),
(3797,235,'HU',1),
(3798,235,'IB',1),
(3799,235,'JA',1),
(3800,235,'LA',1),
(3801,235,'MA',1),
(3802,235,'MR',1),
(3803,235,'MW',1),
(3804,235,'SD',1),
(3805,235,'SN',1),
(3806,235,'SH',1),
(3807,235,'TA',1),
(3812,237,'BC',1),
(3813,237,'BN',1),
(3814,237,'EQ',1),
(3815,237,'KA',1),
(3816,237,'KE',1),
(3817,237,'KN',1),
(3818,237,'KW',1),
(3819,237,'MA',1),
(3820,237,'NK',1),
(3821,237,'OR',1),
(3822,237,'SK',1),
(3823,238,'CE',1),
(3824,238,'CB',1),
(3825,238,'EA',1),
(3826,238,'LP',1),
(3827,238,'LK',1),
(3828,238,'NO',1),
(3829,238,'NW',1),
(3830,238,'SO',1),
(3831,238,'WE',1),
(3832,239,'BU',1),
(3833,239,'HA',1),
(3834,239,'ML',1),
(3835,239,'MC',1),
(3836,239,'ME',1),
(3837,239,'MW',1),
(3838,239,'MV',1),
(3839,239,'MN',1),
(3840,239,'MS',1),
(3841,239,'MD',1),
(3842,105,'AG',1),
(3843,105,'AL',1),
(3844,105,'AN',1),
(3845,105,'AO',1),
(3846,105,'AR',1),
(3847,105,'AP',1),
(3848,105,'AT',1),
(3849,105,'AV',1),
(3850,105,'BA',1),
(3851,105,'BL',1),
(3852,105,'BN',1),
(3853,105,'BG',1),
(3854,105,'BI',1),
(3855,105,'BO',1),
(3856,105,'BZ',1),
(3857,105,'BS',1),
(3858,105,'BR',1),
(3859,105,'CA',1),
(3860,105,'CL',1),
(3861,105,'CB',1),
(3863,105,'CE',1),
(3864,105,'CT',1),
(3865,105,'CZ',1),
(3866,105,'CH',1),
(3867,105,'CO',1),
(3868,105,'CS',1),
(3869,105,'CR',1),
(3870,105,'KR',1),
(3871,105,'CN',1),
(3872,105,'EN',1),
(3873,105,'FE',1),
(3874,105,'FI',1),
(3875,105,'FG',1),
(3876,105,'FC',1),
(3877,105,'FR',1),
(3878,105,'GE',1),
(3879,105,'GO',1),
(3880,105,'GR',1),
(3881,105,'IM',1),
(3882,105,'IS',1),
(3883,105,'AQ',1),
(3884,105,'SP',1),
(3885,105,'LT',1),
(3886,105,'LE',1),
(3887,105,'LC',1),
(3888,105,'LI',1),
(3889,105,'LO',1),
(3890,105,'LU',1),
(3891,105,'MC',1),
(3892,105,'MN',1),
(3893,105,'MS',1),
(3894,105,'MT',1),
(3896,105,'ME',1),
(3897,105,'MI',1),
(3898,105,'MO',1),
(3899,105,'NA',1),
(3900,105,'NO',1),
(3901,105,'NU',1),
(3904,105,'OR',1),
(3905,105,'PD',1),
(3906,105,'PA',1),
(3907,105,'PR',1),
(3908,105,'PV',1),
(3909,105,'PG',1),
(3910,105,'PU',1),
(3911,105,'PE',1),
(3912,105,'PC',1),
(3913,105,'PI',1),
(3914,105,'PT',1),
(3915,105,'PN',1),
(3916,105,'PZ',1),
(3917,105,'PO',1),
(3918,105,'RG',1),
(3919,105,'RA',1),
(3920,105,'RC',1),
(3921,105,'RE',1),
(3922,105,'RI',1),
(3923,105,'RN',1),
(3924,105,'RM',1),
(3925,105,'RO',1),
(3926,105,'SA',1),
(3927,105,'SS',1),
(3928,105,'SV',1),
(3929,105,'SI',1),
(3930,105,'SR',1),
(3931,105,'SO',1),
(3932,105,'TA',1),
(3933,105,'TE',1),
(3934,105,'TR',1),
(3935,105,'TO',1),
(3936,105,'TP',1),
(3937,105,'TN',1),
(3938,105,'TV',1),
(3939,105,'TS',1),
(3940,105,'UD',1),
(3941,105,'VA',1),
(3942,105,'VE',1),
(3943,105,'VB',1),
(3944,105,'VC',1),
(3945,105,'VR',1),
(3946,105,'VV',1),
(3947,105,'VI',1),
(3948,105,'VT',1),
(3949,222,'ANT',1),
(3950,222,'ARM',1),
(3951,222,'DOW',1),
(3952,222,'FER',1),
(3953,222,'LDY',1),
(3954,222,'TYR',1),
(3955,222,'CMA',1),
(3956,190,'1',1),
(3957,190,'2',1),
(3958,190,'3',1),
(3959,190,'4',1),
(3960,190,'5',1),
(3961,190,'6',1),
(3962,190,'7',1),
(3963,190,'8',1),
(3964,190,'9',1),
(3965,190,'10',1),
(3966,190,'11',1),
(3967,190,'12',1),
(3968,33,'',1),
(3969,101,'ALB',1),
(3970,21,'BRU',1),
(3971,138,'AG',1),
(3973,242,'01',1),
(3974,242,'02',1),
(3975,242,'03',1),
(3976,242,'04',1),
(3977,242,'05',1),
(3978,242,'06',1),
(3979,242,'07',1),
(3980,242,'08',1),
(3981,242,'09',1),
(3982,242,'10',1),
(3983,242,'11',1),
(3984,242,'12',1),
(3985,242,'13',1),
(3986,242,'14',1),
(3987,242,'15',1),
(3988,242,'16',1),
(3989,242,'17',1),
(3990,242,'18',1),
(3991,242,'19',1),
(3992,242,'20',1),
(3993,242,'21',1),
(3994,243,'00',1),
(3995,243,'01',1),
(3996,243,'02',1),
(3997,243,'03',1),
(3998,243,'04',1),
(3999,243,'05',1),
(4000,243,'06',1),
(4001,243,'07',1),
(4002,243,'08',1),
(4003,243,'09',1),
(4004,243,'10',1),
(4005,243,'11',1),
(4006,243,'12',1),
(4007,243,'13',1),
(4008,243,'14',1),
(4009,243,'15',1),
(4010,243,'16',1),
(4011,243,'17',1),
(4012,243,'18',1),
(4013,243,'19',1),
(4014,243,'20',1),
(4015,243,'21',1),
(4016,243,'22',1),
(4017,243,'23',1),
(4018,243,'24',1),
(4020,245,'BO',1),
(4021,245,'SA',1),
(4022,245,'SE',1),
(4023,248,'EC',1),
(4024,248,'EE',1),
(4025,248,'JG',1),
(4026,248,'LK',1),
(4027,248,'BN',1),
(4028,248,'UY',1),
(4029,248,'NU',1),
(4030,248,'WR',1),
(4031,248,'BW',1),
(4032,248,'EW',1),
(4035,129,'MY-16',1),
(4038,117,'002',1),
(4040,117,'003',1),
(4042,117,'004',1),
(4044,117,'005',1),
(4045,117,'006',1),
(4047,117,'007',1),
(4048,117,'008',1),
(4050,117,'008',1),
(4052,117,'010',1),
(4053,117,'011',1),
(4054,117,'012',1),
(4056,117,'013',1),
(4058,117,'014',1),
(4060,117,'015',1),
(4062,117,'016',1),
(4063,117,'017',1),
(4065,117,'018',1),
(4066,117,'019',1),
(4067,117,'020',1),
(4069,117,'021',1),
(4071,117,'022',1),
(4072,117,'023',1),
(4074,117,'024',1),
(4075,117,'DGV',1),
(4076,117,'025',1),
(4078,117,'026',1),
(4079,117,'027',1),
(4081,117,'028',1),
(4082,117,'029',1),
(4083,117,'030',1),
(4084,117,'031',1),
(4086,117,'032',1),
(4088,117,'033',1),
(4089,117,'034',1),
(4091,117,'035',1),
(4093,117,'036',1),
(4094,117,'037',1),
(4096,117,'038',1),
(4097,117,'039',1),
(4098,117,'040',1),
(4099,117,'JEL',1),
(4100,117,'041',1),
(4101,117,'JKB',1),
(4102,117,'042',1),
(4103,117,'JUR',1),
(4106,117,'043',1),
(4108,117,'044',1),
(4110,117,'046',1),
(4112,117,'047',1),
(4113,117,'048',1),
(4114,117,'049',1),
(4116,117,'050',1),
(4117,117,'051',1),
(4119,117,'052',1),
(4121,117,'053',1),
(4122,117,'LPX',1),
(4124,117,'054',1),
(4126,117,'055',1),
(4128,117,'056',1),
(4130,117,'057',1),
(4132,117,'058',1),
(4134,117,'059',1),
(4136,117,'060',1),
(4137,117,'061',1),
(4138,117,'062',1),
(4139,117,'063',1),
(4140,117,'064',1),
(4141,117,'065',1),
(4142,117,'066',1),
(4144,117,'067',1),
(4146,117,'068',1),
(4147,117,'069',1),
(4148,117,'070',1),
(4150,117,'071',1),
(4153,117,'072',1),
(4155,117,'073',1),
(4157,117,'074',1),
(4158,117,'075',1),
(4159,117,'076',1),
(4160,117,'REZ',1),
(4161,117,'077',1),
(4162,117,'078',1),
(4163,117,'RIX',1),
(4164,117,'079',1),
(4165,117,'080',1),
(4166,117,'081',1),
(4167,117,'082',1),
(4168,117,'083',1),
(4170,117,'084',1),
(4173,117,'086',1),
(4174,117,'085',1),
(4175,117,'087',1),
(4177,117,'088',1),
(4178,117,'0840201',1),
(4180,117,'089',1),
(4182,117,'090',1),
(4184,117,'091',1),
(4185,117,'092',1),
(4187,117,'093',1),
(4189,117,'094',1),
(4192,117,'095',1),
(4194,117,'096',1),
(4197,117,'097',1),
(4198,117,'098',1),
(4199,117,'099',1),
(4201,117,'100',1),
(4204,117,'101',1),
(4205,117,'VMR',1),
(4208,117,'102',1),
(4209,117,'103',1),
(4210,117,'104',1),
(4211,117,'105',1),
(4212,117,'VEN',1),
(4213,117,'106',1),
(4215,117,'107',1),
(4217,117,'108',1),
(4219,117,'109',1),
(4221,117,'110',1),
(4222,43,'AP',1),
(4223,43,'LR',1),
(4224,220,'63',1),
(4225,118,'LB-BR',1),
(4226,118,'LB-BE',1),
(4227,118,'LB-ML',1),
(4228,118,'LB-NB',1),
(4229,118,'LB-NR',1),
(4230,118,'LB-ST',1),
(4231,99,'TS',1),
(4232,44,'QH',1),
(4233,100,'PB',1),
(4234,100,'SR',1),
(4235,100,'KR',1),
(4236,105,'BT',1),
(4237,105,'FM',1),
(4238,105,'MB',1),
(4239,113,'11',1),
(4240,113,'26',1),
(4241,113,'27',1),
(4242,113,'30',1),
(4243,113,'29',1),
(4244,113,'28',1),
(4245,113,'31',1),
(4246,113,'43',1),
(4247,113,'44',1),
(4248,113,'42',1),
(4249,113,'41',1),
(4250,113,'47',1),
(4251,113,'48',1),
(4252,113,'45',1),
(4253,113,'46',1),
(4254,113,'49',1),
(4255,113,'50',1),
(4256,209,'14',1),
(4257,176,'RU-AD',1),
(4258,176,'RU-BA',1),
(4259,176,'RU-BU',1),
(4260,176,'RU-AL',1),
(4261,176,'RU-DA',1),
(4262,176,'RU-IN',1),
(4263,176,'RU-KB',1),
(4264,176,'RU-KL',1),
(4265,176,'RU-KC',1),
(4266,176,'RU-KR',1),
(4267,176,'RU-KO',1),
(4268,176,'RU-ME',1),
(4269,176,'RU-MO',1),
(4270,176,'RU-SA',1),
(4271,176,'RU-SE',1),
(4272,176,'RU-TA',1),
(4273,176,'RU-TY',1),
(4274,176,'RU-UD',1),
(4275,176,'RU-KK',1),
(4276,176,'RU-CE',1),
(4277,176,'RU-CU',1),
(4278,176,'RU-ALT',1),
(4279,176,'RU-KDA',1),
(4280,176,'RU-KYA',1),
(4281,176,'RU-PRI',1),
(4282,176,'RU-STA',1),
(4283,176,'RU-KHA',1),
(4284,176,'RU-AMU',1),
(4285,176,'RU-ARK',1),
(4286,176,'RU-AST',1),
(4287,176,'RU-BEL',1),
(4288,176,'RU-BRY',1),
(4289,176,'RU-VLA',1),
(4290,176,'RU-VGG',1),
(4291,176,'RU-VLG',1),
(4292,176,'RU-VOR',1),
(4293,176,'RU-IVA',1),
(4294,176,'RU-IRK',1),
(4295,176,'RU-KGD',1),
(4296,176,'RU-KLU',1),
(4297,176,'RU-KAM',1),
(4298,176,'RU-KEM',1),
(4299,176,'RU-KIR',1),
(4300,176,'RU-KOS',1),
(4301,176,'RU-KGN',1),
(4302,176,'RU-KRS',1),
(4303,176,'RU-LEN',1),
(4304,176,'RU-LIP',1),
(4305,176,'RU-MAG',1),
(4306,176,'RU-MOS',1),
(4307,176,'RU-MUR',1),
(4308,176,'RU-NIZ',1),
(4309,176,'RU-NGR',1),
(4310,176,'RU-NVS',1),
(4311,176,'RU-OMS',1),
(4312,176,'RU-ORE',1),
(4313,176,'RU-ORL',1),
(4314,176,'RU-PNZ',1),
(4315,176,'RU-PER',1),
(4316,176,'RU-PSK',1),
(4317,176,'RU-ROS',1),
(4318,176,'RU-RYA',1),
(4319,176,'RU-SAM',1),
(4320,176,'RU-SAR',1),
(4321,176,'RU-SAK',1),
(4322,176,'RU-SVE',1),
(4323,176,'RU-SMO',1),
(4324,176,'RU-TAM',1),
(4325,176,'RU-TVE',1),
(4326,176,'RU-TOM',1),
(4327,176,'RU-TUL',1),
(4328,176,'RU-TYU',1),
(4329,176,'RU-ULY',1),
(4330,176,'RU-CHE',1),
(4331,176,'RU-ZAB',1),
(4332,176,'RU-YAR',1),
(4333,176,'RU-MOW',1),
(4334,176,'RU-SPE',1),
(4335,176,'RU-YEV',1),
(4336,176,'RU-NEN',1),
(4337,176,'RU-KHM',1),
(4338,176,'RU-CHU',1),
(4339,176,'RU-YAN',1),
(4340,117,'001',1),
(4341,99,'CT',1),
(4342,99,'LA',1),
(4343,99,'UT',1),
(4439,105,'SO-E01',1),
(4440,105,'CO-E01',1),
(4441,84,'AO',1),
(4442,109,'ABA',1),
(4443,109,'JET',1),
(4444,109,'SHY',1),
(4445,109,'ULY',1),
(4446,97,'HU-BA',1),
(4447,97,'HU-BK',1),
(4448,97,'HU-BE',1),
(4449,97,'HU-BZ',1),
(4450,97,'HU-BU',1),
(4451,97,'HU-CS',1),
(4452,97,'HU-FE',1),
(4453,97,'HU-GS',1),
(4454,97,'HU-HB',1),
(4455,97,'HU-HE',1),
(4456,97,'HU-JN',1),
(4457,97,'HU-KE',1),
(4458,97,'HU-NO',1),
(4459,97,'HU-PE',1),
(4460,97,'HU-SO',1),
(4461,97,'HU-SZ',1),
(4462,97,'HU-TO',1),
(4463,97,'HU-VA',1),
(4464,97,'HU-VE',1),
(4465,97,'HU-ZA',1),
(4466,126,'MK001',1),
(4467,126,'MK002',1),
(4468,126,'MK003',1),
(4469,126,'MK004',1),
(4470,126,'MK005',1),
(4471,126,'MK006',1),
(4472,126,'MK007',1),
(4473,126,'MK008',1);
/*!40000 ALTER TABLE `oc_zone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_zone_description`
--

DROP TABLE IF EXISTS `oc_zone_description`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_zone_description` (
  `zone_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`zone_id`,`language_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_zone_description`
--

LOCK TABLES `oc_zone_description` WRITE;
/*!40000 ALTER TABLE `oc_zone_description` DISABLE KEYS */;
INSERT INTO `oc_zone_description` VALUES
(3507,2,'\'Ajman'),
(919,2,'\'Ali Sabih'),
(1704,2,'\'Amman'),
(2881,2,'\'Asir'),
(2971,2,'&Aacute;lava'),
(2976,2,'&Aacute;vila'),
(2656,2,'&Eacute;vora'),
(3034,2,'A\'ali an Nil'),
(2852,2,'A\'ana'),
(2649,2,'A&ccedil;ores'),
(3095,2,'Aargau'),
(4442,2,'Abai'),
(1741,2,'Abaiang'),
(1742,2,'Abemama'),
(789,2,'Abengourou'),
(3513,2,'Aberdeen'),
(3514,2,'Aberdeenshire'),
(2388,2,'Abia'),
(790,2,'Abidjan'),
(1242,2,'Abkhazia'),
(791,2,'Aboisso'),
(2552,2,'Abra'),
(209,2,'Abseron'),
(3506,2,'Abu Dhabi'),
(2389,2,'Abuja Federal Capital Territory'),
(3789,2,'Abyan'),
(1507,2,'Aceh'),
(284,2,'Acklins'),
(2863,2,'Acquaviva'),
(440,2,'Acre'),
(2449,2,'Ad Dakhiliyah'),
(2260,2,'Ad Dakhla'),
(3793,2,'Ad Dali'),
(1001,2,'Ad Daqahliyah'),
(2669,2,'Ad Dawhah'),
(2390,2,'Adamawa'),
(592,2,'Adamawa (Adamaoua)'),
(3790,2,'Adan'),
(3315,2,'Adana'),
(4053,2,'Ādažu novads'),
(1078,2,'Addis Ababa'),
(2005,2,'Addu'),
(1219,2,'Adelie Land'),
(792,2,'Adiake'),
(3316,2,'Adıyaman'),
(3452,2,'Adjumani'),
(69,2,'Adrar'),
(2116,2,'Adrar'),
(793,2,'Adzope'),
(1069,2,'Afar'),
(3317,2,'Afyonkarahisar'),
(2380,2,'Agadez'),
(2221,2,'Agadir'),
(2134,2,'Agalega Islands'),
(794,2,'Agboville'),
(210,2,'AgcabAdi'),
(211,2,'Agdam'),
(212,2,'Agdas'),
(4340,2,'Aglonas novads'),
(795,2,'Agnibilekrou'),
(3842,2,'Agrigento'),
(3318,2,'Ağrı'),
(213,2,'Agstafa'),
(214,2,'Agsu'),
(3971,2,'Aguascalientes'),
(2553,2,'Agusan del Norte'),
(2554,2,'Agusan del Sur'),
(3396,2,'Ahal Welayaty'),
(1027,2,'Ahuachapan'),
(1085,2,'Ahvenanmaan lääni'),
(1657,2,'Aichi'),
(2853,2,'Aiga-i-le-Tai'),
(966,2,'Aileu'),
(2083,2,'Ailinginae'),
(2084,2,'Ailinglaplap'),
(2085,2,'Ailuk'),
(2463,2,'Aimeliik'),
(1114,2,'Ain'),
(70,2,'Ain Defla'),
(71,2,'Ain Temouchent'),
(967,2,'Ainaro'),
(2464,2,'Airai'),
(671,2,'Aisen del General Carlos Ibanez'),
(1115,2,'Aisne'),
(774,2,'Aitutaki'),
(2301,2,'Aiwo'),
(4038,2,'Aizkraukles novads'),
(4040,2,'Aizputes novads'),
(1243,2,'Ajaria'),
(1875,2,'Ajdabiya'),
(1705,2,'Ajlun'),
(2429,2,'Akershus'),
(1658,2,'Akita'),
(2555,2,'Aklan'),
(4042,2,'Aknīstes novads'),
(3319,2,'Aksaray'),
(2391,2,'Akwa Ibom'),
(1706,2,'Al \'Aqabah'),
(1788,2,'Al \'Asimah'),
(1876,2,'Al \'Aziziyah'),
(1789,2,'Al Ahmadi'),
(1580,2,'Al Anbar'),
(2874,2,'Al Bahah'),
(1002,2,'Al Bahr al Ahmar'),
(3035,2,'Al Bahr al Ahmar'),
(1707,2,'Al Balqa\''),
(1573,2,'Al Basrah'),
(2450,2,'Al Batinah'),
(3792,2,'Al Bayda'),
(1003,2,'Al Buhayrah'),
(3036,2,'Al Buhayrat'),
(1790,2,'Al Farwaniyah'),
(1877,2,'Al Fatih'),
(1004,2,'Al Fayyum'),
(3508,2,'Al Fujayrah'),
(1005,2,'Al Gharbiyah'),
(2670,2,'Al Ghuwayriyah'),
(3121,2,'Al Hasakah'),
(2222,2,'Al Hoceima'),
(3797,2,'Al Hudaydah'),
(2875,2,'Al Hudud ash Shamaliyah'),
(1006,2,'Al Iskandariyah'),
(1007,2,'Al Isma\'iliyah'),
(1878,2,'Al Jabal al Akhdar'),
(1791,2,'Al Jahra\''),
(2876,2,'Al Jawf'),
(3799,2,'Al Jawf'),
(3037,2,'Al Jazirah'),
(1008,2,'Al Jizah'),
(1879,2,'Al Jufrah'),
(2671,2,'Al Jumayliyah'),
(1708,2,'Al Karak'),
(1578,2,'Al Karbala'),
(3038,2,'Al Khartum'),
(2672,2,'Al Khawr'),
(1880,2,'Al Khums'),
(1881,2,'Al Kufrah'),
(3122,2,'Al Ladhiqiyah'),
(2877,2,'Al Madinah'),
(1709,2,'Al Mafraq'),
(3802,2,'Al Mahrah'),
(3803,2,'Al Mahwit'),
(1009,2,'Al Minufiyah'),
(1010,2,'Al Minya'),
(1575,2,'Al Muthanna'),
(3039,2,'Al Qadarif'),
(1576,2,'Al Qadisyah'),
(1011,2,'Al Qahirah'),
(1012,2,'Al Qalyubiyah'),
(2878,2,'Al Qasim'),
(3123,2,'Al Qunaytirah'),
(1013,2,'Al Wadi al Jadid'),
(3040,2,'Al Wahdah'),
(2673,2,'Al Wakrah'),
(2451,2,'Al Wusta'),
(3613,2,'Alabama'),
(441,2,'Alagoas'),
(782,2,'Alajuela'),
(3614,2,'Alaska'),
(2679,2,'Alba'),
(2972,2,'Albacete'),
(2556,2,'Albay'),
(602,2,'Alberta'),
(3969,2,'Alborz'),
(796,2,'Alepe'),
(3843,2,'Alessandria'),
(72,2,'Alger'),
(208,2,'Ali Bayramli'),
(360,2,'Alibori'),
(2973,2,'Alicante'),
(1116,2,'Allier'),
(1716,2,'Almaty'),
(1717,2,'Almaty City'),
(2974,2,'Almeria'),
(3786,2,'Alo'),
(4044,2,'Alojas novads'),
(1117,2,'Alpes de Haute Provence'),
(1119,2,'Alpes Maritimes'),
(4045,2,'Alsungas novads'),
(1304,2,'Alta Verapaz'),
(2509,2,'Alto Paraguay'),
(2510,2,'Alto Parana'),
(4047,2,'Alūksnes novads'),
(1911,2,'Alytus'),
(2511,2,'Amambay'),
(442,2,'Amapá'),
(3320,2,'Amasya'),
(4048,2,'Amatas novads'),
(443,2,'Amazonas'),
(720,2,'Amazonas'),
(2527,2,'Amazonas'),
(3726,2,'Amazonas'),
(3401,2,'Ambergris Cays'),
(3615,2,'American Samoa'),
(1070,2,'Amhara'),
(3189,2,'Amnat Charoen'),
(3791,2,'Amran'),
(3751,2,'An Giang'),
(1579,2,'An Najaf'),
(3041,2,'An Nil al Abyad'),
(3042,2,'An Nil al Azraq'),
(1882,2,'An Nuqat al Khams'),
(2302,2,'Anabar'),
(2392,2,'Anambra'),
(2528,2,'Ancash'),
(3844,2,'Ancona'),
(1475,2,'Andaman and Nicobar Islands'),
(1476,2,'Andhra Pradesh'),
(3706,2,'Andijon'),
(122,2,'Andorra la Vella'),
(3973,2,'Andrijevica'),
(2303,2,'Anetan'),
(3190,2,'Ang Thong'),
(2465,2,'Angaur'),
(3515,2,'Anglesey'),
(3516,2,'Angus'),
(684,2,'Anhui'),
(2304,2,'Anibare'),
(754,2,'Anjouan'),
(3321,2,'Ankara'),
(73,2,'Annaba'),
(2898,2,'Anse aux Pins'),
(2899,2,'Anse Boileau'),
(2900,2,'Anse Etoile'),
(2901,2,'Anse Louis'),
(2902,2,'Anse Royale'),
(2835,2,'Anse-la-Raye'),
(1049,2,'Anseba (Keren)'),
(3322,2,'Antalya'),
(1938,2,'Antananarivo'),
(155,2,'Antartida e Islas del Atlantico'),
(721,2,'Antioquia'),
(2557,2,'Antique'),
(672,2,'Antofagasta'),
(1939,2,'Antsiranana'),
(344,2,'Antwerpen'),
(3727,2,'Anzoategui'),
(1659,2,'Aomori'),
(3845,2,'Aosta'),
(3453,2,'Apac'),
(2558,2,'Apayao'),
(4050,2,'Apes novads'),
(3096,2,'Appenzell Ausserrhoden'),
(3097,2,'Appenzell Innerrhoden'),
(3728,2,'Apure'),
(2529,2,'Apurimac'),
(1718,2,'Aqmola'),
(1719,2,'Aqtobe'),
(3124,2,'Ar Raqqah'),
(2674,2,'Ar Rayyan'),
(2879,2,'Ar Riyad'),
(2680,2,'Arad'),
(180,2,'Aragatsotn'),
(3729,2,'Aragua'),
(1743,2,'Aranuka'),
(181,2,'Ararat'),
(722,2,'Arauca'),
(673,2,'Araucania'),
(1583,2,'Arbil'),
(1210,2,'Archipel des Marquises'),
(1211,2,'Archipel des Tuamotu'),
(1212,2,'Archipel des Tubuai'),
(1120,2,'Ard&egrave;che'),
(1543,2,'Ardabil'),
(3323,2,'Ardahan'),
(1121,2,'Ardennes'),
(2530,2,'Arequipa'),
(3846,2,'Arezzo'),
(2681,2,'Argeș'),
(3517,2,'Argyll and Bute'),
(2217,2,'Arhangay'),
(1995,2,'Ari Atoll Dheknu'),
(1994,2,'Ari Atoll Uthuru'),
(1122,2,'Ari&egrave;ge'),
(3291,2,'Ariana'),
(4222,2,'Arica y Parinacota'),
(3287,2,'Arima'),
(3616,2,'Arizona'),
(3617,2,'Arkansas'),
(182,2,'Armavir'),
(3618,2,'Armed Forces Africa'),
(3619,2,'Armed Forces Americas'),
(3620,2,'Armed Forces Canada'),
(3621,2,'Armed Forces Europe'),
(3622,2,'Armed Forces Middle East'),
(3623,2,'Armed Forces Pacific'),
(2086,2,'Arno'),
(1744,2,'Arorae'),
(1379,2,'Artibonite'),
(3687,2,'Artigas'),
(3324,2,'Artvin'),
(3454,2,'Arua'),
(1477,2,'Arunachal Pradesh'),
(3163,2,'Arusha'),
(1585,2,'As Sulaymaniyah'),
(3125,2,'As Suwayda'),
(1015,2,'As Suways'),
(3847,2,'Ascoli Piceno'),
(3043,2,'Ash Shamaliyah'),
(3509,2,'Ash Shāriqah'),
(1014,2,'Ash Sharqiyah'),
(2452,2,'Ash Sharqiyah'),
(2880,2,'Ash Sharqiyah (Eastern)'),
(1883,2,'Ash Shati\''),
(1270,2,'Ashanti Region'),
(2117,2,'Assaba'),
(1478,2,'Assam'),
(1720,2,'Astana City'),
(215,2,'Astara'),
(3848,2,'Asti'),
(2975,2,'Asturias'),
(2512,2,'Asuncion'),
(1016,2,'Aswan'),
(1017,2,'Asyut'),
(1710,2,'At Tafilah'),
(674,2,'Atacama'),
(3270,2,'Atafu'),
(361,2,'Atakora'),
(778,2,'Atiu'),
(723,2,'Atlantico'),
(2363,2,'Atlantico Norte'),
(2364,2,'Atlantico Sur'),
(1392,2,'Atlantida'),
(362,2,'Atlantique'),
(1802,2,'Attapu'),
(2015,2,'Attard'),
(1280,2,'Attica'),
(2854,2,'Atua'),
(1721,2,'Atyrau'),
(1123,2,'Aube'),
(4052,2,'Auces novads'),
(2344,2,'Auckland'),
(1124,2,'Aude'),
(2087,2,'Aur'),
(2559,2,'Aurora'),
(2430,2,'Aust-Agder'),
(191,2,'Australian Capital Territory'),
(1467,2,'Austurland'),
(1293,2,'Avannaa'),
(2650,2,'Aveiro'),
(3849,2,'Avellino'),
(1125,2,'Aveyron'),
(3483,2,'Avtonomna Respublika Krym'),
(1884,2,'Awbari'),
(2943,2,'Awdal'),
(2531,2,'Ayacucho'),
(3325,2,'Aydın'),
(2274,2,'Ayeyarwady'),
(2453,2,'Az Zahirah'),
(1711,2,'Az Zarqa\''),
(1885,2,'Az Zawiyah'),
(2223,2,'Azilal'),
(935,2,'Azua'),
(979,2,'Azuay'),
(3756,2,'Ba Ria-Vung Tau'),
(217,2,'BabAk'),
(1577,2,'Babil'),
(4054,2,'Babītes novads'),
(3752,2,'Bac Giang'),
(3753,2,'Bac Kan'),
(3754,2,'Bac Lieu'),
(3755,2,'Bac Ninh'),
(2682,2,'Bacău'),
(4447,2,'Bács-Kiskun'),
(2977,2,'Badajoz'),
(1,2,'Badakhshan'),
(1254,2,'Baden-Württemberg'),
(2,2,'Badghis'),
(1360,2,'Bafata Region'),
(1568,2,'Baghdad'),
(3,2,'Baghlan'),
(2315,2,'Bagmati'),
(2275,2,'Bago'),
(444,2,'Bahia'),
(3044,2,'Bahr al Jabal'),
(2903,2,'Baie Lazare'),
(2904,2,'Baie Sainte Anne'),
(2305,2,'Baiti'),
(2146,2,'Baja California'),
(2147,2,'Baja California Sur'),
(1305,2,'Baja Verapaz'),
(3678,2,'Baker Island'),
(216,2,'Baki'),
(2944,2,'Bakool'),
(1944,2,'Balaka'),
(218,2,'BalakAn'),
(4056,2,'Baldones novads'),
(506,2,'Bale'),
(2978,2,'Baleares'),
(1508,2,'Bali'),
(3326,2,'Balıkesir'),
(3397,2,'Balkan Welayaty'),
(4,2,'Balkh'),
(2457,2,'Balochistan'),
(2183,2,'Balti'),
(4058,2,'Baltinavas novads'),
(4060,2,'Balvu novads'),
(2016,2,'Balzan'),
(1902,2,'Balzers'),
(507,2,'Bam'),
(2014,2,'Bamako Capital District'),
(5,2,'Bamian'),
(640,2,'Bamingui-Bangoran'),
(2945,2,'Banaadir'),
(1745,2,'Banaba'),
(3813,2,'Bandundu'),
(1886,2,'Banghazi'),
(3192,2,'Bangkok'),
(798,2,'Bangolo'),
(656,2,'Bangui'),
(1018,2,'Bani Suwayf'),
(423,2,'Banja Luka'),
(1229,2,'Banjul'),
(2925,2,'Banskobystrický'),
(571,2,'Banteay Meanchey'),
(1509,2,'Banten'),
(508,2,'Banwa'),
(936,2,'Baoruco'),
(3974,2,'Bar'),
(937,2,'Barahona'),
(4446,2,'Baranya'),
(153,2,'Barbuda'),
(2979,2,'Barcelona'),
(219,2,'BArdA'),
(2946,2,'Bari'),
(3850,2,'Bari'),
(1369,2,'Barima-Waini'),
(3730,2,'Barinas'),
(320,2,'Barisal'),
(4236,2,'Barletta-Andria-Trani'),
(3327,2,'Bartın'),
(1181,2,'Bas Rhin'),
(3812,2,'Bas-Congo'),
(3099,2,'Basel-Landschaft'),
(3098,2,'Basel-Stadt'),
(2560,2,'Basilan'),
(1230,2,'Basse'),
(641,2,'Basse-Kotto'),
(2561,2,'Bataan'),
(2562,2,'Batanes'),
(2563,2,'Batangas'),
(657,2,'Batha'),
(1794,2,'Batken'),
(3328,2,'Batman'),
(74,2,'Batna'),
(572,2,'Battambang'),
(1722,2,'Batys Qazaqstan'),
(968,2,'Baucau'),
(2393,2,'Bauchi'),
(4062,2,'Bauskas novads'),
(2947,2,'Bay'),
(2345,2,'Bay of Plenty'),
(2216,2,'Bayan-Olgiy'),
(2215,2,'Bayanhongor'),
(3329,2,'Bayburt'),
(2394,2,'Bayelsa'),
(1255,2,'Bayern'),
(1723,2,'Bayqongyr City'),
(509,2,'Bazega'),
(1612,2,'Be\'er Sheva'),
(2129,2,'Beau Bassin-Rose Hill'),
(2905,2,'Beau Vallon'),
(75,2,'Bechar'),
(3518,2,'Bedfordshire'),
(685,2,'Beijing'),
(4225,2,'Beirut'),
(2651,2,'Beja'),
(3292,2,'Beja'),
(76,2,'Bejaia'),
(4226,2,'Bekaa'),
(4448,2,'Békés'),
(2906,2,'Bel Air'),
(2907,2,'Bel Ombre'),
(475,2,'Belait'),
(3994,2,'Belgrade'),
(354,2,'Belize'),
(3851,2,'Belluno'),
(3293,2,'Ben Arous'),
(2225,2,'Ben Slimane'),
(3757,2,'Ben Tre'),
(3852,2,'Benevento'),
(1510,2,'Bengkulu'),
(129,2,'Bengo'),
(130,2,'Benguela'),
(2565,2,'Benguet'),
(403,2,'Beni'),
(2224,2,'Beni Mellal'),
(1071,2,'Benishangul-Gumaz'),
(2395,2,'Benue'),
(799,2,'Beoumi'),
(3975,2,'Berane'),
(33,2,'Berat'),
(1852,2,'Berea'),
(3853,2,'Bergamo'),
(3519,2,'Berkshire'),
(1256,2,'Berlin'),
(3100,2,'Bern'),
(285,2,'Berry Islands'),
(1746,2,'Beru'),
(4063,2,'Beverīnas novads'),
(1327,2,'Beyla'),
(220,2,'Beylaqan'),
(2316,2,'Bheri'),
(800,2,'Biankouma'),
(131,2,'Bie'),
(3854,2,'Biella'),
(1479,2,'Bihar'),
(2683,2,'Bihor'),
(425,2,'Bijeljina'),
(3976,2,'Bijelo Polje'),
(1613,2,'Bika\'at Hayarden'),
(2088,2,'Bikar'),
(2089,2,'Bikini'),
(221,2,'Bilasuvar'),
(3330,2,'Bilecik'),
(2564,2,'Biliran'),
(658,2,'Biltine'),
(286,2,'Bimini'),
(3331,2,'Bingöl'),
(3758,2,'Binh Dinh'),
(3759,2,'Binh Duong'),
(3760,2,'Binh Phuoc'),
(3761,2,'Binh Thuan'),
(675,2,'Bio-Bio'),
(1361,2,'Biombo Region'),
(2017,2,'Birgu'),
(2018,2,'Birkirkara'),
(2019,2,'Birzebbuga'),
(1793,2,'Bishkek'),
(77,2,'Biskra'),
(1362,2,'Bissau Region'),
(2684,2,'Bistrița-Năsăud'),
(3332,2,'Bitlis'),
(3294,2,'Bizerte'),
(3019,2,'Bizkaia'),
(847,2,'Bjelovarsko-bilogorska'),
(287,2,'Black Point'),
(2137,2,'Black River'),
(3520,2,'Blaenau Gwent'),
(479,2,'Blagoevgrad'),
(1945,2,'Blantyre'),
(3074,2,'Blekinge'),
(78,2,'Blida'),
(615,2,'Boa Vista'),
(2365,2,'Boaco'),
(969,2,'Bobonaro'),
(797,2,'Bocanda'),
(2479,2,'Bocas del Toro'),
(2306,2,'Boe'),
(1328,2,'Boffa'),
(724,2,'Bogota D.C.'),
(2566,2,'Bohol'),
(2090,2,'Bokak'),
(1329,2,'Boke'),
(1803,2,'Bokeo'),
(1363,2,'Bolama Region'),
(1804,2,'Bolikhamxai'),
(725,2,'Bolivar'),
(980,2,'Bolivar'),
(3731,2,'Bolivar'),
(3855,2,'Bologna'),
(3333,2,'Bolu'),
(3856,2,'Bolzano'),
(1862,2,'Bomi'),
(4020,2,'Bonaire'),
(801,2,'Bondoukou'),
(1863,2,'Bong'),
(802,2,'Bongouanou'),
(2513,2,'Boqueron'),
(4008,2,'Bor'),
(79,2,'Bordj Bou Arreridj'),
(2864,2,'Borgo Maggiore'),
(363,2,'Borgou'),
(659,2,'Borkou-Ennedi-Tibesti'),
(2020,2,'Bormla'),
(2396,2,'Borno'),
(4449,2,'Borsod-Abaúj-Zemplén'),
(417,2,'Bosanskopodrinjski Kanton'),
(2685,2,'Botoșani'),
(803,2,'Bouafle'),
(804,2,'Bouake'),
(1126,2,'Bouches du Rh&ocirc;ne'),
(756,2,'Bouenza'),
(2489,2,'Bougainville'),
(510,2,'Bougouriba'),
(80,2,'Bouira'),
(2261,2,'Boujdour'),
(2226,2,'Boulemane'),
(511,2,'Boulgou'),
(512,2,'Boulkiemde'),
(81,2,'Boumerdes'),
(805,2,'Bouna'),
(806,2,'Boundiali'),
(726,2,'Boyaca'),
(345,2,'Brabant Wallon'),
(2652,2,'Braga'),
(2653,2,'Bragan&ccedil;a'),
(2687,2,'Brăila'),
(2118,2,'Brakna'),
(1257,2,'Brandenburg'),
(4005,2,'Braničevo'),
(2686,2,'Brașov'),
(2926,2,'Bratislavský'),
(616,2,'Brava'),
(757,2,'Brazzaville'),
(412,2,'Brcko district'),
(1258,2,'Bremen'),
(3857,2,'Brescia'),
(337,2,'Brestskaya (Brest)'),
(3521,2,'Bridgend'),
(1231,2,'Brikama'),
(3858,2,'Brindisi'),
(3522,2,'Bristol'),
(603,2,'British Columbia'),
(4065,2,'Brocēnu novads'),
(861,2,'Brodsko-posavska'),
(3060,2,'Brokopondo'),
(1271,2,'Brong-Ahafo Region'),
(476,2,'Brunei and Muara'),
(3970,2,'Brussels-Capital Region'),
(2307,2,'Buada'),
(551,2,'Bubanza'),
(3523,2,'Buckinghamshire'),
(2688,2,'București'),
(4450,2,'Budapest'),
(3977,2,'Budva'),
(156,2,'Buenos Aires'),
(3437,2,'Bugiri'),
(552,2,'Bujumbura'),
(2567,2,'Bukidnon'),
(2568,2,'Bulacan'),
(3832,2,'Bulawayo'),
(2214,2,'Bulgan'),
(34,2,'Bulqize'),
(383,2,'Bumthang'),
(3465,2,'Bundibugyo'),
(1019,2,'Bur Sa\'id'),
(3334,2,'Burdur'),
(480,2,'Burgas'),
(199,2,'Burgenland'),
(2980,2,'Burgos'),
(3193,2,'Buri Ram'),
(3335,2,'Bursa'),
(4066,2,'Burtnieku novads'),
(553,2,'Bururi'),
(4240,2,'Busan-gwangyeoksi'),
(1555,2,'Bushehr'),
(3466,2,'Bushenyi'),
(3438,2,'Busia'),
(2431,2,'Buskerud'),
(2809,2,'Butare'),
(1747,2,'Butaritari'),
(1853,2,'Butha-Buthe'),
(3707,2,'Buxoro'),
(2689,2,'Buzău'),
(2810,2,'Byumba'),
(2981,2,'C&aacute;ceres'),
(2982,2,'C&aacute;diz'),
(2987,2,'C&oacute;rdoba'),
(1135,2,'C&ocirc;te d&#039;or'),
(1136,2,'C&ocirc;tes d&#039;Armor'),
(3762,2,'Ca Mau'),
(981,2,'Ca&ntilde;ar'),
(2514,2,'Caaguazu'),
(2515,2,'Caazapa'),
(1028,2,'Cabanas'),
(132,2,'Cabinda'),
(2263,2,'Cabo Delgado'),
(222,2,'Cabrayil'),
(1364,2,'Cacheu Region'),
(3524,2,'Caerphilly'),
(2569,2,'Cagayan'),
(3859,2,'Cagliari'),
(2184,2,'Cahul'),
(2532,2,'Cajamarca'),
(2691,2,'Călărași'),
(727,2,'Caldas'),
(617,2,'Calheta de Sao Miguel'),
(3624,2,'California'),
(223,2,'Calilabab'),
(2533,2,'Callao'),
(3860,2,'Caltanissetta'),
(1127,2,'Calvados'),
(868,2,'Camaguey'),
(2570,2,'Camarines Norte'),
(2571,2,'Camarines Sur'),
(3525,2,'Cambridgeshire'),
(2572,2,'Camiguin'),
(2148,2,'Campeche'),
(3861,2,'Campobasso'),
(3763,2,'Can Tho'),
(3336,2,'Çanakkale'),
(3688,2,'Canelones'),
(123,2,'Canillo'),
(2516,2,'Canindeyu'),
(3337,2,'Çankırı'),
(554,2,'Cankuzo'),
(2983,2,'Cantabria'),
(1128,2,'Cantal'),
(2346,2,'Canterbury'),
(3764,2,'Cao Bang'),
(1930,2,'Capellen'),
(315,2,'Capital'),
(2573,2,'Capiz'),
(2288,2,'Caprivi'),
(728,2,'Caqueta'),
(3732,2,'Carabobo'),
(2690,2,'Caraș-Severin'),
(2366,2,'Carazo'),
(982,2,'Carchi'),
(3526,2,'Cardiff'),
(2135,2,'Cargados Carajos Shoals (Saint Brandon Islands)'),
(1586,2,'Carlow'),
(3527,2,'Carmarthenshire'),
(4067,2,'Carnikavas novads'),
(1302,2,'Carriacou'),
(783,2,'Cartago'),
(2227,2,'Casablanca'),
(729,2,'Casanare'),
(2908,2,'Cascade'),
(3863,2,'Caserta'),
(2984,2,'Castell&oacute;n'),
(2654,2,'Castelo Branco'),
(2836,2,'Castries'),
(288,2,'Cat Island'),
(157,2,'Catamarca'),
(2574,2,'Catanduanes'),
(3864,2,'Catania'),
(3865,2,'Catanzaro'),
(1936,2,'Cathedral Parish'),
(730,2,'Cauca'),
(1587,2,'Cavan'),
(2575,2,'Cavite'),
(355,2,'Cayo'),
(445,2,'Ceará'),
(2576,2,'Cebu'),
(316,2,'Central'),
(430,2,'Central'),
(1733,2,'Central'),
(2490,2,'Central'),
(2517,2,'Central'),
(2933,2,'Central'),
(3022,2,'Central'),
(3823,2,'Central'),
(1048,2,'Central (Maekel)'),
(289,2,'Central Abaco'),
(1410,2,'Central and Western Hong Kong Island'),
(290,2,'Central Andros'),
(3996,2,'Central Banat'),
(1080,2,'Central Division'),
(291,2,'Central Eleuthera'),
(4023,2,'Central Equatoria'),
(1281,2,'Central Greece'),
(1282,2,'Central Macedonia'),
(1272,2,'Central Region'),
(1238,2,'Central River'),
(3268,2,'Centrale'),
(593,2,'Centre'),
(1380,2,'Centre'),
(3528,2,'Ceredigion'),
(3689,2,'Cerro Largo'),
(731,2,'Cesar'),
(4071,2,'Cēsu novads'),
(4069,2,'Cesvaines novads'),
(3978,2,'Cetinje'),
(2985,2,'Ceuta'),
(3194,2,'Chachoengsao'),
(158,2,'Chaco'),
(1762,2,'Chagang-do'),
(3289,2,'Chaguanas'),
(1553,2,'Chahar Mahaal and Bakhtiari'),
(3195,2,'Chai Nat'),
(3196,2,'Chaiyaphum'),
(1029,2,'Chalatenango'),
(1805,2,'Champasak'),
(1480,2,'Chandigarh'),
(3135,2,'Chang-hua'),
(3197,2,'Chanthaburi'),
(2228,2,'Chaouen'),
(1129,2,'Charente'),
(1130,2,'Charente Maritime'),
(660,2,'Chari-Baguirmi'),
(2846,2,'Charlotte'),
(1131,2,'Cher'),
(3480,2,'Cherkaska'),
(3481,2,'Chernihivska'),
(3482,2,'Chernivetska'),
(3529,2,'Cheshire'),
(4341,2,'Chhattisgarh'),
(3154,2,'Chi-lung'),
(3136,2,'Chia-i'),
(3153,2,'Chia-i city'),
(3198,2,'Chiang Mai'),
(3199,2,'Chiang Rai'),
(2149,2,'Chiapas'),
(1660,2,'Chiba'),
(2865,2,'Chiesanuova'),
(3866,2,'Chieti'),
(2150,2,'Chihuahua'),
(1946,2,'Chikwawa'),
(1306,2,'Chimaltenango'),
(983,2,'Chimborazo'),
(2491,2,'Chimbu'),
(2281,2,'Chin State'),
(2367,2,'Chinandega'),
(1307,2,'Chiquimula'),
(1947,2,'Chiradzulu'),
(2480,2,'Chiriqui'),
(2182,2,'Chisinau'),
(1948,2,'Chitipa'),
(321,2,'Chittagong'),
(82,2,'Chlef'),
(732,2,'Choco'),
(2837,2,'Choiseul'),
(2934,2,'Choiseul'),
(1393,2,'Choluteca'),
(3200,2,'Chon Buri'),
(686,2,'Chongqing'),
(2368,2,'Chontales'),
(326,2,'Christ Church'),
(2821,2,'Christ Church Nichola Town'),
(1795,2,'Chu'),
(159,2,'Chubut'),
(384,2,'Chukha'),
(3201,2,'Chumphon'),
(4246,2,'Chungcheongbuk-do'),
(4247,2,'Chungcheongnam-do'),
(404,2,'Chuquisaca'),
(2177,2,'Chuuk'),
(555,2,'Cibitoke'),
(4072,2,'Ciblas novads'),
(869,2,'Ciego de Avila'),
(870,2,'Cienfuegos'),
(2870,2,'Citta di San Marino'),
(292,2,'City of Freeport'),
(162,2,'Ciudad Autónoma de Buenos Aires'),
(871,2,'Ciudad de La Habana'),
(2986,2,'Ciudad Real'),
(3530,2,'Clackmannanshire'),
(1588,2,'Clare'),
(1643,2,'Clarendon Parish'),
(1922,2,'Clervaux'),
(2692,2,'Cluj'),
(2151,2,'Coahuila de Zaragoza'),
(1734,2,'Coast'),
(405,2,'Cochabamba'),
(2481,2,'Cocle'),
(2655,2,'Coimbra'),
(3733,2,'Cojedes'),
(2152,2,'Colima'),
(364,2,'Collines'),
(1394,2,'Colon'),
(2482,2,'Colon'),
(3690,2,'Colonia'),
(3625,2,'Colorado'),
(1395,2,'Comayagua'),
(3061,2,'Commewijne'),
(3867,2,'Como'),
(4440,2,'Como, Campione d’Italia and terretory Lake Lugano'),
(513,2,'Comoe'),
(2577,2,'Compostela'),
(1326,2,'Conakry'),
(2518,2,'Concepcion'),
(3626,2,'Connecticut'),
(2693,2,'Constanța'),
(83,2,'Constantine'),
(3531,2,'Conwy'),
(1396,2,'Copan'),
(3824,2,'Copperbelt'),
(676,2,'Coquimbo'),
(2519,2,'Cordillera'),
(160,2,'Cordoba'),
(733,2,'Cordoba'),
(1589,2,'Cork'),
(3532,2,'Cornwall'),
(2347,2,'Coromandel'),
(3062,2,'Coronie'),
(356,2,'Corozal'),
(1132,2,'Corr&egrave;ze'),
(161,2,'Corrientes'),
(1133,2,'Corse du Sud'),
(1397,2,'Cortes'),
(3338,2,'Çorum'),
(3868,2,'Cosenza'),
(984,2,'Cotopaxi'),
(3949,2,'County Antrim'),
(3950,2,'County Armagh'),
(3951,2,'County Down'),
(3952,2,'County Fermanagh'),
(3953,2,'County Londonderry'),
(3954,2,'County Tyrone'),
(3276,2,'Couva/Tabaquite/Talparo'),
(970,2,'Cova Lima'),
(2694,2,'Covasna'),
(1330,2,'Coyah'),
(632,2,'Creek'),
(3869,2,'Cremona'),
(1283,2,'Crete'),
(1137,2,'Creuse'),
(293,2,'Crooked Island'),
(2397,2,'Cross River'),
(3870,2,'Crotone'),
(4451,2,'Csongrád-Csanád'),
(133,2,'Cuando-Cubango'),
(134,2,'Cuanza Norte'),
(135,2,'Cuanza Sul'),
(2988,2,'Cuenca'),
(2153,2,'Cuidad de Mexico'),
(224,2,'Culfa'),
(3955,2,'Cumbria'),
(734,2,'Cundinamarca'),
(136,2,'Cunene'),
(3871,2,'Cuneo'),
(2130,2,'Curepipe'),
(1030,2,'Cuscatlan'),
(2534,2,'Cusco'),
(758,2,'Cuvette'),
(759,2,'Cuvette-Ouest'),
(1370,2,'Cuyuni-Mazaruni'),
(2811,2,'Cyangugu'),
(3767,2,'Da Nang'),
(807,2,'Dabakala'),
(1331,2,'Dabola'),
(808,2,'Dabou'),
(1481,2,'Dadra and Nagar Haveli and Davan and Diu'),
(4241,2,'Daegu-gwangyeoksi'),
(4242,2,'Daejeon-gwangyeoksi'),
(385,2,'Dagana'),
(4074,2,'Dagdas novads'),
(1582,2,'Dahuk'),
(938,2,'Dajabon'),
(3765,2,'Dak Lak'),
(3766,2,'Dak Nong'),
(2887,2,'Dakar'),
(2119,2,'Dakhlet Nouadhibou'),
(1332,2,'Dalaba'),
(3075,2,'Dalarna'),
(809,2,'Daloa'),
(2695,2,'Dâmbovița'),
(810,2,'Danane'),
(472,2,'Danger Island'),
(3979,2,'Danilovgrad'),
(811,2,'Daoukro'),
(3164,2,'Dar es Salaam'),
(3126,2,'Dara'),
(2198,2,'Darhan uul'),
(2483,2,'Darien'),
(1887,2,'Darnah'),
(3398,2,'Dashhowuz Welayaty'),
(225,2,'Daskasan'),
(4075,2,'Daugavpils'),
(4076,2,'Daugavpils novads'),
(2838,2,'Dauphin'),
(226,2,'Davaci'),
(2578,2,'Davao del Norte'),
(2579,2,'Davao del Sur'),
(2580,2,'Davao Oriental'),
(3127,2,'Dayr az Zawr'),
(1949,2,'Dedza'),
(3627,2,'Delaware'),
(1483,2,'Delhi'),
(3402,2,'Dellis Cay'),
(2398,2,'Delta'),
(3734,2,'Delta Amacuro'),
(35,2,'Delvine'),
(1371,2,'Demerara-Mahaica'),
(3533,2,'Denbighshire'),
(2308,2,'Denigomodu'),
(3339,2,'Denizli'),
(2839,2,'Dennery'),
(3735,2,'Dependencias Federales'),
(3534,2,'Derbyshire'),
(1193,2,'Deux S&egrave;vres'),
(36,2,'Devoll'),
(3535,2,'Devon'),
(372,2,'Devonshire'),
(322,2,'Dhaka'),
(3794,2,'Dhamar'),
(2317,2,'Dhawalagiri'),
(1574,2,'Dhi Qar'),
(37,2,'Diber'),
(474,2,'Diego Garcia'),
(3277,2,'Diego Martin'),
(1921,2,'Diekirch'),
(3768,2,'Dien Bien'),
(2381,2,'Diffa'),
(920,2,'Dikhil'),
(971,2,'Dili'),
(3128,2,'Dimashq'),
(812,2,'Dimbokro'),
(2021,2,'Dingli'),
(1333,2,'Dinguiraye'),
(2888,2,'Diourbel'),
(1079,2,'Dire Dawa'),
(715,2,'Direction Island'),
(3628,2,'District of Columbia'),
(3736,2,'Distrito Capital'),
(446,2,'Distrito Federal'),
(934,2,'Distrito Nacional'),
(813,2,'Divo'),
(1570,2,'Diyala'),
(3340,2,'Diyarbakır'),
(84,2,'Djelfa'),
(921,2,'Djibouti'),
(3484,2,'Dnipropetrovska'),
(4078,2,'Dobeles novads'),
(424,2,'Doboj'),
(481,2,'Dobrich'),
(3165,2,'Dodoma'),
(2696,2,'Dolj'),
(2631,2,'Dolnoslaskie'),
(2866,2,'Domagnano'),
(1590,2,'Donegal'),
(3485,2,'Donetska'),
(3769,2,'Dong Nai'),
(3770,2,'Dong Thap'),
(365,2,'Donga'),
(1138,2,'Dordogne'),
(2210,2,'Dornod'),
(2211,2,'Dornogov'),
(3536,2,'Dorset'),
(2382,2,'Dosso'),
(1139,2,'Doubs'),
(1950,2,'Dowa'),
(1140,2,'Dr&ocirc;me'),
(2329,2,'Drenthe'),
(939,2,'Duarte'),
(3510,2,'Dubai'),
(1591,2,'Dublin'),
(1334,2,'Dubreka'),
(849,2,'Dubrovačko-neretvanska'),
(814,2,'Duekoue'),
(3537,2,'Dumfries and Galloway'),
(1020,2,'Dumyat'),
(4079,2,'Dundagas novads'),
(3538,2,'Dundee'),
(2209,2,'DundgovL'),
(2154,2,'Durango'),
(3691,2,'Durazno'),
(4081,2,'Durbes novads'),
(3539,2,'Durham'),
(38,2,'Durres'),
(3341,2,'Düzce'),
(2208,2,'Dzavhan'),
(471,2,'Eagle Islands'),
(594,2,'East (Est)'),
(3540,2,'East Ayrshire'),
(1545,2,'East Azarbaijan'),
(1372,2,'East Berbice-Corentyne'),
(3410,2,'East Caicos'),
(3541,2,'East Dunbartonshire'),
(294,2,'East Grand Bahama'),
(3542,2,'East Lothian'),
(1284,2,'East Macedonia and Thrace'),
(2493,2,'East New Britain'),
(3543,2,'East Renfrewshire'),
(3544,2,'East Riding of Yorkshire'),
(2494,2,'East Sepik'),
(3545,2,'East Sussex'),
(117,2,'Eastern'),
(633,2,'Eastern'),
(1735,2,'Eastern'),
(2921,2,'Eastern'),
(3023,2,'Eastern'),
(3825,2,'Eastern'),
(2961,2,'Eastern Cape'),
(1082,2,'Eastern Division'),
(4024,2,'Eastern Equatoria'),
(2492,2,'Eastern Highlands'),
(1411,2,'Eastern Hong Kong Island'),
(1273,2,'Eastern Region'),
(2581,2,'Eastern Samar'),
(2091,2,'Ebon'),
(2399,2,'Ebonyi'),
(1927,2,'Echternach'),
(3546,2,'Edinburgh'),
(2185,2,'Edinet'),
(3342,2,'Edirne'),
(2400,2,'Edo'),
(473,2,'Egmont Islands'),
(1661,2,'Ehime'),
(1614,2,'Eilat and Arava'),
(2401,2,'Ekiti'),
(85,2,'El Bayadh'),
(2229,2,'El Jadida'),
(2230,2,'El Kelaa des Sraghna'),
(985,2,'El Oro'),
(86,2,'El Oued'),
(1398,2,'El Paraiso'),
(1308,2,'El Peten'),
(1309,2,'El Progreso'),
(1310,2,'El Quiche'),
(941,2,'El Seybo'),
(87,2,'El Tarf'),
(3343,2,'Elazığ'),
(39,2,'Elbasan'),
(940,2,'Elias Pina'),
(124,2,'Encamp'),
(2092,2,'Enewetak'),
(2495,2,'Enga'),
(4082,2,'Engures novads'),
(3872,2,'Enna'),
(163,2,'Entre Rios'),
(2402,2,'Enugu'),
(1285,2,'Epirus'),
(3814,2,'Equateur'),
(2231,2,'Er Rachidia'),
(4083,2,'Ērgļu novads'),
(2093,2,'Erikub'),
(972,2,'Ermera'),
(2289,2,'Erongo'),
(3344,2,'Erzincan'),
(3345,2,'Erzurum'),
(2262,2,'Es Smara'),
(125,2,'Escaldes-Engordany'),
(1931,2,'Esch-sur-Alzette'),
(1904,2,'Eschen'),
(1311,2,'Escuintla'),
(1561,2,'Esfahan'),
(3346,2,'Eskişehir'),
(986,2,'Esmeraldas'),
(942,2,'Espaillat'),
(447,2,'Espírito Santo'),
(2232,2,'Essaouira'),
(1373,2,'Essequibo Islands-West Demerara'),
(3547,2,'Essex'),
(1205,2,'Essonne'),
(2369,2,'Esteli'),
(1220,2,'Estuaire'),
(1086,2,'Etelä-Suomen lääni'),
(1141,2,'Eure'),
(1142,2,'Eure et Loir'),
(2309,2,'Ewa'),
(595,2,'Extreme North (Extreme-Nord)'),
(295,2,'Exuma'),
(2855,2,'Fa\'asaleleaga'),
(1992,2,'Faadhippolhu'),
(2867,2,'Faetano'),
(3271,2,'Fakaofo'),
(3737,2,'Falcon'),
(3548,2,'Falkirk'),
(883,2,'Famagusta'),
(6,2,'Farah'),
(1335,2,'Faranah'),
(3708,2,'Farg\'ona'),
(2657,2,'Faro'),
(906,2,'Faroe Islands'),
(1556,2,'Fars'),
(7,2,'Faryab'),
(2889,2,'Fatick'),
(2458,2,'Federally Administered Tribal Areas'),
(3629,2,'Federated States Of Micronesia'),
(4452,2,'Fejér'),
(1996,2,'Felidhe Atoll'),
(815,2,'Ferkessedougou'),
(4237,2,'Fermo'),
(3873,2,'Ferrara'),
(2233,2,'Fes'),
(2022,2,'Fgura'),
(1940,2,'Fianarantsoa'),
(41,2,'Fier'),
(3549,2,'Fife'),
(2234,2,'Figuig'),
(1143,2,'Finist&egrave;re'),
(2432,2,'Finnmark'),
(2349,2,'Fiordland'),
(2868,2,'Fiorentino'),
(3874,2,'Firenze'),
(2138,2,'Flacq'),
(1388,2,'Flat Island'),
(2330,2,'Flevoland'),
(3550,2,'Flintshire'),
(3692,2,'Flores'),
(2023,2,'Floriana'),
(3630,2,'Florida'),
(3693,2,'Florida'),
(428,2,'Foca'),
(3875,2,'Foggia'),
(2069,2,'Fontana'),
(2192,2,'Fontvieille'),
(1336,2,'Forecariah'),
(3876,2,'Forli-Cesena'),
(164,2,'Formosa'),
(1399,2,'Francisco Morazan'),
(2962,2,'Free State'),
(3403,2,'French Cay'),
(1337,2,'Fria'),
(3101,2,'Fribourg'),
(2331,2,'Friesland'),
(3877,2,'Frosinone'),
(2004,2,'Fua Mulaku'),
(687,2,'Fujian'),
(1662,2,'Fukui'),
(1663,2,'Fukuoka'),
(1664,2,'Fukushima'),
(3418,2,'Funafuti'),
(227,2,'Fuzuli'),
(3295,2,'Gabes'),
(482,2,'Gabrovo'),
(1365,2,'Gabu Region'),
(229,2,'Gadabay'),
(3296,2,'Gafsa'),
(2856,2,'Gaga\'emauga'),
(2857,2,'Gagaifomauga'),
(2181,2,'Gagauzia'),
(816,2,'Gagnoa'),
(987,2,'Gal&aacute;pagos'),
(2697,2,'Galați'),
(2948,2,'Galguduud'),
(1615,2,'Galil'),
(1592,2,'Galway'),
(1072,2,'Gambela'),
(1908,2,'Gamprin'),
(228,2,'Ganca'),
(2318,2,'Gandaki'),
(4248,2,'Gangwon-do'),
(688,2,'Gansu'),
(514,2,'Ganzourgou'),
(2006,2,'Gao'),
(1338,2,'Gaoual'),
(1144,2,'Gard'),
(2026,2,'Gargur'),
(4084,2,'Garkalnes novads'),
(386,2,'Gasa'),
(1053,2,'Gash-Barka (Barentu)'),
(2963,2,'Gauteng'),
(3076,2,'Gävleborg'),
(2027,2,'Gaxaq'),
(2264,2,'Gaza'),
(3347,2,'Gaziantep'),
(2949,2,'Gedo'),
(183,2,'Geghark\'unik\''),
(2332,2,'Gelderland'),
(3102,2,'Gen&egrave;ve'),
(3878,2,'Genova'),
(3631,2,'Georgia'),
(1146,2,'Gers'),
(1888,2,'Ghadamis'),
(2070,2,'Ghajnsielem'),
(431,2,'Ghanzi'),
(2071,2,'Gharb'),
(3045,2,'Gharb al Istiwa\'iyah'),
(3046,2,'Gharb Bahr al Ghazal'),
(3047,2,'Gharb Darfur'),
(3048,2,'Gharb Kurdufan'),
(88,2,'Ghardaia'),
(1889,2,'Gharyan'),
(2072,2,'Ghasri'),
(8,2,'Ghazni'),
(9,2,'Ghowr'),
(3771,2,'Gia Lai'),
(1665,2,'Gifu'),
(2812,2,'Gikongoro'),
(1542,2,'Gilan'),
(3348,2,'Giresun'),
(2989,2,'Girona'),
(1147,2,'Gironde'),
(2348,2,'Gisborne'),
(2813,2,'Gisenyi'),
(2814,2,'Gitarama'),
(556,2,'Gitega'),
(2698,2,'Giurgiu'),
(42,2,'Gjirokaster'),
(2909,2,'Glacis'),
(3103,2,'Glarus'),
(3551,2,'Glasgow'),
(3552,2,'Gloucestershire'),
(515,2,'Gnagna'),
(1484,2,'Goa'),
(448,2,'Goiás'),
(1564,2,'Golestan'),
(2403,2,'Gombe'),
(230,2,'Goranboy'),
(3964,2,'Gorenjska'),
(2120,2,'Gorgol'),
(3966,2,'Goriška'),
(3879,2,'Gorizia'),
(2699,2,'Gorj'),
(3160,2,'Gorno-Badakhstan'),
(1512,2,'Gorontalo'),
(3077,2,'Gotland'),
(516,2,'Gourma'),
(2213,2,'Govi-Altay'),
(2212,2,'Govi-Sumber'),
(231,2,'Goycay'),
(1400,2,'Gracias a Dios'),
(848,2,'Grad Zagreb'),
(43,2,'Gramsh'),
(2370,2,'Granada'),
(2990,2,'Granada'),
(1864,2,'Grand Bassa'),
(1865,2,'Grand Cape Mount'),
(296,2,'Grand Cay'),
(1866,2,'Grand Gedeh'),
(1867,2,'Grand Kru'),
(2139,2,'Grand Port'),
(3408,2,'Grand Turk'),
(817,2,'Grand-Bassam'),
(818,2,'Grand-Lahou'),
(2910,2,'Grand\' Anse (on Mahe)'),
(2911,2,'Grand\' Anse (on Praslin)'),
(1381,2,'Grand\'Anse'),
(753,2,'Grande Comore'),
(872,2,'Granma'),
(3104,2,'Graubünden'),
(1274,2,'Greater Accra Region'),
(3553,2,'Greater London'),
(3554,2,'Greater Manchester'),
(2847,2,'Grenadines'),
(1926,2,'Grevenmacher'),
(4086,2,'Grobiņas novads'),
(2333,2,'Groningen'),
(2840,2,'Gros-Islet'),
(3880,2,'Grosseto'),
(2991,2,'Guadalajara'),
(2935,2,'Guadalcanal'),
(735,2,'Guainia'),
(2520,2,'Guaira'),
(736,2,'Guajira'),
(3632,2,'Guam'),
(784,2,'Guanacaste'),
(2155,2,'Guanajuato'),
(689,2,'Guangdong'),
(690,2,'Guangxi'),
(873,2,'Guantanamo'),
(2658,2,'Guarda'),
(3738,2,'Guarico'),
(1312,2,'Guatemala'),
(737,2,'Guaviare'),
(988,2,'Guayas'),
(2024,2,'Gudja'),
(1339,2,'Gueckedou'),
(89,2,'Guelma'),
(2235,2,'Guelmim'),
(661,2,'Guera'),
(2156,2,'Guerrero'),
(2121,2,'Guidimaka'),
(819,2,'Guiglo'),
(2582,2,'Guimaras'),
(2992,2,'Guip&uacute;zcoa'),
(691,2,'Guizhou'),
(1485,2,'Gujarat'),
(4088,2,'Gulbenes novads'),
(2496,2,'Gulf'),
(3455,2,'Gulu'),
(1666,2,'Gumma'),
(3349,2,'Gümüşhane'),
(1245,2,'Guria'),
(4243,2,'Gwangju-gwangyeoksi'),
(3555,2,'Gwynedd'),
(4249,2,'Gyeonggi-do'),
(4250,2,'Gyeongsangbuk-do'),
(4251,2,'Gyeongsangnam-do'),
(4453,2,'Győr-Moson-Sopron'),
(2025,2,'Gzira'),
(1148,2,'H&eacute;rault'),
(3772,2,'Ha Giang'),
(3775,2,'Ha Nam'),
(3776,2,'Ha Noi'),
(3777,2,'Ha Tay'),
(3778,2,'Ha Tinh'),
(3273,2,'Ha\'apai'),
(2882,2,'Ha\'il'),
(387,2,'Haa'),
(232,2,'Haciqabul'),
(2001,2,'Hadhdhunmathi'),
(3795,2,'Hadramawt'),
(3773,2,'Hai Duong'),
(3774,2,'Hai Phong'),
(1616,2,'Haifa'),
(692,2,'Hainan'),
(346,2,'Hainaut'),
(4454,2,'Hajdú-Bihar'),
(3796,2,'Hajjah'),
(3350,2,'Hakkari'),
(3129,2,'Halab'),
(3078,2,'Halland'),
(1548,2,'Hamadan'),
(3130,2,'Hamah'),
(1259,2,'Hamburg'),
(1763,2,'Hamgyong-bukto'),
(1764,2,'Hamgyong-namdo'),
(374,2,'Hamilton'),
(373,2,'Hamilton City'),
(3556,2,'Hampshire'),
(2028,2,'Hamrun'),
(1644,2,'Hanover Parish'),
(3833,2,'Harare'),
(297,2,'Harbour Island'),
(2290,2,'Hardap'),
(2700,2,'Harghita'),
(1073,2,'Hariai'),
(1054,2,'Harjumaa (Tallinn)'),
(1486,2,'Haryana'),
(44,2,'Has'),
(483,2,'Haskovo'),
(3351,2,'Hatay'),
(943,2,'Hato Mayor'),
(2466,2,'Hatohobei'),
(3781,2,'Hau Giang'),
(1182,2,'Haut Rhin'),
(643,2,'Haut-Mbomou'),
(1221,2,'Haut-Ogooue'),
(1134,2,'Haute Corse'),
(1145,2,'Haute Garonne'),
(1157,2,'Haute Loire'),
(1166,2,'Haute Marne'),
(1184,2,'Haute Sa&ocirc;ne'),
(1188,2,'Haute Savoie'),
(1201,2,'Haute Vienne'),
(642,2,'Haute-Kotto'),
(1179,2,'Hautes Pyr&eacute;n&eacute;es'),
(1118,2,'Hautes-Alpes'),
(1206,2,'Hauts de Seine'),
(3633,2,'Hawaii'),
(1792,2,'Hawalli'),
(2350,2,'Hawke\'s Bay'),
(1391,2,'Heard Island'),
(693,2,'Hebei'),
(2433,2,'Hedmark'),
(694,2,'Heilongjiang'),
(10,2,'Helmand'),
(695,2,'Henan'),
(2199,2,'Hentiy'),
(11,2,'Herat'),
(3980,2,'Herceg-Novi'),
(419,2,'Hercegovacko-neretvanski Kanton'),
(785,2,'Heredia'),
(3557,2,'Herefordshire'),
(2484,2,'Herrera'),
(3558,2,'Hertfordshire'),
(1260,2,'Hessen'),
(4455,2,'Heves'),
(3070,2,'Hhohho'),
(2157,2,'Hidalgo'),
(3559,2,'Highlands'),
(2950,2,'Hiiraan'),
(1055,2,'Hiiumaa (Kardla)'),
(1487,2,'Himachal Pradesh'),
(3131,2,'Hims'),
(1667,2,'Hiroshima'),
(3780,2,'Ho Chi Minh City'),
(3779,2,'Hoa Binh'),
(2122,2,'Hodh Ech Chargui'),
(2123,2,'Hodh El Gharbi'),
(1468,2,'Hofuoborgarsvaeoi'),
(3467,2,'Hoima'),
(1668,2,'Hokkaido'),
(874,2,'Holguin'),
(716,2,'Home Island'),
(338,2,'Homyel\'skaya (Homyel\')'),
(696,2,'Hong Kong'),
(2936,2,'Honiara'),
(298,2,'Hope Town'),
(339,2,'Horad Minsk'),
(2434,2,'Hordaland'),
(1557,2,'Hormozgan'),
(717,2,'Horsburgh Island'),
(1806,2,'Houaphan'),
(517,2,'Houet'),
(2201,2,'Hovd'),
(907,2,'Hovedstaden'),
(2200,2,'Hovsgol'),
(3679,2,'Howland Island'),
(340,2,'Hrodzyenskaya (Hrodna)'),
(3137,2,'Hsin-chu'),
(3155,2,'Hsin-chu'),
(3138,2,'Hua-lien'),
(137,2,'Huambo'),
(2535,2,'Huancavelica'),
(2536,2,'Huanuco'),
(697,2,'Hubei'),
(1313,2,'Huehuetenango'),
(2993,2,'Huelva'),
(2994,2,'Huesca'),
(138,2,'Huila'),
(738,2,'Huila'),
(698,2,'Hunan'),
(2701,2,'Hunedoara'),
(3782,2,'Hung Yen'),
(2003,2,'Huvadhu Atoll Dhekunu'),
(2002,2,'Huvadhu Atoll Uthuru'),
(1765,2,'Hwanghae-bukto'),
(1766,2,'Hwanghae-namdo'),
(1669,2,'Hyogo'),
(3139,2,'I-lan'),
(2702,2,'Ialomița'),
(2703,2,'Iași'),
(1670,2,'Ibaraki'),
(3798,2,'Ibb'),
(2537,2,'Ica'),
(1056,2,'Ida-Virumaa (Johvi)'),
(3634,2,'Idaho'),
(3132,2,'Idlib'),
(4089,2,'Iecavas novads'),
(2236,2,'Ifrane'),
(2583,2,'Ifugao'),
(3439,2,'Iganga'),
(3352,2,'Iğdır'),
(2310,2,'Ijuw'),
(2029,2,'Iklin'),
(4091,2,'Ikšķiles novads'),
(1550,2,'Ilam'),
(1217,2,'Ile Amsterdam'),
(1218,2,'Ile Saint-Paul'),
(1215,2,'Iles Crozet'),
(1213,2,'Iles du Vent'),
(1216,2,'Iles Kerguelen'),
(2341,2,'Iles Loyaute'),
(1214,2,'Iles Sous-le-Vent'),
(2704,2,'Ilfov'),
(1149,2,'Ille et Vilaine'),
(3635,2,'Illinois'),
(90,2,'Illizi'),
(2584,2,'Ilocos Norte'),
(2585,2,'Ilocos Sur'),
(2586,2,'Iloilo'),
(4093,2,'Ilūkstes novads'),
(989,2,'Imbabura'),
(1246,2,'Imereti'),
(233,2,'Imisli'),
(2404,2,'Imo'),
(3881,2,'Imperia'),
(299,2,'Inagua'),
(4244,2,'Incheon-gwangyeoksi'),
(2124,2,'Inchiri'),
(4094,2,'Inčukalna novads'),
(944,2,'Independencia'),
(3636,2,'Indiana'),
(1150,2,'Indre'),
(1151,2,'Indre et Loire'),
(2265,2,'Inhambane'),
(699,2,'Inner Mongolia'),
(1401,2,'Intibuca'),
(3560,2,'Inverclyde'),
(518,2,'Ioba'),
(1286,2,'Ionian Islands'),
(3637,2,'Iowa'),
(1712,2,'Irbid'),
(3166,2,'Iringa'),
(1152,2,'Is&eacute;re'),
(2937,2,'Isabel'),
(2587,2,'Isabela'),
(3882,2,'Isernia'),
(1671,2,'Ishikawa'),
(2030,2,'Isla'),
(875,2,'Isla de la Juventud'),
(2459,2,'Islamabad Capital Territory'),
(1419,2,'Islands New Territories'),
(1402,2,'Islas de la Bahia (Bay Islands)'),
(3561,2,'Isle of Wight'),
(234,2,'Ismayilli'),
(3353,2,'Isparta'),
(820,2,'Issia'),
(3354,2,'İstanbul'),
(850,2,'Istarska'),
(4467,2,'Istočen'),
(1087,2,'Itä-Suomen lääni'),
(2521,2,'Itapua'),
(3486,2,'Ivano-Frankivska'),
(1672,2,'Iwate'),
(1314,2,'Izabal'),
(3355,2,'İzmir'),
(2995,2,'Ja&eacute;n'),
(2094,2,'Jabat'),
(4017,2,'Jablanica'),
(821,2,'Jacqueville'),
(1513,2,'Jakarta'),
(1796,2,'Jalal-Abad'),
(1315,2,'Jalapa'),
(2158,2,'Jalisco'),
(2095,2,'Jaluit'),
(1514,2,'Jambi'),
(1488,2,'Jammu and Kashmir'),
(3079,2,'Jämtland'),
(2319,2,'Janakpur'),
(1232,2,'Janjangbure'),
(3049,2,'Janub Darfur'),
(3050,2,'Janub Kurdufan'),
(1021,2,'Janub Sina\''),
(1713,2,'Jarash'),
(2675,2,'Jarayan al Batinah'),
(1057,2,'Jarvamaa (Paide)'),
(3680,2,'Jarvis Island'),
(4456,2,'Jász-Nagykun-Szolnok'),
(4096,2,'Jaunjelgavas novads'),
(4097,2,'Jaunpiebalgas novads'),
(4098,2,'Jaunpils novads'),
(1515,2,'Jawa Barat'),
(1516,2,'Jawa Tengah'),
(1517,2,'Jawa Timur'),
(1617,2,'Jehuda Mountains'),
(4254,2,'Jeju-teukbyeoljachido'),
(4101,2,'Jēkabpils'),
(4102,2,'Jēkabpils novads'),
(4099,2,'Jelgava'),
(4100,2,'Jelgavas novads'),
(2096,2,'Jemo'),
(3297,2,'Jendouba'),
(4252,2,'Jeollabuk-do'),
(4253,2,'Jeollanam-do'),
(1618,2,'Jerusalem'),
(4443,2,'Jetisu'),
(700,2,'Jiangsu'),
(701,2,'Jiangxi'),
(2405,2,'Jigawa'),
(890,2,'Jihočeský'),
(891,2,'Jihomoravský'),
(91,2,'Jijel'),
(702,2,'Jilin'),
(3440,2,'Jinja'),
(2371,2,'Jinotega'),
(2883,2,'Jizan'),
(3709,2,'Jizzax'),
(1058,2,'Jogevamaa (Jogeva)'),
(3681,2,'Johnston Atoll'),
(1971,2,'Johor'),
(4025,2,'Jonglei'),
(3080,2,'Jönköping'),
(12,2,'Jowzjan'),
(2951,2,'Jubbada Dhexe'),
(2952,2,'Jubbada Hoose'),
(4469,2,'Jugoistočen'),
(3962,2,'Jugovzhodna Slovenija'),
(4468,2,'Jugozapaden'),
(165,2,'Jujuy'),
(2538,2,'Junin'),
(3051,2,'Junqali'),
(1153,2,'Jura'),
(3105,2,'Jura'),
(4103,2,'Jūrmala'),
(1316,2,'Jutiapa'),
(3468,2,'Kabale'),
(3469,2,'Kabarole'),
(3441,2,'Kaberamaido'),
(13,2,'Kabul'),
(2282,2,'Kachin State'),
(519,2,'Kadiogo'),
(2406,2,'Kaduna'),
(1022,2,'Kafr ash Shaykh'),
(1673,2,'Kagawa'),
(3167,2,'Kagera'),
(1674,2,'Kagoshima'),
(3356,2,'Kahramanmaraş'),
(3298,2,'Kairouan'),
(1247,2,'Kakheti'),
(3424,2,'Kalangala'),
(3202,2,'Kalasin'),
(235,2,'Kalbacar'),
(1518,2,'Kalimantan Barat'),
(1519,2,'Kalimantan Selatan'),
(1520,2,'Kalimantan Tengah'),
(1521,2,'Kalimantan Timur'),
(1511,2,'Kalimantan Utara'),
(2588,2,'Kalinga'),
(2031,2,'Kalkara'),
(3081,2,'Kalmar'),
(3425,2,'Kampala'),
(3203,2,'Kamphaeng Phet'),
(573,2,'Kampong Cham'),
(574,2,'Kampong Chhnang'),
(576,2,'Kampong Som'),
(575,2,'Kampong Speu'),
(577,2,'Kampong Thom'),
(578,2,'Kampot'),
(3442,2,'Kamuli'),
(3470,2,'Kamwenge'),
(1675,2,'Kanagawa'),
(3204,2,'Kanchanaburi'),
(14,2,'Kandahar'),
(579,2,'Kandal'),
(4106,2,'Kandavas novads'),
(662,2,'Kanem'),
(1767,2,'Kangwon-do'),
(1233,2,'Kanifeng'),
(1340,2,'Kankan'),
(2407,2,'Kano'),
(3638,2,'Kansas'),
(1748,2,'Kanton'),
(421,2,'Kanton Sarajevo'),
(3471,2,'Kanungu'),
(3158,2,'Kao-hsiung city'),
(3140,2,'Kao-hsiung county'),
(580,2,'Kaoh Kong'),
(2890,2,'Kaolack'),
(3443,2,'Kapchorwa'),
(15,2,'Kapisa'),
(3265,2,'Kara'),
(3357,2,'Karabük'),
(3358,2,'Karaman'),
(2291,2,'Karas'),
(484,2,'Kardjali'),
(851,2,'Karlovačka'),
(892,2,'Karlovarský'),
(2320,2,'Karnali'),
(1489,2,'Karnataka'),
(200,2,'Kärnten'),
(1951,2,'Karonga'),
(3359,2,'Kars'),
(4108,2,'Kārsavas novads'),
(557,2,'Karuzi'),
(3818,2,'Kasai-Occidental'),
(3816,2,'Kasai-Oriental'),
(3472,2,'Kasese'),
(3052,2,'Kassala'),
(3299,2,'Kasserine'),
(3360,2,'Kastamonu'),
(1952,2,'Kasungu'),
(3444,2,'Katakwi'),
(3815,2,'Katanga'),
(822,2,'Katiola'),
(2408,2,'Katsina'),
(1912,2,'Kaunas'),
(45,2,'Kavaje'),
(2292,2,'Kavango'),
(2283,2,'Kayah State'),
(2467,2,'Kayangel'),
(558,2,'Kayanza'),
(2007,2,'Kayes'),
(2284,2,'Kayin State'),
(3361,2,'Kayseri'),
(3426,2,'Kayunga'),
(570,2,'Keb'),
(2409,2,'Kebbi'),
(3300,2,'Kebili'),
(1972,2,'Kedah'),
(3301,2,'Kef'),
(4117,2,'Ķeguma novads'),
(4119,2,'Ķekavas novads'),
(1973,2,'Kelantan'),
(644,2,'Kemo'),
(520,2,'Kenedougou'),
(2237,2,'Kenitra'),
(3562,2,'Kent'),
(3639,2,'Kentucky'),
(1522,2,'Kepulauan Bangka Belitung'),
(4235,2,'Kepulauan Riau'),
(1490,2,'Kerala'),
(2073,2,'Kercem'),
(1234,2,'Kerewan'),
(1559,2,'Kerman'),
(1549,2,'Kermanshah'),
(1341,2,'Kerouane'),
(1593,2,'Kerry'),
(432,2,'Kgalagadi'),
(433,2,'Kgatleng'),
(1807,2,'Khammouan'),
(4224,2,'Kharkivska'),
(3161,2,'Khatlon'),
(2238,2,'Khemisset'),
(92,2,'Khenchela'),
(2239,2,'Khenifra'),
(3487,2,'Khersonska'),
(3488,2,'Khmelnytska'),
(2293,2,'Khomas'),
(3205,2,'Khon Kaen'),
(16,2,'Khost'),
(2240,2,'Khouribga'),
(323,2,'Khulna'),
(1552,2,'Khuzestan'),
(3473,2,'Kibaale'),
(3427,2,'Kiboga'),
(2815,2,'Kibungo'),
(2816,2,'Kibuye'),
(2008,2,'Kidal'),
(2817,2,'Kigali Rurale'),
(2818,2,'Kigali-ville'),
(3168,2,'Kigoma'),
(1594,2,'Kildare'),
(2097,2,'Kili'),
(3169,2,'Kilimanjaro'),
(3362,2,'Kilis'),
(1595,2,'Kilkenny'),
(3141,2,'Kin-men'),
(1342,2,'Kindia'),
(3682,2,'Kingman Reef'),
(1645,2,'Kingston Parish'),
(3817,2,'Kinshasa'),
(1749,2,'Kiritimati'),
(2032,2,'Kirkop'),
(1584,2,'Kirkuk'),
(3489,2,'Kirovohradska'),
(559,2,'Kirundo'),
(3474,2,'Kisoro'),
(1343,2,'Kissidougou'),
(1295,2,'Kitaa'),
(3456,2,'Kitgum'),
(3363,2,'Kırıkkale'),
(3364,2,'Kırklareli'),
(3365,2,'Kırşehir'),
(1913,2,'Klaipeda'),
(3366,2,'Kocaeli'),
(1676,2,'Kochi'),
(2410,2,'Kogi'),
(1554,2,'Kohkiluyeh and Buyer Ahmad'),
(4110,2,'Kokneses novads'),
(3981,2,'Kolašin'),
(2891,2,'Kolda'),
(2000,2,'Kolhumadulu'),
(40,2,'Kolonje'),
(4003,2,'Kolubara'),
(4457,2,'Komárom-Esztergom'),
(521,2,'Komondjari'),
(522,2,'Kompienga'),
(17,2,'Konar'),
(18,2,'Kondoz'),
(3367,2,'Konya'),
(852,2,'Koprivničko-križevačka'),
(48,2,'Korce'),
(823,2,'Korhogo'),
(2468,2,'Koror'),
(3958,2,'Koroška'),
(2321,2,'Kosi'),
(2927,2,'Košický'),
(2178,2,'Kosrae'),
(523,2,'Kossi'),
(184,2,'Kotayk\''),
(3457,2,'Kotido'),
(3982,2,'Kotor'),
(1344,2,'Koubia'),
(366,2,'Kouffo'),
(760,2,'Kouilou'),
(2009,2,'Koulikoro'),
(524,2,'Koulpelogo'),
(1345,2,'Koundara'),
(525,2,'Kouritenga'),
(1346,2,'Kouroussa'),
(526,2,'Kourweogo'),
(1414,2,'Kowloon City Kowloon'),
(3206,2,'Krabi'),
(893,2,'Královehradecký'),
(853,2,'Krapinsko-zagorska'),
(4112,2,'Krāslavas novads'),
(581,2,'Kratie'),
(4113,2,'Krimuldas novads'),
(3082,2,'Kronoberg'),
(49,2,'Kruje'),
(4114,2,'Krustpils novads'),
(1985,2,'Kuala Lumpur'),
(47,2,'Kucove'),
(2632,2,'Kujawsko-Pomorskie'),
(50,2,'Kukes'),
(4116,2,'Kuldīgas novads'),
(1677,2,'Kumamoto'),
(3445,2,'Kumi'),
(2294,2,'Kunene'),
(1235,2,'Kuntaur'),
(46,2,'Kurbin'),
(236,2,'Kurdamir'),
(1547,2,'Kurdistan'),
(1750,2,'Kuria'),
(3368,2,'Kütahya'),
(1248,2,'Kvemo Kartli'),
(1420,2,'Kwai Tsing New Territories'),
(2098,2,'Kwajalein'),
(2411,2,'Kwara'),
(2964,2,'KwaZulu-Natal'),
(434,2,'Kweneng'),
(1415,2,'Kwun Tong Kowloon'),
(3475,2,'Kyenjojo'),
(3490,2,'Kyiv'),
(3491,2,'Kyivska'),
(1678,2,'Kyoto'),
(884,2,'Kyrenia'),
(485,2,'Kyustendil'),
(3883,2,'L&#39;Aquila'),
(945,2,'La Altagracia'),
(2193,2,'La Condamine'),
(2970,2,'La Coru&ntilde;a'),
(2912,2,'La Digue'),
(876,2,'La Habana'),
(1031,2,'La Libertad'),
(2539,2,'La Libertad'),
(126,2,'La Massana'),
(166,2,'La Pampa'),
(406,2,'La Paz'),
(1032,2,'La Paz'),
(1403,2,'La Paz'),
(167,2,'La Rioja'),
(2996,2,'La Rioja'),
(2913,2,'La Riviere Anglaise'),
(946,2,'La Romana'),
(3884,2,'La Spezia'),
(1033,2,'La Union'),
(2592,2,'La Union'),
(947,2,'La Vega'),
(1059,2,'Laane-Virumaa (Rakvere)'),
(1060,2,'Laanemaa (Haapsalu)'),
(2241,2,'Laayoune'),
(1347,2,'Labe'),
(2841,2,'Laborie'),
(1974,2,'Labuan'),
(663,2,'Lac'),
(238,2,'Lacin'),
(4342,2,'Ladakh'),
(2099,2,'Lae'),
(19,2,'Laghman'),
(93,2,'Laghouat'),
(2412,2,'Lagos'),
(2589,2,'Laguna'),
(3800,2,'Lahij'),
(4026,2,'Lakes'),
(824,2,'Lakota'),
(1491,2,'Lakshadweep'),
(2540,2,'Lambayeque'),
(3207,2,'Lampang'),
(3208,2,'Lamphun'),
(1523,2,'Lampung'),
(2590,2,'Lanao del Norte'),
(2591,2,'Lanao del Sur'),
(3563,2,'Lancashire'),
(1154,2,'Landes'),
(237,2,'Lankaran'),
(239,2,'Lankaran'),
(1088,2,'Länsi-Suomen lääni'),
(1596,2,'Laois'),
(1089,2,'Lapin lääni'),
(2186,2,'Lapusna'),
(3739,2,'Lara'),
(2242,2,'Larache'),
(885,2,'Larnaca'),
(2997,2,'Las Palmas'),
(877,2,'Las Tunas'),
(3885,2,'Latina'),
(973,2,'Lautem'),
(3694,2,'Lavalleja'),
(3399,2,'Lebap Welayaty'),
(3886,2,'Lecce'),
(3887,2,'Lecco'),
(3564,2,'Leicestershire'),
(2659,2,'Leiria'),
(1597,2,'Leitrim'),
(761,2,'Lekoumou'),
(1348,2,'Lelouma'),
(1404,2,'Lempira'),
(2372,2,'Leon'),
(2998,2,'Leon'),
(527,2,'Leraba'),
(1854,2,'Leribe'),
(240,2,'Lerik'),
(2593,2,'Leyte'),
(52,2,'Lezhe'),
(388,2,'Lhuntse'),
(703,2,'Liaoning'),
(2100,2,'Lib'),
(894,2,'Liberecký'),
(677,2,'Libertador General Bernardo O\'Higgins'),
(51,2,'Librazhd'),
(854,2,'Ličko-senjska'),
(347,2,'Liège'),
(4121,2,'Lielvārdes novads'),
(3142,2,'Lien-chiang'),
(4122,2,'Liepāja'),
(4126,2,'Līgatnes novads'),
(2033,2,'Lija'),
(2101,2,'Likiep'),
(1953,2,'Likoma'),
(762,2,'Likouala'),
(1954,2,'Lilongwe'),
(2541,2,'Lima'),
(886,2,'Limassol'),
(4124,2,'Limbažu novads'),
(348,2,'Limburg'),
(2334,2,'Limburg'),
(1598,2,'Limerick'),
(786,2,'Limon'),
(2965,2,'Limpopo'),
(3565,2,'Lincolnshire'),
(3170,2,'Lindi'),
(974,2,'Liquica'),
(3458,2,'Lira'),
(2660,2,'Lisboa'),
(3404,2,'Little Water Cay'),
(367,2,'Littoral'),
(596,2,'Littoral'),
(4128,2,'Līvānu novads'),
(3888,2,'Livorno'),
(2999,2,'Lleida'),
(645,2,'Lobaye'),
(3889,2,'Lodi'),
(2633,2,'Lodzkie'),
(3209,2,'Loei'),
(1868,2,'Lofa'),
(664,2,'Logone Occidental'),
(665,2,'Logone Oriental'),
(1155,2,'Loir et Cher'),
(1156,2,'Loire'),
(1158,2,'Loire Atlantique'),
(1159,2,'Loiret'),
(990,2,'Loja'),
(1349,2,'Lola'),
(300,2,'Long Island'),
(1599,2,'Longford'),
(3210,2,'Lop Buri'),
(1551,2,'Lorestan'),
(2542,2,'Loreto'),
(528,2,'Loroum'),
(185,2,'Lorri'),
(678,2,'Los Lagos'),
(991,2,'Los Rios'),
(4223,2,'Los Rios'),
(2485,2,'Los Santos'),
(1160,2,'Lot'),
(1161,2,'Lot et Garonne'),
(1808,2,'Louang Namtha'),
(1809,2,'Louangphabang'),
(2892,2,'Louga'),
(3640,2,'Louisiana'),
(1600,2,'Louth'),
(486,2,'Lovech'),
(1237,2,'Lower River'),
(20,2,'Lowgar'),
(1162,2,'Loz&egrave;re'),
(139,2,'Luanda'),
(3826,2,'Luapula'),
(4130,2,'Lubānas novads'),
(2634,2,'Lubelskie'),
(3071,2,'Lubombo'),
(2635,2,'Lubuskie'),
(3890,2,'Lucca'),
(4132,2,'Ludzas novads'),
(3000,2,'Lugo'),
(3492,2,'Luhanska'),
(2322,2,'Lumbini'),
(140,2,'Lunda Norte'),
(141,2,'Lunda Sul'),
(2034,2,'Luqa'),
(3827,2,'Lusaka'),
(53,2,'Lushnje'),
(3428,2,'Luwero'),
(349,2,'Luxembourg'),
(1929,2,'Luxembourg'),
(3106,2,'Luzern'),
(3493,2,'Lvivska'),
(98,2,'M\'Sila'),
(1714,2,'Ma\'an'),
(3801,2,'Ma\'rib'),
(1991,2,'Maalhosmadulu Dhekunu'),
(1990,2,'Maalhosmadulu Uthuru'),
(704,2,'Macau'),
(1350,2,'Macenta'),
(3891,2,'Macerata'),
(1955,2,'Machinga'),
(4002,2,'Mačva'),
(1715,2,'Madaba'),
(2497,2,'Madang'),
(2661,2,'Madeira'),
(1492,2,'Madhya Pradesh'),
(2676,2,'Madinat ash Shamal'),
(4134,2,'Madonas novads'),
(2543,2,'Madre de Dios'),
(3001,2,'Madrid'),
(2373,2,'Madriz'),
(3211,2,'Mae Hong Son'),
(1855,2,'Mafeteng'),
(679,2,'Magallanes y de la Antartica Chilena'),
(739,2,'Magdalena'),
(2594,2,'Maguindanao'),
(2276,2,'Magway'),
(3212,2,'Maha Sarakham'),
(1374,2,'Mahaica-Berbice'),
(1941,2,'Mahajanga'),
(2323,2,'Mahakali'),
(1493,2,'Maharashtra'),
(3302,2,'Mahdia'),
(341,2,'Mahilyowskaya (Mahilyow)'),
(1751,2,'Maiana'),
(3641,2,'Maine'),
(1163,2,'Maine et Loire'),
(618,2,'Maio'),
(2102,2,'Majuro'),
(560,2,'Makamba'),
(1752,2,'Makin'),
(2938,2,'Makira'),
(2884,2,'Makkah'),
(3002,2,'Malaga'),
(2939,2,'Malaita'),
(3720,2,'Malampa'),
(142,2,'Malange'),
(3369,2,'Malatya'),
(3695,2,'Maldonado'),
(1993,2,'Male Atoll'),
(54,2,'Malesi e Madhe'),
(1351,2,'Mali'),
(55,2,'Mallakaster'),
(2103,2,'Maloelap'),
(2636,2,'Malopolskie'),
(4137,2,'Mālpils novads'),
(1524,2,'Maluku'),
(1525,2,'Maluku Utara'),
(646,2,'Mambere-KadeÔ'),
(1352,2,'Mamou'),
(825,2,'Man'),
(992,2,'Manab&iacute;'),
(2374,2,'Managua'),
(975,2,'Manatuto'),
(2352,2,'Manawatu-Wanganui'),
(1164,2,'Manche'),
(1646,2,'Manchester Parish'),
(2277,2,'Mandalay'),
(1353,2,'Mandiana'),
(781,2,'Mangaia'),
(1724,2,'Mangghystau'),
(1956,2,'Mangochi'),
(301,2,'Mangrove Cay'),
(2266,2,'Manica'),
(3834,2,'Manicaland'),
(3819,2,'Maniema'),
(769,2,'Manihiki'),
(1494,2,'Manipur'),
(3370,2,'Manisa'),
(604,2,'Manitoba'),
(826,2,'Mankono'),
(3303,2,'Manouba'),
(1236,2,'Mansakonko'),
(3892,2,'Mantova'),
(118,2,'Manu\'a'),
(775,2,'Manuae'),
(976,2,'Manufahi'),
(2498,2,'Manus'),
(3171,2,'Manyara'),
(3072,2,'Manzini'),
(2268,2,'Maputo'),
(2267,2,'Maputo (city)'),
(3172,2,'Mara'),
(2383,2,'Maradi'),
(1753,2,'Marakei'),
(2705,2,'Maramureș'),
(449,2,'Maranhão'),
(3371,2,'Mardin'),
(1869,2,'Margibi'),
(948,2,'Maria Trinidad Sanchez'),
(1914,2,'Marijampole'),
(2595,2,'Marinduque'),
(3269,2,'Maritime'),
(1540,2,'Markazi'),
(2351,2,'Marlborough'),
(1165,2,'Marne'),
(3063,2,'Marowijne'),
(2243,2,'Marrakech'),
(2035,2,'Marsa'),
(2036,2,'Marsaskala'),
(2037,2,'Marsaxlokk'),
(3642,2,'Marshall Islands'),
(4138,2,'Mārupes novads'),
(3400,2,'Mary Welayaty'),
(1870,2,'Maryland'),
(3643,2,'Maryland'),
(3429,2,'Masaka'),
(241,2,'Masalli'),
(2375,2,'Masaya'),
(2596,2,'Masbate'),
(94,2,'Mascara'),
(1856,2,'Maseru'),
(3835,2,'Mashonaland Central'),
(3836,2,'Mashonaland East'),
(3837,2,'Mashonaland West'),
(3476,2,'Masindi'),
(2454,2,'Masqat'),
(3893,2,'Massa-Carrara'),
(3644,2,'Massachusetts'),
(3838,2,'Masvingo'),
(56,2,'Mat'),
(3839,2,'Matabeleland North'),
(3840,2,'Matabeleland South'),
(2376,2,'Matagalpa'),
(2893,2,'Matam'),
(878,2,'Matanzas'),
(3894,2,'Matera'),
(450,2,'Mato Grosso'),
(451,2,'Mato Grosso do Sul'),
(1023,2,'Matruh'),
(779,2,'Mauke'),
(680,2,'Maule'),
(1905,2,'Mauren'),
(302,2,'Mayaguana'),
(3278,2,'Mayaro/Rio Claro'),
(1167,2,'Mayenne'),
(1601,2,'Mayo'),
(666,2,'Mayo-Kebbi'),
(1572,2,'Maysan'),
(3446,2,'Mayuge'),
(1563,2,'Mazandaran'),
(2637,2,'Mazowieckie'),
(4136,2,'Mazsalacas novads'),
(827,2,'Mbahiakro'),
(3447,2,'Mbale'),
(3477,2,'Mbarara'),
(3173,2,'Mbeya'),
(647,2,'Mbomou'),
(1389,2,'McDonald Island'),
(1957,2,'Mchinji'),
(2038,2,'Mdina'),
(1602,2,'Meath'),
(2324,2,'Mechi'),
(1261,2,'Mecklenburg-Vorpommern'),
(95,2,'Medea'),
(3304,2,'Medenine'),
(855,2,'Međimurska'),
(1495,2,'Meghalaya'),
(2706,2,'Mehedinți'),
(2104,2,'Mejit'),
(2244,2,'Meknes'),
(1975,2,'Melaka'),
(2469,2,'Melekeok'),
(3003,2,'Melilla'),
(2039,2,'Melliea'),
(168,2,'Mendoza'),
(2311,2,'Meneng'),
(3740,2,'Merida'),
(1932,2,'Mersch'),
(3566,2,'Merseyside'),
(3372,2,'Mersin'),
(4139,2,'Mērsraga novads'),
(3567,2,'Merthyr Tydfil'),
(3896,2,'Messina'),
(740,2,'Meta'),
(1168,2,'Meurthe et Moselle'),
(1169,2,'Meuse'),
(2159,2,'Mexico'),
(2040,2,'Mgarr'),
(3143,2,'Miao-li'),
(3645,2,'Michigan'),
(2160,2,'Michoacan de Ocampo'),
(2842,2,'Micoud'),
(3411,2,'Middle Caicos'),
(634,2,'Midland'),
(3841,2,'Midlands'),
(3568,2,'Midlothian'),
(904,2,'Midtjylland'),
(3683,2,'Midway Atoll'),
(1679,2,'Mie'),
(96,2,'Mila'),
(1989,2,'Miladhunmadulu Dhekunu'),
(1988,2,'Miladhunmadulu Uthuru'),
(3897,2,'Milano'),
(2105,2,'Mili'),
(2499,2,'Milne Bay'),
(452,2,'Minas Gerais'),
(2597,2,'Mindoro Occidental'),
(2598,2,'Mindoro Oriental'),
(242,2,'Mingacevir'),
(3646,2,'Minnesota'),
(342,2,'Minskaya'),
(2648,2,'Miquelon'),
(3741,2,'Miranda'),
(57,2,'Mirdite'),
(2599,2,'Misamis Occidental'),
(2600,2,'Misamis Oriental'),
(169,2,'Misiones'),
(2522,2,'Misiones'),
(1890,2,'Misratah'),
(3647,2,'Mississippi'),
(3648,2,'Missouri'),
(777,2,'Mitiaro'),
(1680,2,'Miyagi'),
(1681,2,'Miyazaki'),
(1496,2,'Mizoram'),
(3898,2,'Modena'),
(1857,2,'Mohale\'s Hoek'),
(755,2,'Moheli'),
(3983,2,'Mojkovac'),
(2140,2,'Moka'),
(1858,2,'Mokhotlong'),
(2285,2,'Mon State'),
(2194,2,'Monaco-Ville'),
(3742,2,'Monagas'),
(1603,2,'Monaghan'),
(3305,2,'Monastir'),
(582,2,'Mondul Kiri'),
(389,2,'Mongar'),
(3569,2,'Monmouthshire'),
(368,2,'Mono'),
(949,2,'Monsenor Nouel'),
(2914,2,'Mont Buxton'),
(2915,2,'Mont Fleuri'),
(487,2,'Montana'),
(3649,2,'Montana'),
(950,2,'Monte Cristi'),
(951,2,'Monte Plata'),
(2195,2,'Monte-Carlo'),
(2869,2,'Montegiardino'),
(3696,2,'Montevideo'),
(1871,2,'Montserrado'),
(4238,2,'Monza Brianza'),
(303,2,'Moore\'s Island'),
(2010,2,'Mopti'),
(2544,2,'Moquegua'),
(4011,2,'Moravica'),
(895,2,'Moravskoslezský'),
(3570,2,'Moray'),
(1034,2,'Morazan'),
(1170,2,'Morbihan'),
(2435,2,'More og Romdal'),
(2161,2,'Morelos'),
(2500,2,'Morobe'),
(3174,2,'Morogoro'),
(993,2,'Morona Santiago'),
(3459,2,'Moroto'),
(1171,2,'Moselle'),
(2041,2,'Mosta'),
(97,2,'Mostaganem'),
(619,2,'Mosteiros'),
(529,2,'Mouhoun'),
(4441,2,'Mount Athos'),
(4227,2,'Mount Lebanon'),
(2601,2,'Mountain'),
(143,2,'Moxico'),
(667,2,'Moyen-Chari'),
(1222,2,'Moyen-Ogooue'),
(3460,2,'Moyo'),
(3430,2,'Mpigi'),
(2966,2,'Mpumalanga'),
(2042,2,'Mqabba'),
(2043,2,'Msida'),
(2353,2,'Mt Cook-Mackenzie'),
(2044,2,'Mtarfa'),
(1249,2,'Mtskheta-Mtianeti'),
(3175,2,'Mtwara'),
(3431,2,'Mubende'),
(2953,2,'Mudug'),
(3373,2,'Muğla'),
(317,2,'Muharraq'),
(3213,2,'Mukdahan'),
(3432,2,'Mukono'),
(1997,2,'Mulaku Atoll'),
(1958,2,'Mulanje'),
(2074,2,'Munxar'),
(561,2,'Muramvya'),
(3004,2,'Murcia'),
(2707,2,'Mureș'),
(1891,2,'Murzuq'),
(3374,2,'Muş'),
(2455,2,'Musandam'),
(562,2,'Muyinga'),
(1959,2,'Mwanza'),
(3176,2,'Mwanza'),
(563,2,'Mwaro'),
(3494,2,'Mykolaivska'),
(1960,2,'Mzimba'),
(99,2,'Naama'),
(4228,2,'Nabatieh'),
(3306,2,'Nabeul'),
(2245,2,'Nador'),
(2075,2,'Nadur'),
(243,2,'Naftalan'),
(1497,2,'Nagaland'),
(1682,2,'Nagano'),
(1683,2,'Nagasaki'),
(530,2,'Nahouri'),
(3053,2,'Nahr an Nil'),
(1736,2,'Nairobi Area'),
(2885,2,'Najran'),
(3461,2,'Nakapiripirit'),
(3433,2,'Nakasongola'),
(3214,2,'Nakhon Nayok'),
(3215,2,'Nakhon Pathom'),
(3216,2,'Nakhon Phanom'),
(3217,2,'Nakhon Ratchasima'),
(3218,2,'Nakhon Sawan'),
(3219,2,'Nakhon Si Thammarat'),
(3710,2,'Namangan'),
(531,2,'Namentenga'),
(144,2,'Namibe'),
(2106,2,'Namorik'),
(2269,2,'Nampula'),
(2107,2,'Namu'),
(350,2,'Namur'),
(3220,2,'Nan'),
(3144,2,'Nan-t\'ou'),
(654,2,'Nana-Grebizi'),
(648,2,'Nana-Mambere'),
(21,2,'Nangrahar'),
(3415,2,'Nanumanga'),
(3419,2,'Nanumea'),
(994,2,'Napo'),
(3899,2,'Napoli'),
(1684,2,'Nara'),
(3221,2,'Narathiwat'),
(2325,2,'Narayani'),
(741,2,'Narino'),
(1797,2,'Naryn'),
(2413,2,'Nassarawa'),
(771,2,'Nassau Island'),
(2501,2,'National Capital'),
(4140,2,'Naukšēnu novads'),
(3005,2,'Navarra'),
(3684,2,'Navassa Island'),
(3711,2,'Navoiy'),
(283,2,'Naxcivan'),
(2045,2,'Naxxar'),
(532,2,'Nayala'),
(2162,2,'Nayarit'),
(2708,2,'Neamț'),
(3571,2,'Neath Port Talbot'),
(3462,2,'Nebbi'),
(3650,2,'Nebraska'),
(2523,2,'Neembucu'),
(244,2,'Neftcala'),
(1976,2,'Negeri Sembilan'),
(1619,2,'Negev'),
(2602,2,'Negros Occidental'),
(2603,2,'Negros Oriental'),
(2354,2,'Nelson'),
(469,2,'Nelsons Island'),
(4141,2,'Neretas novads'),
(3107,2,'Neuch&acirc;tel'),
(170,2,'Neuquen'),
(3651,2,'Nevada'),
(3375,2,'Nevşehir'),
(605,2,'New Brunswick'),
(3652,2,'New Hampshire'),
(2502,2,'New Ireland'),
(3653,2,'New Jersey'),
(3654,2,'New Mexico'),
(192,2,'New South Wales'),
(3655,2,'New York'),
(606,2,'Newfoundland and Labrador'),
(3572,2,'Newport'),
(435,2,'Ngamiland'),
(2470,2,'Ngaraard'),
(2471,2,'Ngarchelong'),
(2472,2,'Ngardmau'),
(2473,2,'Ngatpang'),
(2474,2,'Ngchesar'),
(2475,2,'Ngeremlengui'),
(2476,2,'Ngiwal'),
(1223,2,'Ngounie'),
(564,2,'Ngozi'),
(1172,2,'Ni&egrave;vre'),
(2384,2,'Niamey'),
(763,2,'Niari'),
(2270,2,'Niassa'),
(2312,2,'Nibok'),
(4142,2,'Nīcas novads'),
(3064,2,'Nickerie'),
(887,2,'Nicosia'),
(3108,2,'Nidwald'),
(201,2,'Niederösterreich'),
(1262,2,'Niedersachsen'),
(3376,2,'Niğde'),
(2414,2,'Niger'),
(1685,2,'Niigata'),
(3984,2,'Nikšić'),
(1754,2,'Nikunau'),
(1999,2,'Nilandhe Atoll Dhekunu'),
(1998,2,'Nilandhe Atoll Uthuru'),
(1872,2,'Nimba'),
(22,2,'Nimruz'),
(1581,2,'Ninawa'),
(705,2,'Ningxia'),
(4014,2,'Nišava'),
(2928,2,'Nitriansky'),
(3416,2,'Niulakita'),
(3417,2,'Niutao'),
(1962,2,'Nkhata Bay'),
(1963,2,'Nkhotakota'),
(4458,2,'Nógrád'),
(3222,2,'Nong Bua Lamphu'),
(3223,2,'Nong Khai'),
(1755,2,'Nonouti'),
(3224,2,'Nonthaburi'),
(2335,2,'Noord-Brabant'),
(2336,2,'Noord-Holland'),
(1173,2,'Nord'),
(1382,2,'Nord'),
(2342,2,'Nord'),
(1383,2,'Nord-Est'),
(3820,2,'Nord-Kivu'),
(1384,2,'Nord-Ouest'),
(2436,2,'Nord-Trondelag'),
(903,2,'Nordjyland'),
(2437,2,'Nordland'),
(1263,2,'Nordrhein-Westfalen'),
(3573,2,'Norfolk'),
(1469,2,'Norourland eystra'),
(1470,2,'Norourland vestra'),
(3083,2,'Norrbotten'),
(742,2,'Norte de Santander'),
(4229,2,'North'),
(597,2,'North (Nord)'),
(304,2,'North Abaco'),
(1287,2,'North Aegean'),
(305,2,'North Andros'),
(3574,2,'North Ayrshire'),
(3995,2,'North Bačka'),
(3997,2,'North Banat'),
(1239,2,'North Bank'),
(3412,2,'North Caicos'),
(3656,2,'North Carolina'),
(3024,2,'North Central'),
(2604,2,'North Cotabato'),
(3657,2,'North Dakota'),
(436,2,'North East'),
(1737,2,'North Eastern'),
(306,2,'North Eleuthera'),
(1565,2,'North Khorasan'),
(3575,2,'North Lanarkshire'),
(1421,2,'North New Territories'),
(437,2,'North West'),
(2967,2,'North West'),
(3026,2,'North Western'),
(3576,2,'North Yorkshire'),
(2460,2,'North-West Frontier'),
(3829,2,'North-Western'),
(3577,2,'Northamptonshire'),
(318,2,'Northern'),
(2503,2,'Northern'),
(2922,2,'Northern'),
(3025,2,'Northern'),
(3828,2,'Northern'),
(4027,2,'Northern Bahr el-Ghazal'),
(2968,2,'Northern Cape'),
(1081,2,'Northern Division'),
(2425,2,'Northern Islands'),
(3658,2,'Northern Mariana Islands'),
(1051,2,'Northern Red Sea (Semien-Keih-Bahri)'),
(1275,2,'Northern Region'),
(2605,2,'Northern Samar'),
(193,2,'Northern Territory'),
(2355,2,'Northland'),
(3578,2,'Northumberland'),
(598,2,'Northwest (Nord-Ouest)'),
(607,2,'Northwest Territories'),
(3965,2,'Notranjsko-kraška'),
(3579,2,'Nottinghamshire'),
(2128,2,'Nouakchott'),
(533,2,'Noumbiel'),
(608,2,'Nova Scotia'),
(3900,2,'Novara'),
(1964,2,'Nsanje'),
(1961,2,'Ntcheu'),
(1965,2,'Ntchisi'),
(3478,2,'Ntungamo'),
(2606,2,'Nueva Ecija'),
(3743,2,'Nueva Esparta'),
(2607,2,'Nueva Vizcaya'),
(2163,2,'Nuevo Leon'),
(2377,2,'Nuevo Segovia'),
(2954,2,'Nugaal'),
(3420,2,'Nui'),
(3421,2,'Nukufetau'),
(3422,2,'Nukulaelae'),
(3272,2,'Nukunonu'),
(609,2,'Nunavut'),
(3901,2,'Nuoro'),
(23,2,'Nurestan'),
(1526,2,'Nusa Tenggara Barat'),
(1527,2,'Nusa Tenggara Timur'),
(1224,2,'Nyanga'),
(1738,2,'Nyanza'),
(1354,2,'Nzerekore'),
(2164,2,'Oaxaca'),
(3967,2,'Obalno-kraška'),
(202,2,'Oberösterreich'),
(922,2,'Obock'),
(3109,2,'Obwald'),
(1405,2,'Ocotepeque'),
(583,2,'Oddar Meancheay'),
(3495,2,'Odeska'),
(828,2,'Odienne'),
(1498,2,'Odisha'),
(977,2,'Oecussi'),
(1604,2,'Offaly'),
(1225,2,'Ogooue-Ivindo'),
(1226,2,'Ogooue-Lolo'),
(1227,2,'Ogooue-Maritime'),
(4144,2,'Ogres novads'),
(2415,2,'Ogun'),
(245,2,'Oguz'),
(2295,2,'Ohangwena'),
(3659,2,'Ohio'),
(1366,2,'Oio Region'),
(1174,2,'Oise'),
(1686,2,'Oita'),
(1687,2,'Okayama'),
(1688,2,'Okinawa'),
(3660,2,'Oklahoma'),
(4146,2,'Olaines novads'),
(1406,2,'Olancho'),
(896,2,'Olomoucký'),
(2709,2,'Olt'),
(2296,2,'Omaheke'),
(649,2,'Ombella-M\'Poko'),
(2206,2,'Omnogovi'),
(2297,2,'Omusati'),
(2416,2,'Ondo'),
(1725,2,'Ongtustik Qazaqstan'),
(1756,2,'Onotoa'),
(610,2,'Ontario'),
(351,2,'Oost-Vlaanderen'),
(2638,2,'Opolskie'),
(2439,2,'Oppland'),
(100,2,'Oran'),
(357,2,'Orange Walk'),
(127,2,'Ordino'),
(3377,2,'Ordu'),
(246,2,'Ordubad'),
(3084,2,'Örebro'),
(3661,2,'Oregon'),
(995,2,'Orellana'),
(2187,2,'Orhei'),
(2197,2,'Orhon'),
(3821,2,'Orientale'),
(3904,2,'Oristano'),
(3580,2,'Orkney Islands'),
(1175,2,'Orne'),
(1074,2,'Oromia'),
(407,2,'Oruro'),
(24,2,'Oruzgan'),
(1689,2,'Osaka'),
(1798,2,'Osh'),
(2298,2,'Oshana'),
(2299,2,'Oshikoto'),
(856,2,'Osječko-baranjska'),
(2440,2,'Oslo'),
(3378,2,'Osmaniye'),
(3963,2,'Osrednjeslovenska'),
(3085,2,'Östergötland'),
(2438,2,'Ostfold'),
(2417,2,'Osun'),
(2356,2,'Otago'),
(2300,2,'Otjozondjupa'),
(668,2,'Ouaddai'),
(650,2,'Ouaka'),
(101,2,'Ouargla'),
(2246,2,'Ouarzazate'),
(534,2,'Oubritenga'),
(535,2,'Oudalan'),
(1810,2,'Oudomxai'),
(369,2,'Oueme'),
(1385,2,'Ouest'),
(651,2,'Ouham'),
(652,2,'Ouham-Pende'),
(2247,2,'Oujda'),
(1090,2,'Oulun lääni'),
(102,2,'Oum el-Bouaghi'),
(829,2,'Oume'),
(1933,2,'Our Lady Fatima Parish'),
(3006,2,'Ourense'),
(2337,2,'Overijssel'),
(2207,2,'Ovorhangay'),
(3581,2,'Oxfordshire'),
(2418,2,'Oyo'),
(4147,2,'Ozolnieku novads'),
(3145,2,'P\'eng-hu'),
(3146,2,'P\'ing-tung'),
(1768,2,'P\'yongan-bukto'),
(1769,2,'P\'yongan-namdo'),
(1772,2,'P\'yongyang Special City'),
(3463,2,'Pader'),
(3905,2,'Padova'),
(375,2,'Paget'),
(1977,2,'Pahang'),
(569,2,'Pailin'),
(25,2,'Paktia'),
(26,2,'Paktika'),
(3662,2,'Palau'),
(2858,2,'Palauli'),
(2608,2,'Palawan'),
(3007,2,'Palencia'),
(3906,2,'Palermo'),
(3448,2,'Pallisa'),
(773,2,'Palmerston'),
(3685,2,'Palmyra Atoll'),
(2609,2,'Pampanga'),
(2141,2,'Pamplemousses'),
(2486,2,'Panama'),
(408,2,'Pando'),
(1915,2,'Panevezys'),
(2610,2,'Pangasinan'),
(2046,2,'Paola'),
(888,2,'Paphos'),
(1528,2,'Papua'),
(4233,2,'Papua Barat'),
(453,2,'Pará'),
(3065,2,'Para'),
(2524,2,'Paraguari'),
(454,2,'Paraíba'),
(3066,2,'Paramaribo'),
(455,2,'Paraná'),
(897,2,'Pardubický'),
(4148,2,'Pārgaujas novads'),
(1189,2,'Paris'),
(3907,2,'Parma'),
(1061,2,'Parnumaa (Parnu)'),
(390,2,'Paro'),
(3405,2,'Parrot Cay'),
(27,2,'Parwan'),
(1176,2,'Pas de Calais'),
(2545,2,'Pasco'),
(536,2,'Passore'),
(996,2,'Pastaza'),
(3225,2,'Pathum Thani'),
(3226,2,'Pattani'),
(620,2,'Paul'),
(3908,2,'Pavia'),
(4150,2,'Pāvilostas novads'),
(1726,2,'Pavlodar'),
(3697,2,'Paysandu'),
(488,2,'Pazardjik'),
(4018,2,'Pčinja'),
(952,2,'Pedernales'),
(4470,2,'Pelagoniski'),
(2477,2,'Peleliu'),
(1288,2,'Peloponnesos'),
(391,2,'Pemagatshel'),
(3177,2,'Pemba North'),
(3178,2,'Pemba South'),
(376,2,'Pembroke'),
(2047,2,'Pembroke'),
(3582,2,'Pembrokeshire'),
(3279,2,'Penal/Debe'),
(3721,2,'Penama'),
(3663,2,'Pennsylvania'),
(770,2,'Penrhyn'),
(58,2,'Peqin'),
(1978,2,'Perak'),
(953,2,'Peravia (Bani)'),
(1979,2,'Perlis'),
(59,2,'Permet'),
(456,2,'Pernambuco'),
(489,2,'Pernik'),
(467,2,'Peros Banhos'),
(3583,2,'Perth and Kinross'),
(3909,2,'Perugia'),
(3910,2,'Pesaro e Urbino'),
(3911,2,'Pescara'),
(4459,2,'Pest'),
(1303,2,'Petit Martinique'),
(1966,2,'Phalombe'),
(3227,2,'Phangnga'),
(3228,2,'Phatthalung'),
(3229,2,'Phayao'),
(3230,2,'Phetchabun'),
(3231,2,'Phetchaburi'),
(3232,2,'Phichit'),
(3233,2,'Phitsanulok'),
(567,2,'Phnom Penh'),
(1811,2,'Phongsali'),
(4256,2,'Phra Nakhon Si Ayutthaya'),
(3234,2,'Phrae'),
(3235,2,'Phuket'),
(3912,2,'Piacenza'),
(457,2,'Piauí'),
(997,2,'Pichincha'),
(2048,2,'Pieta'),
(879,2,'Pinar del Rio'),
(3406,2,'Pine Cay'),
(4016,2,'Pirot'),
(3913,2,'Pisa'),
(3914,2,'Pistoia'),
(1355,2,'Pita'),
(2546,2,'Piura'),
(2142,2,'Plaines Wilhems'),
(2916,2,'Plaisance'),
(1910,2,'Planken'),
(370,2,'Plateau'),
(2419,2,'Plateau'),
(764,2,'Plateaux'),
(3266,2,'Plateaux'),
(3985,2,'Plav'),
(4153,2,'Pļaviņu novads'),
(490,2,'Pleven'),
(3986,2,'Pljevlja'),
(491,2,'Plovdiv'),
(3987,2,'Plužine'),
(898,2,'Plzeňský'),
(3988,2,'Podgorica'),
(2639,2,'Podkarpackie'),
(2640,2,'Podlaskie'),
(3957,2,'Podravska'),
(4004,2,'Podunavlje'),
(60,2,'Pogradec'),
(2179,2,'Pohnpei'),
(3288,2,'Point Fortin'),
(2917,2,'Pointe La Rue'),
(4471,2,'Pološki'),
(3496,2,'Poltavska'),
(1062,2,'Polvamaa (Polva)'),
(1375,2,'Pomeroon-Supenaam'),
(4007,2,'Pomoravlje'),
(2641,2,'Pomorskie'),
(3956,2,'Pomurska'),
(537,2,'Poni'),
(3008,2,'Pontevedra'),
(765,2,'Pool'),
(3915,2,'Pordenone'),
(2918,2,'Port Glaud'),
(2131,2,'Port Louis'),
(2143,2,'Port Louis'),
(3285,2,'Port of Spain'),
(2662,2,'Portalegre'),
(1647,2,'Portland Parish'),
(2663,2,'Porto'),
(621,2,'Porto Novo'),
(3744,2,'Portuguesa'),
(414,2,'Posavski Kanton'),
(1376,2,'Potaro-Siparuni'),
(3916,2,'Potenza'),
(409,2,'Potosi'),
(3584,2,'Powys'),
(857,2,'Požeško-slavonska'),
(3236,2,'Prachin Buri'),
(3237,2,'Prachuap Khiri Khan'),
(899,2,'Praha'),
(2710,2,'Prahova'),
(622,2,'Praia'),
(2843,2,'Praslin'),
(3917,2,'Prato'),
(568,2,'Preah Seihanu (Kompong Som or Sihanoukville)'),
(585,2,'Preah Vihear'),
(4155,2,'Preiļu novads'),
(2525,2,'Presidente Hayes'),
(2929,2,'Prešovský'),
(586,2,'Prey Veng'),
(4157,2,'Priekules novads'),
(4158,2,'Priekuļu novads'),
(858,2,'Primorsko-goranska'),
(611,2,'Prince Edward Island'),
(3280,2,'Princes Town'),
(2873,2,'Principe'),
(3413,2,'Providenciales'),
(1041,2,'Provincia Annobon'),
(1042,2,'Provincia Bioko Norte'),
(1043,2,'Provincia Bioko Sur'),
(1044,2,'Provincia Centro Sur'),
(1045,2,'Provincia Kie-Ntem'),
(1046,2,'Provincia Litoral'),
(1047,2,'Provincia Wele-Nzas'),
(1499,2,'Puducherry'),
(2165,2,'Puebla'),
(954,2,'Puerto Plata'),
(3664,2,'Puerto Rico'),
(767,2,'Pukapuka'),
(61,2,'Puke'),
(1980,2,'Pulau Pinang'),
(392,2,'Punakha'),
(1500,2,'Punjab'),
(2461,2,'Punjab'),
(2547,2,'Puno'),
(787,2,'Puntarenas'),
(584,2,'Pursat'),
(4035,2,'Putrajaya'),
(743,2,'Putumayo'),
(1177,2,'Puy de D&ocirc;me'),
(3179,2,'Pwani'),
(1178,2,'Pyr&eacute;n&eacute;es Atlantiques'),
(1180,2,'Pyr&eacute;n&eacute;es Orientales'),
(247,2,'Qabala'),
(1859,2,'Qacha\'s Nek'),
(2076,2,'Qala'),
(1727,2,'Qaraghandy'),
(3712,2,'Qashqadaryo'),
(248,2,'Qax'),
(249,2,'Qazax'),
(1541,2,'Qazvin'),
(1024,2,'Qina'),
(4232,2,'Qinghai'),
(250,2,'Qobustan'),
(1539,2,'Qom'),
(3713,2,'Qoraqalpog\'iston Republikasi'),
(2049,2,'Qormi'),
(1728,2,'Qostanay'),
(2050,2,'Qrendi'),
(612,2,'Qu&eacute;bec'),
(2132,2,'Quatre Bornes'),
(251,2,'Quba'),
(252,2,'Qubadli'),
(194,2,'Queensland'),
(2166,2,'Queretaro'),
(1317,2,'Quetzaltenango'),
(2611,2,'Quezon'),
(1367,2,'Quinara Region'),
(744,2,'Quindio'),
(2167,2,'Quintana Roo'),
(2612,2,'Quirino'),
(253,2,'Qusar'),
(1860,2,'Quthing'),
(1729,2,'Qyzylorda'),
(3511,2,'Ra’s al Khaymah'),
(2051,2,'Rabat'),
(2248,2,'Rabat-Sale'),
(1250,2,'Racha Lechkhumi and Kvemo Svanet'),
(307,2,'Ragged Island'),
(3918,2,'Ragusa'),
(1501,2,'Rajasthan'),
(324,2,'Rajshahi'),
(768,2,'Rakahanga'),
(3434,2,'Rakai'),
(2286,2,'Rakhine State'),
(3238,2,'Ranong'),
(1063,2,'Raplamaa (Rapla)'),
(2326,2,'Rapti'),
(780,2,'Rarotonga'),
(4013,2,'Rasina'),
(4012,2,'Raška'),
(1771,2,'Rason Directly Governed City'),
(587,2,'Ratanak Kiri'),
(3239,2,'Ratchaburi'),
(4159,2,'Raunas novads'),
(3919,2,'Ravenna'),
(3240,2,'Rayong'),
(1566,2,'Razavi Khorasan'),
(492,2,'Razgrad'),
(1923,2,'Redange'),
(154,2,'Redonda'),
(3920,2,'Reggio Calabria'),
(3921,2,'Reggio Emilia'),
(681,2,'Region Metropolitana'),
(103,2,'Relizane'),
(1928,2,'Remich'),
(3585,2,'Renfrewshire'),
(2940,2,'Rennell and Bellona'),
(1318,2,'Retalhuleu'),
(4160,2,'Rēzekne'),
(4161,2,'Rēzeknes novads'),
(1183,2,'Rh&ocirc;ne'),
(1264,2,'Rheinland-Pfalz'),
(3665,2,'Rhode Island'),
(3586,2,'Rhondda Cynon Taff'),
(1529,2,'Riau'),
(623,2,'Ribeira Grande'),
(4162,2,'Riebiņu novads'),
(3922,2,'Rieti'),
(3133,2,'Rif Dimashq'),
(1739,2,'Rift Valley'),
(4163,2,'Rīga'),
(3923,2,'Rimini'),
(458,2,'Rio de Janeiro'),
(459,2,'Rio Grande do Norte'),
(460,2,'Rio Grande do Sul'),
(171,2,'Rio Negro'),
(3698,2,'Rio Negro'),
(2378,2,'Rio San Juan'),
(745,2,'Risaralda'),
(2379,2,'Rivas'),
(1873,2,'River Cess'),
(3699,2,'Rivera'),
(2420,2,'Rivers'),
(2144,2,'Riviere du Rempart'),
(3497,2,'Rivnenska'),
(2613,2,'Rizal'),
(3379,2,'Rize'),
(3700,2,'Rocha'),
(2136,2,'Rodrigues'),
(2441,2,'Rogaland'),
(3241,2,'Roi Et'),
(4164,2,'Rojas novads'),
(3924,2,'Roma'),
(2614,2,'Romblon'),
(461,2,'Rondônia'),
(2108,2,'Rongelap'),
(2109,2,'Rongrik'),
(4165,2,'Ropažu novads'),
(462,2,'Roraima'),
(1605,2,'Roscommon'),
(119,2,'Rose Island'),
(2426,2,'Rota'),
(1084,2,'Rotuma'),
(3925,2,'Rovigo'),
(3989,2,'Rožaje'),
(4166,2,'Rucavas novads'),
(4167,2,'Rugāju novads'),
(1907,2,'Ruggell'),
(2819,2,'Ruhengeri'),
(4170,2,'Rūjienas novads'),
(3479,2,'Rukungiri'),
(3180,2,'Rukwa'),
(308,2,'Rum Cay'),
(1967,2,'Rumphi'),
(4168,2,'Rundāles novads'),
(3968,2,'Ruse'),
(565,2,'Rutana'),
(3587,2,'Rutland'),
(3181,2,'Ruvuma'),
(566,2,'Ruyigi'),
(1770,2,'Ryanggang-do (Yanggang-do)'),
(3242,2,'Sa Kaeo'),
(3804,2,'Sa\'dah'),
(1185,2,'Sa&ocirc;ne et Loire'),
(1064,2,'Saaremaa (Kuessaare)'),
(1265,2,'Saarland'),
(255,2,'Saatli'),
(4021,2,'Saba'),
(1981,2,'Sabah'),
(3027,2,'Sabaragamuwa'),
(1892,2,'Sabha'),
(256,2,'Sabirabad'),
(1319,2,'Sacatepequez'),
(1266,2,'Sachsen'),
(1267,2,'Sachsen-Anhalt'),
(257,2,'Sadarak'),
(2052,2,'Safi'),
(2249,2,'Safi'),
(1690,2,'Saga'),
(2278,2,'Sagaing'),
(2327,2,'Sagarmatha'),
(258,2,'Sahbuz'),
(1422,2,'Sai Kung New Territories'),
(104,2,'Saida'),
(327,2,'Saint Andrew'),
(1296,2,'Saint Andrew'),
(2848,2,'Saint Andrew'),
(924,2,'Saint Andrew Parish'),
(1648,2,'Saint Andrew Parish'),
(1649,2,'Saint Ann Parish'),
(2822,2,'Saint Anne Sandy Point'),
(2218,2,'Saint Anthony'),
(1650,2,'Saint Catherine Parish'),
(3783,2,'Saint Croix'),
(1297,2,'Saint David'),
(2849,2,'Saint David'),
(925,2,'Saint David Parish'),
(1651,2,'Saint Elizabeth Parish'),
(147,2,'Saint George'),
(328,2,'Saint George'),
(1298,2,'Saint George'),
(2850,2,'Saint George'),
(2823,2,'Saint George Basseterre'),
(377,2,'Saint George City'),
(2824,2,'Saint George Gingerland'),
(926,2,'Saint George Parish'),
(378,2,'Saint George\'s'),
(2219,2,'Saint Georges'),
(3032,2,'Saint Helena'),
(329,2,'Saint James'),
(1652,2,'Saint James Parish'),
(2825,2,'Saint James Windward'),
(148,2,'Saint John'),
(330,2,'Saint John'),
(1299,2,'Saint John'),
(3784,2,'Saint John'),
(2826,2,'Saint John Capesterre'),
(2827,2,'Saint John Figtree'),
(927,2,'Saint John Parish'),
(331,2,'Saint Joseph'),
(928,2,'Saint Joseph Parish'),
(2919,2,'Saint Louis'),
(332,2,'Saint Lucy'),
(929,2,'Saint Luke Parish'),
(1300,2,'Saint Mark'),
(930,2,'Saint Mark Parish'),
(149,2,'Saint Mary'),
(2828,2,'Saint Mary Cayon'),
(1653,2,'Saint Mary Parish'),
(333,2,'Saint Michael'),
(1301,2,'Saint Patrick'),
(2851,2,'Saint Patrick'),
(931,2,'Saint Patrick Parish'),
(150,2,'Saint Paul'),
(2829,2,'Saint Paul Capesterre'),
(2830,2,'Saint Paul Charlestown'),
(932,2,'Saint Paul Parish'),
(151,2,'Saint Peter'),
(334,2,'Saint Peter'),
(2220,2,'Saint Peter'),
(2831,2,'Saint Peter Basseterre'),
(933,2,'Saint Peter Parish'),
(152,2,'Saint Philip'),
(335,2,'Saint Philip'),
(2647,2,'Saint Pierre'),
(336,2,'Saint Thomas'),
(3785,2,'Saint Thomas'),
(2832,2,'Saint Thomas Lowland'),
(2833,2,'Saint Thomas Middle Island'),
(1654,2,'Saint Thomas Parish'),
(2894,2,'Saint-Louis'),
(2427,2,'Saipan'),
(1691,2,'Saitama'),
(3380,2,'Sakarya'),
(830,2,'Sakassou'),
(254,2,'Saki'),
(259,2,'Saki'),
(3243,2,'Sakon Nakhon'),
(624,2,'Sal'),
(4173,2,'Salacgrīvas novads'),
(1569,2,'Salah ad Din'),
(2712,2,'Sălaj'),
(3009,2,'Salamanca'),
(669,2,'Salamat'),
(4174,2,'Salas novads'),
(4175,2,'Salaspils novads'),
(1812,2,'Salavan'),
(955,2,'Salcedo'),
(4177,2,'Saldus novads'),
(4178,2,'Saldus, Saldus novads'),
(3926,2,'Salerno'),
(1968,2,'Salima'),
(468,2,'Salomon Islands'),
(3407,2,'Salt Cay'),
(172,2,'Salta'),
(3701,2,'Salto'),
(260,2,'Salyan'),
(203,2,'Salzburg'),
(956,2,'Samana'),
(28,2,'Samangan'),
(2615,2,'Samar'),
(3714,2,'Samarqand'),
(262,2,'Samaxi'),
(393,2,'Samdrup Jongkhar'),
(1251,2,'Samegrelo-Zemo Svaneti'),
(263,2,'Samkir'),
(3381,2,'Samsun'),
(394,2,'Samtse'),
(1252,2,'Samtskhe-Javakheti'),
(3244,2,'Samut Prakan'),
(3245,2,'Samut Sakhon'),
(3246,2,'Samut Songkhram'),
(264,2,'Samux'),
(746,2,'San Andres y Providencia'),
(2487,2,'San Blas'),
(958,2,'San Cristobal'),
(3286,2,'San Fernando'),
(2053,2,'San Giljan'),
(2056,2,'San Gwann'),
(788,2,'San Jose'),
(3702,2,'San Jose'),
(959,2,'San Jose de Ocoa'),
(173,2,'San Juan'),
(960,2,'San Juan'),
(3282,2,'San Juan/Laventille'),
(2078,2,'San Lawrenz'),
(174,2,'San Luis'),
(2168,2,'San Luis Potosi'),
(1320,2,'San Marcos'),
(2548,2,'San Martin'),
(1035,2,'San Miguel'),
(2055,2,'San Pawl il-Bahar'),
(2526,2,'San Pedro'),
(961,2,'San Pedro de Macoris'),
(309,2,'San Salvador'),
(1036,2,'San Salvador'),
(1037,2,'San Vicente'),
(831,2,'San-Pedro'),
(3805,2,'San\'a'),
(2955,2,'Sanaag'),
(957,2,'Sanchez Ramirez'),
(880,2,'Sancti Spiritus'),
(2504,2,'Sandaun'),
(379,2,'Sandys'),
(766,2,'Sangha'),
(655,2,'Sangha-Mbaere'),
(3281,2,'Sangre Grande'),
(538,2,'Sanguie'),
(3382,2,'Şanlıurfa'),
(3722,2,'Sanma'),
(539,2,'Sanmatenga'),
(2079,2,'Sannat'),
(128,2,'Sant Julia de Loria'),
(1038,2,'Santa Ana'),
(1407,2,'Santa Barbara'),
(463,2,'Santa Catarina'),
(625,2,'Santa Catarina'),
(175,2,'Santa Cruz'),
(410,2,'Santa Cruz'),
(626,2,'Santa Cruz'),
(3010,2,'Santa Cruz de Tenerife'),
(176,2,'Santa Fe'),
(2054,2,'Santa Lucija'),
(1321,2,'Santa Rosa'),
(2057,2,'Santa Venera'),
(747,2,'Santander'),
(2664,2,'Santar&eacute;m'),
(962,2,'Santiago'),
(881,2,'Santiago de Cuba'),
(177,2,'Santiago del Estero'),
(963,2,'Santiago Rodriguez'),
(964,2,'Santo Domingo'),
(627,2,'Sao Domingos'),
(628,2,'Sao Filipe'),
(629,2,'Sao Nicolau'),
(464,2,'São Paulo'),
(2872,2,'Sao Tome'),
(630,2,'Sao Vicente'),
(29,2,'Sar-e Pol'),
(3247,2,'Saraburi'),
(427,2,'Sarajevo-Romanija or Sokolac'),
(3067,2,'Saramacca'),
(64,2,'Sarande'),
(2616,2,'Sarangani'),
(1982,2,'Sarawak'),
(395,2,'Sarpang'),
(1186,2,'Sarthe'),
(265,2,'Sarur'),
(613,2,'Saskatchewan'),
(832,2,'Sassandra'),
(3927,2,'Sassari'),
(2711,2,'Satu-Mare'),
(3248,2,'Satun'),
(2859,2,'Satupa\'itea'),
(4180,2,'Saulkrastu novads'),
(3267,2,'Savanes'),
(1813,2,'Savannakhet'),
(2145,2,'Savanne'),
(3959,2,'Savinjska'),
(3990,2,'Šavnik'),
(1187,2,'Savoie'),
(3928,2,'Savona'),
(1893,2,'Sawfajjin'),
(1901,2,'Schaan'),
(3111,2,'Schaffhausen'),
(1909,2,'Schellenberg'),
(1268,2,'Schleswig-Holstein'),
(3112,2,'Schwyz'),
(3588,2,'Scottish Borders'),
(2011,2,'Segou'),
(3011,2,'Segovia'),
(833,2,'Seguela'),
(1191,2,'Seine et Marne'),
(1190,2,'Seine Maritime'),
(1207,2,'Seine St-Denis'),
(4182,2,'Sējas novads'),
(4255,2,'Sejong-teukbyeoljachisi'),
(1983,2,'Selangor'),
(2204,2,'Selenge'),
(1620,2,'Semaria'),
(3435,2,'Sembabule'),
(1562,2,'Semnan'),
(540,2,'Seno'),
(4239,2,'Seoul-teukbyeolsi'),
(465,2,'Sergipe'),
(2871,2,'Serravalle'),
(2665,2,'Set&uacute;bal'),
(2328,2,'Seti'),
(105,2,'Setif'),
(2250,2,'Settat'),
(3498,2,'Sevastopol'),
(4472,2,'Severoistočen'),
(3012,2,'Sevilla'),
(3307,2,'Sfax'),
(1423,2,'Sha Tin New Territories'),
(706,2,'Shaanxi'),
(2956,2,'Shabeellaha Dhexe'),
(2957,2,'Shabeellaha Hoose'),
(3806,2,'Shabwah'),
(1390,2,'Shag Island'),
(1416,2,'Sham Shui Po Kowloon'),
(3054,2,'Shamal Bahr al Ghazal'),
(3055,2,'Shamal Darfur'),
(3056,2,'Shamal Kurdufan'),
(1025,2,'Shamal Sina\''),
(2287,2,'Shan State'),
(707,2,'Shandong'),
(708,2,'Shanghai'),
(709,2,'Shanxi'),
(1621,2,'Sharon'),
(3057,2,'Sharq al Istiwa\'iyah'),
(3723,2,'Shefa'),
(3589,2,'Shetland Islands'),
(1253,2,'Shida Kartli'),
(1692,2,'Shiga'),
(1693,2,'Shimane'),
(3182,2,'Shinyanga'),
(186,2,'Shirak'),
(3073,2,'Shishelweni'),
(1694,2,'Shizuoka'),
(62,2,'Shkoder'),
(3590,2,'Shropshire'),
(493,2,'Shumen'),
(1730,2,'Shyghys Qazaqstan'),
(4444,2,'Shymkent'),
(3250,2,'Si Sa Ket'),
(1916,2,'Siauliai'),
(859,2,'Šibensko-kninska'),
(2713,2,'Sibiu'),
(710,2,'Sichuan'),
(3308,2,'Sidi'),
(106,2,'Sidi Bel Abbes'),
(2251,2,'Sidi Kacem'),
(588,2,'Siemreap'),
(3929,2,'Siena'),
(3787,2,'Sigave'),
(2058,2,'Siggiewi'),
(1356,2,'Siguiri'),
(4184,2,'Siguldas novads'),
(3383,2,'Siirt'),
(2012,2,'Sikasso'),
(1502,2,'Sikkim'),
(3309,2,'Siliana'),
(494,2,'Silistra'),
(2169,2,'Sinaloa'),
(2462,2,'Sindh'),
(834,2,'Sinfra'),
(3249,2,'Sing Buri'),
(3183,2,'Singida'),
(3058,2,'Sinnar'),
(1874,2,'Sinoe'),
(3384,2,'Sinop'),
(4022,2,'Sint Eustatius'),
(3068,2,'Sipaliwini'),
(3283,2,'Siparia'),
(2617,2,'Siquijor'),
(3930,2,'Siracusa'),
(3715,2,'Sirdaryo'),
(3449,2,'Sironko'),
(860,2,'Sisačko-moslavačka'),
(541,2,'Sissili'),
(1558,2,'Sistan and Baluchistan'),
(3386,2,'Sivas'),
(266,2,'Siyazan'),
(3385,2,'Şırnak'),
(908,2,'Sjælland'),
(3086,2,'Sk&aring;ne'),
(107,2,'Skikda'),
(4473,2,'Skopski'),
(63,2,'Skrapar'),
(4185,2,'Skrīveru novads'),
(4187,2,'Skrundas novads'),
(2642,2,'Slaskie'),
(2059,2,'Sliema'),
(1606,2,'Sligo'),
(495,2,'Sliven'),
(4189,2,'Smiltenes novads'),
(380,2,'Smith\'s'),
(496,2,'Smolyan'),
(3087,2,'Södermanland'),
(2271,2,'Sofala'),
(497,2,'Sofia'),
(498,2,'Sofia - town'),
(2443,2,'Sogn og Fjordane'),
(2421,2,'Sokoto'),
(1322,2,'Solola'),
(3113,2,'Solothurn'),
(1731,2,'Soltustik Qazaqstan'),
(1075,2,'Somali'),
(3591,2,'Somerset'),
(1194,2,'Somme'),
(4460,2,'Somogy'),
(3931,2,'Sondrio'),
(4439,2,'Sondrio, Livigno'),
(3251,2,'Songkhla'),
(2170,2,'Sonora'),
(1039,2,'Sonsonate'),
(2478,2,'Sonsorol'),
(2958,2,'Sool'),
(2442,2,'Sor-Trondelag'),
(3013,2,'Soria'),
(3703,2,'Soriano'),
(2188,2,'Soroca'),
(3450,2,'Soroti'),
(2618,2,'Sorsogon'),
(835,2,'Soubre'),
(2844,2,'Soufriere'),
(108,2,'Souk Ahras'),
(542,2,'Soum'),
(543,2,'Sourou'),
(3310,2,'Sousse'),
(4230,2,'South'),
(600,2,'South (Sud)'),
(310,2,'South Abaco'),
(1289,2,'South Aegean'),
(311,2,'South Andros'),
(195,2,'South Australia'),
(3592,2,'South Ayrshire'),
(4000,2,'South Bačka'),
(3998,2,'South Banat'),
(3409,2,'South Caicos'),
(3666,2,'South Carolina'),
(2619,2,'South Cotabato'),
(3667,2,'South Dakota'),
(438,2,'South East'),
(312,2,'South Eleuthera'),
(718,2,'South Island'),
(1567,2,'South Khorasan'),
(3593,2,'South Lanarkshire'),
(635,2,'South Town'),
(3594,2,'South Yorkshire'),
(381,2,'Southampton'),
(319,2,'Southern'),
(439,2,'Southern'),
(2923,2,'Southern'),
(3028,2,'Southern'),
(3830,2,'Southern'),
(1052,2,'Southern (Debub)'),
(2505,2,'Southern Highlands'),
(1412,2,'Southern Hong Kong Island'),
(2620,2,'Southern Leyte'),
(1076,2,'Southern Nations - Nationalities and Peoples Region'),
(1050,2,'Southern Red Sea (Debub-Keih-Bahri)'),
(2357,2,'Southland'),
(601,2,'Southwest (Sud-Ouest).'),
(313,2,'Spanish Wells'),
(862,2,'Splitsko-dalmatinska'),
(3961,2,'Spodnjeposavska'),
(636,2,'Spot Bay'),
(418,2,'Srednjebosanski Kanton'),
(4001,2,'Srem'),
(1934,2,'St. Anthony Parish'),
(3110,2,'St. Gallen'),
(1937,2,'St. Lawrence Parish'),
(1935,2,'St. Lazarus Parish'),
(2191,2,'St‚nga Nistrului'),
(3595,2,'Staffordshire'),
(637,2,'Stake Bay'),
(358,2,'Stann Creek'),
(499,2,'Stara Zagora'),
(204,2,'Steiermark'),
(3596,2,'Stirling'),
(3088,2,'Stockholm'),
(4192,2,'Stopiņu novads'),
(900,2,'Středočeský'),
(4194,2,'Strenču novads'),
(589,2,'Stung Treng'),
(2714,2,'Suceava'),
(1323,2,'Suchitepequez'),
(748,2,'Sucre'),
(3745,2,'Sucre'),
(998,2,'Sucumb&iacute;os'),
(1386,2,'Sud'),
(2343,2,'Sud'),
(1387,2,'Sud-Est'),
(3822,2,'Sud-Kivu'),
(3597,2,'Suffolk'),
(3162,2,'Sughd'),
(1026,2,'Suhaj'),
(2205,2,'Suhbaatar'),
(3252,2,'Sukhothai'),
(4234,2,'Sulawesi Barat'),
(1530,2,'Sulawesi Selatan'),
(1531,2,'Sulawesi Tengah'),
(1532,2,'Sulawesi Tenggara'),
(1533,2,'Sulawesi Utara'),
(2621,2,'Sultan Kudarat'),
(2622,2,'Sulu'),
(4006,2,'Šumadija'),
(1534,2,'Sumatera Barat'),
(1535,2,'Sumatera Selatan'),
(1536,2,'Sumatera Utara'),
(261,2,'Sumqayit'),
(3499,2,'Sumska'),
(1471,2,'Suourland'),
(1472,2,'Suournes'),
(3253,2,'Suphan Buri'),
(3254,2,'Surat Thani'),
(2623,2,'Surigao del Norte'),
(2624,2,'Surigao del Sur'),
(3255,2,'Surin'),
(3598,2,'Surrey'),
(1894,2,'Surt'),
(772,2,'Surwarrow'),
(3716,2,'Surxondaryo'),
(267,2,'Susa'),
(268,2,'Susa'),
(2444,2,'Svalbard'),
(590,2,'Svay Rieng'),
(120,2,'Swains Island'),
(3599,2,'Swansea'),
(2060,2,'Swieqi'),
(2643,2,'Swietokrzyskie'),
(905,2,'Syddanmark'),
(325,2,'Sylhet'),
(187,2,'Syunik\''),
(4461,2,'Szabolcs-Szatmár-Bereg'),
(3147,2,'T\'ai-chung'),
(3156,2,'T\'ai-chung'),
(3148,2,'T\'ai-nan'),
(3157,2,'T\'ai-nan'),
(3159,2,'T\'ai-pei city'),
(3149,2,'T\'ai-pei county'),
(3150,2,'T\'ai-tung'),
(3151,2,'T\'ao-yuan'),
(2061,2,'Ta Xbiex'),
(3807,2,'Ta\'izz'),
(2171,2,'Tabasco'),
(1757,2,'Tabiteuea'),
(3184,2,'Tabora'),
(836,2,'Tabou'),
(1758,2,'Tabuaeran'),
(2886,2,'Tabuk'),
(3746,2,'Tachira'),
(2549,2,'Tacna'),
(3704,2,'Tacuarembo'),
(923,2,'Tadjoura'),
(3724,2,'Tafea'),
(2125,2,'Tagant'),
(2385,2,'Tahoua'),
(1424,2,'Tai Po New Territories'),
(3256,2,'Tak'),
(2920,2,'Takamaka'),
(591,2,'Takeo'),
(30,2,'Takhar'),
(776,2,'Takutea'),
(1799,2,'Talas'),
(4197,2,'Talsu novads'),
(1759,2,'Tamana'),
(109,2,'Tamanrasset'),
(2172,2,'Tamaulipas'),
(2895,2,'Tambacounda'),
(1503,2,'Tamil Nadu'),
(2253,2,'Tan-Tan'),
(837,2,'Tanda'),
(670,2,'Tandjile'),
(3185,2,'Tanga'),
(2252,2,'Tangier'),
(2279,2,'Tanintharyi'),
(2254,2,'Taounate'),
(544,2,'Tapoa'),
(2422,2,'Taraba'),
(1895,2,'Tarabulus (Tripoli)'),
(2358,2,'Taranaki'),
(3932,2,'Taranto'),
(682,2,'Tarapaca'),
(1760,2,'Tarawa'),
(500,2,'Targovishte'),
(1896,2,'Tarhunah'),
(411,2,'Tarija'),
(2625,2,'Tarlac'),
(1195,2,'Tarn'),
(1196,2,'Tarn et Garonne'),
(2255,2,'Taroudannt'),
(631,2,'Tarrafal'),
(3014,2,'Tarragona'),
(269,2,'Tartar'),
(1065,2,'Tartumaa (Tartu)'),
(3134,2,'Tartus'),
(2062,2,'Tarxien'),
(196,2,'Tasmania'),
(2256,2,'Tata'),
(3311,2,'Tataouine'),
(1917,2,'Taurage'),
(188,2,'Tavush'),
(2626,2,'Tawi-Tawi'),
(2257,2,'Taza'),
(1244,2,'Tbilisi'),
(110,2,'Tebessa'),
(1538,2,'Tehran'),
(3387,2,'Tekirdağ'),
(1622,2,'Tel Aviv (Gosh Dan)'),
(4231,2,'Telangana'),
(2445,2,'Telemark'),
(2715,2,'Teleorman'),
(1357,2,'Telimele'),
(1918,2,'Telsiai'),
(477,2,'Temburong'),
(2941,2,'Temotu'),
(3668,2,'Tennessee'),
(65,2,'Tepelene'),
(1761,2,'Teraina'),
(3933,2,'Teramo'),
(1984,2,'Terengganu'),
(3934,2,'Terni'),
(3500,2,'Ternopilska'),
(1204,2,'Territoire de Belfort'),
(3015,2,'Teruel'),
(4198,2,'Tērvetes novads'),
(2272,2,'Tete'),
(2258,2,'Tetouan'),
(3669,2,'Texas'),
(1861,2,'Thaba-Tseka'),
(1290,2,'Thessaly'),
(2896,2,'Thies'),
(1987,2,'Thiladhunmathi Dhekunu'),
(1986,2,'Thiladhunmathi Uthuru'),
(396,2,'Thimphu'),
(470,2,'Three Brothers'),
(3114,2,'Thurgau'),
(1269,2,'Thüringen'),
(1969,2,'Thyolo'),
(711,2,'Tianjin'),
(111,2,'Tiaret'),
(840,2,'Tiassale'),
(3115,2,'Ticino'),
(838,2,'Tiebissou'),
(178,2,'Tierra del Fuego'),
(2189,2,'Tighina'),
(1077,2,'Tigray'),
(2386,2,'Tillaberi'),
(2716,2,'Timiș'),
(112,2,'Tindouf'),
(839,2,'Tingrela'),
(2428,2,'Tinian'),
(113,2,'Tipaza'),
(1607,2,'Tipperary'),
(67,2,'Tirane'),
(2126,2,'Tiris Zemmour'),
(205,2,'Tirol'),
(114,2,'Tissemsilt'),
(3991,2,'Tivat'),
(115,2,'Tizi Ouzou'),
(2259,2,'Tiznit'),
(2173,2,'Tlaxcala'),
(116,2,'Tlemcen'),
(1942,2,'Toamasina'),
(3290,2,'Tobago'),
(466,2,'Tocantins'),
(1695,2,'Tochigi'),
(2959,2,'Togdheer'),
(3388,2,'Tokat'),
(2110,2,'Toke'),
(1696,2,'Tokushima'),
(1697,2,'Tokyo'),
(359,2,'Toledo'),
(3016,2,'Toledo'),
(1943,2,'Toliara'),
(749,2,'Tolima'),
(4462,2,'Tolna'),
(1368,2,'Tombali Region'),
(2013,2,'Tombouctou'),
(3274,2,'Tongatapu'),
(4015,2,'Toplica'),
(3725,2,'Torba'),
(3600,2,'Torfaen'),
(3935,2,'Torino'),
(3451,2,'Tororo'),
(3717,2,'Toshkent City'),
(3718,2,'Toshkent Region'),
(1324,2,'Totonicapan'),
(1698,2,'Tottori'),
(841,2,'Touba'),
(1358,2,'Tougue'),
(842,2,'Toulepleu'),
(843,2,'Toumodi'),
(2203,2,'Tov'),
(270,2,'Tovuz'),
(1699,2,'Toyama'),
(3312,2,'Tozeur'),
(3389,2,'Trabzon'),
(3257,2,'Trang'),
(3936,2,'Trapani'),
(2127,2,'Trarza'),
(397,2,'Trashigang'),
(398,2,'Trashiyangste'),
(3258,2,'Trat'),
(429,2,'Trebinje'),
(3705,2,'Treinta y Tres'),
(1655,2,'Trelawny Parish'),
(2930,2,'Trenčiansky'),
(3937,2,'Trento'),
(3938,2,'Treviso'),
(1903,2,'Triesen'),
(1906,2,'Triesenberg'),
(3939,2,'Trieste'),
(2834,2,'Trinity Palmetto Point'),
(1504,2,'Tripura'),
(2931,2,'Trnavský'),
(2446,2,'Troms'),
(399,2,'Trongsa'),
(66,2,'Tropoje'),
(3747,2,'Trujillo'),
(400,2,'Tsirang'),
(1425,2,'Tsuen Wan New Territories'),
(2860,2,'Tuamasaga'),
(1897,2,'Tubruq'),
(179,2,'Tucuman'),
(1426,2,'Tuen Mun New Territories'),
(4199,2,'Tukuma novads'),
(2717,2,'Tulcea'),
(2550,2,'Tumbes'),
(3284,2,'Tunapuna/Piarco'),
(3390,2,'Tunceli'),
(999,2,'Tungurahua'),
(3313,2,'Tunis'),
(1294,2,'Tunu'),
(478,2,'Tutong'),
(545,2,'Tuy'),
(415,2,'Tuzlanski Kanton'),
(3601,2,'Tyne and Wear'),
(2313,2,'Uaboe'),
(3259,2,'Ubon Ratchathani'),
(271,2,'Ucar'),
(2551,2,'Ucayali'),
(3940,2,'Udine'),
(3260,2,'Udon Thani'),
(145,2,'Uige'),
(2111,2,'Ujae'),
(2112,2,'Ujelang'),
(2196,2,'Ulanbaatar'),
(3992,2,'Ulcinj'),
(4245,2,'Ulsan-gwangyeoksi'),
(4445,2,'Ulytau'),
(3512,2,'Umm al Qaywayn'),
(2677,2,'Umm Sa\'id'),
(2678,2,'Umm Salal'),
(2820,2,'Umutara'),
(2190,2,'Ungheni'),
(4028,2,'Unity'),
(413,2,'Unsko-Sanski Kanton'),
(1377,2,'Upper Demerara-Berbice'),
(1276,2,'Upper East Region'),
(4029,2,'Upper Nile'),
(1240,2,'Upper River'),
(1378,2,'Upper Takutu-Upper Essequibo'),
(1277,2,'Upper West Region'),
(3089,2,'Uppsala'),
(3116,2,'Uri'),
(3391,2,'Uşak'),
(889,2,'Ústecký'),
(1040,2,'Usulutan'),
(3670,2,'Utah'),
(1919,2,'Utena'),
(3261,2,'Uthai Thani'),
(2113,2,'Utirik'),
(2338,2,'Utrecht'),
(1505,2,'Uttar Pradesh'),
(3262,2,'Uttaradit'),
(4343,2,'Uttarakhand'),
(3029,2,'Uva'),
(2202,2,'Uvs'),
(2861,2,'Va\'a-o-Fonoti'),
(2133,2,'Vacoas-Phoenix'),
(1900,2,'Vaduz'),
(4201,2,'Vaiņodes novads'),
(2862,2,'Vaisigano'),
(3423,2,'Vaitupu'),
(653,2,'Vakaga'),
(1209,2,'Val d\'Oise'),
(1208,2,'Val de Marne'),
(3117,2,'Valais'),
(2719,2,'Vâlcea'),
(3602,2,'Vale of Glamorgan'),
(3017,2,'Valencia'),
(1066,2,'Valgamaa (Valga)'),
(4204,2,'Valkas novads'),
(3018,2,'Valladolid'),
(1408,2,'Valle'),
(750,2,'Valle del Cauca'),
(2063,2,'Valletta'),
(4205,2,'Valmiera'),
(683,2,'Valparaiso'),
(965,2,'Valverde'),
(3392,2,'Van'),
(1197,2,'Var'),
(4208,2,'Varakļānu novads'),
(863,2,'Varaždinska'),
(4466,2,'Vardarski'),
(3941,2,'Varese'),
(3748,2,'Vargas'),
(4209,2,'Vārkavas novads'),
(3090,2,'Värmland'),
(501,2,'Varna'),
(4463,2,'Vas'),
(2718,2,'Vaslui'),
(3091,2,'Västerbotten'),
(3092,2,'Västernorrland'),
(3093,2,'Västmanland'),
(3094,2,'Västra Götaland'),
(1198,2,'Vaucluse'),
(3118,2,'Vaud'),
(751,2,'Vaupes'),
(3275,2,'Vava\'u'),
(844,2,'Vavoua'),
(189,2,'Vayots\' Dzor'),
(4210,2,'Vecpiebalgas novads'),
(4211,2,'Vecumnieku novads'),
(502,2,'Veliko Tarnovo'),
(1199,2,'Vend&eacute;e'),
(3942,2,'Venezia'),
(4212,2,'Ventspils'),
(4213,2,'Ventspils novads'),
(2174,2,'Veracruz de Ignacio de la Llave'),
(2488,2,'Veraguas'),
(3943,2,'Verbano-Cusio-Ossola'),
(3944,2,'Vercelli'),
(3671,2,'Vermont'),
(3945,2,'Verona'),
(2447,2,'Vest-Agder'),
(1473,2,'Vestfiroir'),
(2448,2,'Vestfold'),
(1474,2,'Vesturland'),
(4464,2,'Veszprém'),
(2666,2,'Viana do Castelo'),
(1924,2,'Vianden'),
(3946,2,'Vibo Valentia'),
(3947,2,'Vicenza'),
(752,2,'Vichada'),
(197,2,'Victoria'),
(2077,2,'Victoria'),
(503,2,'Vidin'),
(1200,2,'Vienne'),
(1801,2,'Vientiane'),
(1814,2,'Vientiane'),
(4215,2,'Viesītes novads'),
(2845,2,'Vieux-Fort'),
(2667,2,'Vila Real'),
(4217,2,'Viļakas novads'),
(4219,2,'Viļānu novads'),
(1067,2,'Viljandimaa (Viljandi)'),
(882,2,'Villa Clara'),
(1920,2,'Vilnius'),
(3501,2,'Vinnytska'),
(978,2,'Viqueque'),
(3672,2,'Virgin Islands'),
(3673,2,'Virginia'),
(864,2,'Virovitičko-podravska'),
(2668,2,'Viseu'),
(3948,2,'Viterbo'),
(343,2,'Vitsyebskaya (Vitsyebsk)'),
(352,2,'Vlaams Brabant'),
(426,2,'Vlasenica'),
(68,2,'Vlore'),
(1278,2,'Volta Region'),
(3502,2,'Volynska'),
(206,2,'Vorarlberg'),
(1068,2,'Vorumaa (Voru)'),
(1202,2,'Vosges'),
(2720,2,'Vrancea'),
(504,2,'Vratza'),
(865,2,'Vukovarsko-srijemska'),
(901,2,'Vysočina'),
(2360,2,'Waikato'),
(2361,2,'Wairarapa'),
(1700,2,'Wakayama'),
(3686,2,'Wake Island'),
(3436,2,'Wakiso'),
(3788,2,'Wallis'),
(1413,2,'Wan Chai Hong Kong Island'),
(401,2,'Wangdue Phodrang'),
(3069,2,'Wanica'),
(3059,2,'Warab'),
(31,2,'Wardak'),
(2644,2,'Warminsko-Mazurskie'),
(4030,2,'Warrap'),
(382,2,'Warwick'),
(3603,2,'Warwickshire'),
(3674,2,'Washington'),
(1571,2,'Wasit'),
(1608,2,'Waterford'),
(2359,2,'Wellington'),
(599,2,'West (Ouest)'),
(1546,2,'West Azarbaijan'),
(3999,2,'West Bačka'),
(1506,2,'West Bengal'),
(3414,2,'West Caicos'),
(2362,2,'West Coast'),
(3604,2,'West Dunbartonshire'),
(638,2,'West End'),
(314,2,'West Grand Bahama'),
(1291,2,'West Greece'),
(719,2,'West Island'),
(3605,2,'West Lothian'),
(1292,2,'West Macedonia'),
(3606,2,'West Midlands'),
(2508,2,'West New Britain'),
(3607,2,'West Sussex'),
(3675,2,'West Virginia'),
(3608,2,'West Yorkshire'),
(353,2,'West-Vlaanderen'),
(121,2,'Western'),
(639,2,'Western'),
(1241,2,'Western'),
(1740,2,'Western'),
(2506,2,'Western'),
(2924,2,'Western'),
(2942,2,'Western'),
(3030,2,'Western'),
(3831,2,'Western'),
(198,2,'Western Australia'),
(4031,2,'Western Bahr el-Ghazal'),
(2969,2,'Western Cape'),
(1083,2,'Western Division'),
(4032,2,'Western Equatoria'),
(2507,2,'Western Highlands'),
(3609,2,'Western Isles'),
(1279,2,'Western Region'),
(1609,2,'Westmeath'),
(1656,2,'Westmoreland Parish'),
(1610,2,'Wexford'),
(1611,2,'Wicklow'),
(2645,2,'Wielkopolskie'),
(207,2,'Wien'),
(3610,2,'Wiltshire'),
(1925,2,'Wiltz'),
(3676,2,'Wisconsin'),
(1228,2,'Woleu-Ntem'),
(1417,2,'Wong Tai Sin Kowloon'),
(2960,2,'Woqooyi Galbeed'),
(3611,2,'Worcestershire'),
(2114,2,'Wotho'),
(2115,2,'Wotje'),
(3612,2,'Wrexham'),
(3677,2,'Wyoming'),
(273,2,'Xacmaz'),
(2080,2,'Xagra'),
(1815,2,'Xaignabouli'),
(1818,2,'Xaisomboun'),
(272,2,'Xankandi'),
(274,2,'Xanlar'),
(1816,2,'Xekong'),
(2081,2,'Xewkija'),
(2064,2,'Xgajra'),
(1817,2,'Xiangkhoang'),
(712,2,'Xinjiang'),
(275,2,'Xizi'),
(276,2,'Xocali'),
(277,2,'Xocavand'),
(3719,2,'Xorazm'),
(1898,2,'Yafran'),
(546,2,'Yagha'),
(3263,2,'Yala'),
(3393,2,'Yalova'),
(1701,2,'Yamagata'),
(1702,2,'Yamaguchi'),
(1703,2,'Yamanashi'),
(505,2,'Yambol'),
(845,2,'Yamoussoukro'),
(2280,2,'Yangon'),
(2180,2,'Yap'),
(3749,2,'Yaracuy'),
(278,2,'Yardimli'),
(2314,2,'Yaren'),
(3264,2,'Yasothon'),
(547,2,'Yatenga'),
(1418,2,'Yau Tsim Mong Kowloon'),
(1560,2,'Yazd'),
(190,2,'Yerevan'),
(279,2,'Yevlax'),
(2423,2,'Yobe'),
(1537,2,'Yogyakarta'),
(1359,2,'Yomou'),
(1203,2,'Yonne'),
(1409,2,'Yoro'),
(3394,2,'Yozgat'),
(1800,2,'Ysyk-Kol'),
(2175,2,'Yucatan'),
(1427,2,'Yuen Long New Territories'),
(614,2,'Yukon Territory'),
(3464,2,'Yumbe'),
(3152,2,'Yun-lin'),
(713,2,'Yunnan'),
(1192,2,'Yvelines'),
(2065,2,'Zabbar'),
(3993,2,'Žabljak'),
(32,2,'Zabol'),
(1325,2,'Zacapa'),
(2176,2,'Zacatecas'),
(2646,2,'Zachodniopomorskie'),
(866,2,'Zadarska'),
(3314,2,'Zaghouan'),
(867,2,'Zagrebačka'),
(146,2,'Zaire'),
(4009,2,'Zaječar'),
(3503,2,'Zakarpatska'),
(4465,2,'Zala'),
(2627,2,'Zambales'),
(2273,2,'Zambezia'),
(2628,2,'Zamboanga del Norte'),
(2629,2,'Zamboanga del Sur'),
(2630,2,'Zamboanga Sibugay'),
(2424,2,'Zamfara'),
(3020,2,'Zamora'),
(1000,2,'Zamora Chinchipe'),
(280,2,'Zangilan'),
(1544,2,'Zanjan'),
(3186,2,'Zanzibar Central/South'),
(3187,2,'Zanzibar North'),
(3188,2,'Zanzibar Urban/West'),
(422,2,'Zapadnobosanska'),
(420,2,'Zapadnohercegovacka Zupanija'),
(3504,2,'Zaporizka'),
(281,2,'Zaqatala'),
(3021,2,'Zaragoza'),
(282,2,'Zardab'),
(3960,2,'Zasavska'),
(2066,2,'Zebbug'),
(2082,2,'Zebbug'),
(2339,2,'Zeeland'),
(2067,2,'Zejtun'),
(416,2,'Zenicko-Dobojski Kanton'),
(1732,2,'Zhambyl'),
(714,2,'Zhejiang'),
(402,2,'Zhemgang'),
(3505,2,'Zhytomyrskа'),
(2897,2,'Ziguinchor'),
(2932,2,'Žilinský'),
(4221,2,'Zilupes novads'),
(2387,2,'Zinder'),
(548,2,'Ziro'),
(4010,2,'Zlatibor'),
(902,2,'Zlínský'),
(1899,2,'Zlitan'),
(1970,2,'Zomba'),
(549,2,'Zondoma'),
(3395,2,'Zonguldak'),
(371,2,'Zou'),
(550,2,'Zoundweogo'),
(846,2,'Zuenoula'),
(2456,2,'Zufar'),
(3119,2,'Zug'),
(2340,2,'Zuid-Holland'),
(3750,2,'Zulia'),
(3120,2,'Zürich'),
(2068,2,'Zurrieq'),
(4278,2,'Алтайский край'),
(4284,2,'Амурская область'),
(4285,2,'Архангельская область'),
(4286,2,'Астраханская область'),
(4287,2,'Белгородская область'),
(4288,2,'Брянская область'),
(4289,2,'Владимирская область'),
(4290,2,'Волгоградская область'),
(4291,2,'Вологодская область'),
(4292,2,'Воронежская область'),
(4335,2,'Еврейская автономная область'),
(4331,2,'Забайкальский край'),
(4293,2,'Ивановская область'),
(4294,2,'Иркутская область'),
(4263,2,'Кабардино-Балкарская Республика'),
(4295,2,'Калининградская область'),
(4296,2,'Калужская область'),
(4297,2,'Камчатский край'),
(4265,2,'Карачаево-Черкесская Республика'),
(4298,2,'Кемеровская область'),
(4299,2,'Кировская область'),
(4300,2,'Костромская область'),
(4279,2,'Краснодарский край'),
(4280,2,'Красноярский край'),
(4301,2,'Курганская область'),
(4302,2,'Курская область'),
(4303,2,'Ленинградская область'),
(4304,2,'Липецкая область'),
(4305,2,'Магаданская область'),
(4333,2,'Москва'),
(4306,2,'Московская область'),
(4307,2,'Мурманская область'),
(4336,2,'Ненецкий автономный округ'),
(4308,2,'Нижегородская область'),
(4309,2,'Новгородская область'),
(4310,2,'Новосибирская область'),
(4311,2,'Омская область'),
(4312,2,'Оренбургская область'),
(4313,2,'Орловская область'),
(4314,2,'Пензенская область'),
(4315,2,'Пермский край'),
(4281,2,'Приморский край'),
(4316,2,'Псковская область'),
(4257,2,'Республика Адыгея'),
(4260,2,'Республика Алтай'),
(4258,2,'Республика Башкортостан'),
(4259,2,'Республика Бурятия'),
(4261,2,'Республика Дагестан'),
(4262,2,'Республика Ингушетия'),
(4264,2,'Республика Калмыкия'),
(4266,2,'Республика Карелия'),
(4267,2,'Республика Коми'),
(4268,2,'Республика Марий Эл'),
(4269,2,'Республика Мордовия'),
(4270,2,'Республика Саха (Якутия)'),
(4271,2,'Республика Северная Осетия — Алания'),
(4272,2,'Республика Татарстан'),
(4273,2,'Республика Тыва'),
(4275,2,'Республика Хакасия'),
(4317,2,'Ростовская область'),
(4318,2,'Рязанская область'),
(4319,2,'Самарская область'),
(4334,2,'Санкт-Петербург'),
(4320,2,'Саратовская область'),
(4321,2,'Сахалинская область'),
(4322,2,'Свердловская область'),
(4323,2,'Смоленская область'),
(4282,2,'Ставропольский край'),
(4324,2,'Тамбовская область'),
(4325,2,'Тверская область'),
(4326,2,'Томская область'),
(4327,2,'Тульская область'),
(4328,2,'Тюменская область'),
(4274,2,'Удмуртская Республика'),
(4329,2,'Ульяновская область'),
(4283,2,'Хабаровский край'),
(4337,2,'Ханты-Мансийский автономный округ — Югра'),
(4330,2,'Челябинская область'),
(4276,2,'Чеченская Республика'),
(4277,2,'Чувашская Республика'),
(4338,2,'Чукотский автономный округ'),
(4339,2,'Ямало-Ненецкий автономный округ'),
(4332,2,'Ярославская область');
/*!40000 ALTER TABLE `oc_zone_description` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oc_zone_to_geo_zone`
--

DROP TABLE IF EXISTS `oc_zone_to_geo_zone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_zone_to_geo_zone` (
  `zone_to_geo_zone_id` int(11) NOT NULL AUTO_INCREMENT,
  `geo_zone_id` int(11) DEFAULT NULL,
  `country_id` int(11) DEFAULT NULL,
  `zone_id` int(11) DEFAULT 0,
  PRIMARY KEY (`zone_to_geo_zone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oc_zone_to_geo_zone`
--

LOCK TABLES `oc_zone_to_geo_zone` WRITE;
/*!40000 ALTER TABLE `oc_zone_to_geo_zone` DISABLE KEYS */;
INSERT INTO `oc_zone_to_geo_zone` VALUES
(1,4,222,0),
(2,3,222,3513),
(3,3,222,3514),
(4,3,222,3515),
(5,3,222,3516),
(6,3,222,3517),
(7,3,222,3518),
(8,3,222,3519),
(9,3,222,3520),
(10,3,222,3521),
(11,3,222,3522),
(12,3,222,3523),
(13,3,222,3524),
(14,3,222,3525),
(15,3,222,3526),
(16,3,222,3527),
(17,3,222,3528),
(18,3,222,3529),
(19,3,222,3530),
(20,3,222,3531),
(21,3,222,3532),
(22,3,222,3533),
(23,3,222,3534),
(24,3,222,3535),
(25,3,222,3536),
(26,3,222,3537),
(27,3,222,3538),
(28,3,222,3539),
(29,3,222,3540),
(30,3,222,3541),
(31,3,222,3542),
(32,3,222,3543),
(33,3,222,3544),
(34,3,222,3545),
(35,3,222,3546),
(36,3,222,3547),
(37,3,222,3548),
(38,3,222,3549),
(39,3,222,3550),
(40,3,222,3551),
(41,3,222,3552),
(42,3,222,3553),
(43,3,222,3554),
(44,3,222,3555),
(45,3,222,3556),
(46,3,222,3557),
(47,3,222,3558),
(48,3,222,3559),
(49,3,222,3560),
(50,3,222,3561),
(51,3,222,3562),
(52,3,222,3563),
(53,3,222,3564),
(54,3,222,3565),
(55,3,222,3566),
(56,3,222,3567),
(57,3,222,3568),
(58,3,222,3569),
(59,3,222,3570),
(60,3,222,3571),
(61,3,222,3572),
(62,3,222,3573),
(63,3,222,3574),
(64,3,222,3575),
(65,3,222,3576),
(66,3,222,3577),
(67,3,222,3578),
(68,3,222,3579),
(69,3,222,3580),
(70,3,222,3581),
(71,3,222,3582),
(72,3,222,3583),
(73,3,222,3584),
(74,3,222,3585),
(75,3,222,3586),
(76,3,222,3587),
(77,3,222,3588),
(78,3,222,3589),
(79,3,222,3590),
(80,3,222,3591),
(81,3,222,3592),
(82,3,222,3593),
(83,3,222,3594),
(84,3,222,3595),
(85,3,222,3596),
(86,3,222,3597),
(87,3,222,3598),
(88,3,222,3599),
(89,3,222,3600),
(90,3,222,3601),
(91,3,222,3602),
(92,3,222,3603),
(93,3,222,3604),
(94,3,222,3605),
(95,3,222,3606),
(96,3,222,3607),
(97,3,222,3608),
(98,3,222,3609),
(99,3,222,3610),
(100,3,222,3611),
(101,3,222,3612),
(102,3,222,3949),
(103,3,222,3950),
(104,3,222,3951),
(105,3,222,3952),
(106,3,222,3953),
(107,3,222,3954),
(108,3,222,3955);
/*!40000 ALTER TABLE `oc_zone_to_geo_zone` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-12 15:15:15

/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: opencart
-- ------------------------------------------------------
-- Server version	11.4.14-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `oc_session`
--

DROP TABLE IF EXISTS `oc_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_session` (
  `session_id` varchar(32) NOT NULL,
  `data` mediumtext DEFAULT NULL,
  `expire` datetime DEFAULT NULL,
  PRIMARY KEY (`session_id`),
  KEY `expire` (`expire`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_cart`
--

DROP TABLE IF EXISTS `oc_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_cart` (
  `cart_id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT 0,
  `customer_id` int(11) DEFAULT 0,
  `session_id` varchar(32) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `subscription_plan_id` int(11) DEFAULT 0,
  `option` text DEFAULT NULL,
  `quantity` int(5) DEFAULT NULL,
  `override` text DEFAULT NULL,
  `price` decimal(15,4) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `cart_id` (`customer_id`,`session_id`,`product_id`,`subscription_plan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_order`
--

DROP TABLE IF EXISTS `oc_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `subscription_id` int(11) DEFAULT 0,
  `invoice_no` int(11) DEFAULT 0,
  `invoice_prefix` varchar(26) DEFAULT NULL,
  `transaction_id` varchar(100) DEFAULT NULL,
  `store_id` int(11) DEFAULT 0,
  `store_name` varchar(64) DEFAULT NULL,
  `store_url` varchar(255) DEFAULT NULL,
  `customer_id` int(11) DEFAULT 0,
  `customer_group_id` int(11) DEFAULT 0,
  `firstname` varchar(32) DEFAULT NULL,
  `lastname` varchar(32) DEFAULT NULL,
  `email` varchar(96) DEFAULT NULL,
  `telephone` varchar(32) DEFAULT NULL,
  `custom_field` text DEFAULT NULL,
  `payment_address_id` int(11) DEFAULT 0,
  `payment_firstname` varchar(32) DEFAULT NULL,
  `payment_lastname` varchar(32) DEFAULT NULL,
  `payment_company` varchar(60) DEFAULT NULL,
  `payment_address_1` varchar(128) DEFAULT NULL,
  `payment_address_2` varchar(128) DEFAULT NULL,
  `payment_city` varchar(128) DEFAULT NULL,
  `payment_postcode` varchar(10) DEFAULT NULL,
  `payment_country` varchar(128) DEFAULT NULL,
  `payment_country_id` int(11) DEFAULT 0,
  `payment_zone` varchar(128) DEFAULT NULL,
  `payment_zone_id` int(11) DEFAULT 0,
  `payment_address_format` text DEFAULT NULL,
  `payment_custom_field` text DEFAULT NULL,
  `payment_method` text DEFAULT NULL,
  `shipping_address_id` int(11) DEFAULT NULL,
  `shipping_firstname` varchar(32) DEFAULT NULL,
  `shipping_lastname` varchar(32) DEFAULT NULL,
  `shipping_company` varchar(60) DEFAULT NULL,
  `shipping_address_1` varchar(128) DEFAULT NULL,
  `shipping_address_2` varchar(128) DEFAULT NULL,
  `shipping_city` varchar(128) DEFAULT NULL,
  `shipping_postcode` varchar(10) DEFAULT NULL,
  `shipping_country` varchar(128) DEFAULT NULL,
  `shipping_country_id` int(11) DEFAULT 0,
  `shipping_zone` varchar(128) DEFAULT NULL,
  `shipping_zone_id` int(11) DEFAULT 0,
  `shipping_address_format` text DEFAULT NULL,
  `shipping_custom_field` text DEFAULT NULL,
  `shipping_method` text DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `total` decimal(15,4) DEFAULT 0.0000,
  `order_status_id` int(11) DEFAULT 0,
  `affiliate_id` int(11) DEFAULT 0,
  `commission` decimal(15,4) DEFAULT NULL,
  `marketing_id` int(11) DEFAULT 0,
  `tracking` varchar(64) DEFAULT NULL,
  `language_id` int(11) DEFAULT NULL,
  `language_code` varchar(5) DEFAULT NULL,
  `currency_id` int(11) DEFAULT NULL,
  `currency_code` varchar(3) DEFAULT NULL,
  `currency_value` decimal(15,8) DEFAULT 1.00000000,
  `ip` varchar(40) DEFAULT NULL,
  `forwarded_ip` varchar(40) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `accept_language` varchar(255) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `email` (`email`),
  KEY `order_status_id` (`order_status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_order_history`
--

DROP TABLE IF EXISTS `oc_order_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_history` (
  `order_history_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `order_status_id` int(11) DEFAULT 0,
  `notify` tinyint(1) DEFAULT 0,
  `comment` text DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`order_history_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_order_product`
--

DROP TABLE IF EXISTS `oc_order_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_product` (
  `order_product_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `master_id` int(11) DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `model` varchar(64) DEFAULT NULL,
  `quantity` int(4) DEFAULT 1,
  `price` decimal(15,4) DEFAULT 0.0000,
  `total` decimal(15,4) DEFAULT 0.0000,
  `tax` decimal(15,4) DEFAULT 0.0000,
  `reward` int(8) DEFAULT 0,
  PRIMARY KEY (`order_product_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_order_total`
--

DROP TABLE IF EXISTS `oc_order_total`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_total` (
  `order_total_id` int(10) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `extension` varchar(255) DEFAULT NULL,
  `code` varchar(32) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `value` decimal(15,4) DEFAULT 0.0000,
  `sort_order` int(3) DEFAULT 0,
  PRIMARY KEY (`order_total_id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_order_option`
--

DROP TABLE IF EXISTS `oc_order_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_order_option` (
  `order_option_id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) DEFAULT NULL,
  `order_product_id` int(11) DEFAULT NULL,
  `product_option_id` int(11) DEFAULT NULL,
  `product_option_value_id` int(11) DEFAULT 0,
  `name` varchar(255) DEFAULT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`order_option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_customer_activity`
--

DROP TABLE IF EXISTS `oc_customer_activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_customer_activity` (
  `customer_activity_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `key` varchar(64) DEFAULT NULL,
  `data` text DEFAULT NULL,
  `ip` varchar(40) DEFAULT NULL,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`customer_activity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `oc_user`
--

DROP TABLE IF EXISTS `oc_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oc_user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_group_id` int(11) DEFAULT 0,
  `username` varchar(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `firstname` varchar(32) DEFAULT NULL,
  `lastname` varchar(32) DEFAULT NULL,
  `email` varchar(96) DEFAULT NULL,
  `image` varchar(255) DEFAULT '',
  `ip` varchar(40) DEFAULT '',
  `status` tinyint(1) DEFAULT 0,
  `date_added` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-12 15:15:15
