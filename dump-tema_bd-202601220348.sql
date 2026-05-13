-- MariaDB dump 10.19  Distrib 10.4.27-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: tema_bd
-- ------------------------------------------------------
-- Server version	10.4.27-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `artist_genres`
--

DROP TABLE IF EXISTS `artist_genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `artist_genres` (
  `artist_id` int(11) NOT NULL,
  `genre_id` int(11) NOT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`artist_id`,`genre_id`),
  KEY `genre_id` (`genre_id`),
  CONSTRAINT `artist_genres_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artists` (`artist_id`),
  CONSTRAINT `artist_genres_ibfk_2` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artist_genres`
--

LOCK TABLES `artist_genres` WRITE;
/*!40000 ALTER TABLE `artist_genres` DISABLE KEYS */;
INSERT INTO `artist_genres` VALUES (1,1,'2024-01-01 08:00:00'),(2,2,'2024-01-01 08:00:00'),(3,3,'2024-01-01 08:00:00'),(3,4,'2024-02-15 09:00:00'),(4,6,'2024-01-01 08:00:00'),(5,5,'2024-01-01 08:00:00'),(6,7,'2024-01-01 08:00:00'),(7,8,'2024-03-01 10:00:00'),(8,2,'2024-03-15 11:00:00'),(9,1,'2024-04-01 11:00:00');
/*!40000 ALTER TABLE `artist_genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artists`
--

DROP TABLE IF EXISTS `artists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `artists` (
  `artist_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(128) DEFAULT NULL,
  `stage_name` varchar(128) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `photo_url` text DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `website` text DEFAULT NULL,
  `social_links` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`artist_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artists`
--

LOCK TABLES `artists` WRITE;
/*!40000 ALTER TABLE `artists` DISABLE KEYS */;
INSERT INTO `artists` VALUES (1,'Andrei Stoian','Andu','Comediant specializat in observatii despre viata de birou.','url_foto_1','andi.stoian@email.com','0740100100','www.andustandup.ro','insta/andu','2025-11-19 23:00:27','2025-11-19 23:00:27'),(2,'Cristina Popa','Cris','Experta in improvizatie si umor de situatie.','url_foto_2','cristina.popa@email.com','0788888888','www.crisimprov.ro','fb/cris','2025-11-19 23:00:27','2026-01-22 01:12:18'),(3,'Mihai Dan','MD','Umor negru si satira politica acida.','url_foto_3','mihai.dan@email.com','0740100102','www.mdofficial.ro','youtube/md','2025-11-19 23:00:27','2025-11-19 23:00:27'),(4,'Ioana Barbu','IoanaB','Comedie bazata pe storytelling si experiente personale.','url_foto_4','ioana.barbu@email.com','0740100103','www.ioanab.ro','insta/ioanab','2025-11-19 23:00:27','2025-11-19 23:00:27'),(5,'Florin Ristea','Flo','Comediant cu glume bazate pe one-liners.','url_foto_5','florin.ristea@email.com','0740100104','www.flostandup.ro','fb/flo','2025-11-19 23:00:27','2025-11-19 23:00:27'),(6,'Radu Marin','Radu','Comedie muzicala, parodii si cantece umoristice.','url_foto_6','radu.marin@email.com','0740100105','www.radumusic.ro','youtube/radu','2025-11-19 23:00:27','2025-11-19 23:00:27'),(7,'Liana Stanciu','Lia','Umor absurd si schite scurte.','url_foto_7','liana.stanciu@email.com','0740100106','www.liastories.ro','insta/lia','2025-11-19 23:00:27','2025-11-19 23:00:27'),(8,'Vlad Cosma','VladC','Se specializeaza in umor fizic si de improvizatie.','url_foto_8','vlad.cosma@email.com','0740100107','www.vladcomedy.ro','fb/vladc','2025-11-19 23:00:27','2025-11-19 23:00:27'),(9,'Alexandru Vasile','AV','Comedie curata, focus pe familie si relatii.','url_foto_9','alexandru.vasile@email.com','0740100108','www.avhumor.ro','youtube/av','2025-11-19 23:00:27','2025-11-19 23:00:27'),(10,'Simona Dinescu','Sima','Umor bazat pe diferente culturale si calatorii.','url_foto_10','simona.dinescu@email.com','0740100109','www.simatours.ro','insta/sima','2025-11-19 23:00:27','2025-11-19 23:00:27');
/*!40000 ALTER TABLE `artists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` timestamp NOT NULL DEFAULT current_timestamp(),
  `preferences` text DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Mocanu Alin','Popa','alin.popa@gmail.com','0760111111','cus_hash1','2024-05-01 07:00:00','2025-11-19 16:30:00','{\"gen\": \"Stand-Up Clasic\"}'),(2,'Dana','Voicu','dana.voicu@yahoo.com','0760222222','cus_hash2','2024-05-05 08:30:00','2025-11-15 18:00:00','{\"oras\": \"Cluj\"}'),(3,'Cristian','Dinu','cristian.dinu@outlook.com','0760333333','cus_hash3','2024-05-10 09:45:00','2025-11-10 10:00:00','{\"gen\": \"Satira Politica\"}'),(4,'Andreea','Stoica','andreea.stoica@gmail.com','0760444444','cus_hash4','2024-05-15 11:00:00','2025-11-18 17:15:00','{\"oras\": \"Bucuresti\"}'),(5,'George','Mihai','george.mihai@yahoo.com','0760555555','cus_hash5','2024-05-20 12:30:00','2025-11-17 08:45:00','{\"gen\": \"Improvizatie\"}'),(6,'Sorina','Radu','sorina.radu@outlook.com','0760666666','cus_hash6','2024-05-25 13:00:00','2025-11-16 09:00:00','{\"oras\": \"Timisoara\"}'),(7,'Marian','Costea','marian.costea@gmail.com','0760777777','cus_hash7','2024-06-01 14:00:00','2025-11-14 20:30:00','{\"gen\": \"Black Comedy\"}'),(8,'Diana','Neagu','diana.neagu@yahoo.com','0760888888','cus_hash8','2024-06-05 15:30:00','2025-11-13 12:00:00','{\"oras\": \"Iasi\"}'),(9,'Vasile','Iacob','vasile.iacob@outlook.com','0760999999','cus_hash9','2024-06-10 16:00:00','2025-11-12 14:30:00','{\"gen\": \"Storytelling\"}'),(10,'Eliza','Dinu','eliza.dinu@gmail.com','0760000000','cus_hash10','2024-06-15 17:15:00','2025-11-11 16:00:00','{\"oras\": \"Brasov\"}'),(11,'Ana-Maria','Iacob','anaiacob484@gmail.com','0747976757','5ce836aa58ada060a752cd792242ef9e9ab6a4fa59ef965cb293c6926d757278','2026-01-07 13:41:17','2026-01-07 13:41:17',NULL),(12,'Ana-Maria','Iacob','anaiacob@gmail.com','0747976757',NULL,'2026-01-21 13:52:31','2026-01-21 13:52:31',NULL);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `genres` (
  `genre_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`genre_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genres`
--

LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES (1,'Stand-Up Clasic','Comedie bazata pe observatii cotidiene.'),(2,'Improvizatie','Spectacol spontan, bazat pe sugestiile publicului.'),(3,'Satira Politica','Umor critic la adresa evenimentelor sociale si politice.'),(4,'Black Comedy','Umor intunecat, tratand subiecte tabu.'),(5,'One-Liner','Umor bazat pe glume scurte si concise.'),(6,'Storytelling','Umor bazat pe povesti personale lungi.'),(7,'Musical Comedy','Comedie ce include elemente muzicale.'),(8,'Sketch Comedy','Serii de scenete scurte, cu personaje diferite.'),(9,'Physical Comedy','Umor bazat pe miscari si expresii faciale.'),(10,'Absurda','Comedie bazata pe logica ilogica.');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `show_id` int(11) DEFAULT NULL,
  `channel` varchar(20) DEFAULT NULL,
  `subject` text DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`notification_id`),
  KEY `customer_id` (`customer_id`),
  KEY `show_id` (`show_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,2,'EMAIL','Confirmare Comanda','Comanda #1 confirmata. Bilete atasate.','2025-11-18 08:00:01','Trimisa'),(2,3,3,'EMAIL','Schimbare Locatie','Show-ul #3 se muta la Clubul Comedian.','2025-11-16 11:00:00','Trimisa'),(3,4,5,'SMS','Remind Eveniment','Nu uita de show-ul din 05.03.2026!','2026-03-04 08:00:00','Trimisa'),(4,5,1,'EMAIL','Oferta VIP','Ofertă specială pentru locurile VIP la show-ul #1.','2025-11-19 13:00:00','Trimisa'),(5,8,4,'EMAIL','Anulare Eveniment','Show-ul #4 a fost anulat. Refund procesat.','2025-11-11 08:00:00','Trimisa'),(6,1,2,'SMS','Biletul tau e pregatit!','Biletul #1 este gata de check-in.','2026-01-14 08:00:00','Trimisa'),(7,6,6,'EMAIL','Confirmare Comanda','Comanda #6 confirmata.','2025-11-13 14:00:01','Trimisa'),(8,7,7,'SMS','Plata Esuata','Plata pentru comanda #7 a esuat. Te rugam sa reincerci.','2025-11-12 15:01:00','Trimisa'),(9,9,9,'EMAIL','Solicitare Review','Ne-ar ajuta parerea ta despre show-ul #9!','2026-01-11 08:00:00','Trimisa'),(10,10,10,'EMAIL','Voucher Discount','Ai primit un voucher de 10% la urmatoarea comanda.','2025-11-20 07:00:00','Trimisa');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `promo_id` int(11) DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `currency` varchar(3) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `promo_id` (`promo_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`promo_id`) REFERENCES `promotions` (`promo_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,180,'RON','Finalizata','2025-11-18 08:00:00','2025-11-19 23:04:47'),(2,2,NULL,50,'RON','Finalizata','2025-11-17 09:30:00','2025-11-19 23:04:47'),(3,3,2,250,'RON','Finalizata','2025-11-16 10:45:00','2025-11-19 23:04:47'),(4,4,3,80,'RON','Finalizata','2025-11-15 12:00:00','2025-11-19 23:04:47'),(5,5,4,1000,'RON','Finalizata','2025-11-14 13:30:00','2025-11-19 23:04:47'),(6,6,NULL,60,'RON','Finalizata','2025-11-13 14:00:00','2025-11-19 23:04:47'),(7,7,5,127.5,'RON','In Asteptare','2025-11-12 15:00:00','2025-11-19 23:04:47'),(8,8,6,70,'RON','Anulata','2025-11-11 16:30:00','2025-11-19 23:04:47'),(9,9,NULL,150,'RON','Finalizata','2025-11-10 17:00:00','2025-11-19 23:04:47'),(10,10,3,40,'RON','Finalizata','2025-11-09 18:15:00','2025-11-19 23:04:47');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performances`
--

DROP TABLE IF EXISTS `performances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `performances` (
  `performance_id` int(11) NOT NULL AUTO_INCREMENT,
  `artist_id` int(11) DEFAULT NULL,
  `show_id` int(11) DEFAULT NULL,
  `slot_order` int(11) DEFAULT NULL,
  `fee` double DEFAULT NULL,
  `start_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `end_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`performance_id`),
  KEY `artist_id` (`artist_id`),
  KEY `show_id` (`show_id`),
  CONSTRAINT `performances_ibfk_1` FOREIGN KEY (`artist_id`) REFERENCES `artists` (`artist_id`),
  CONSTRAINT `performances_ibfk_2` FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performances`
--

LOCK TABLES `performances` WRITE;
/*!40000 ALTER TABLE `performances` DISABLE KEYS */;
INSERT INTO `performances` VALUES (1,1,2,1,1500,'2026-01-15 17:30:00','2026-01-15 19:00:00','Headliner'),(2,2,3,1,1200,'2026-01-20 18:30:00','2026-01-20 20:10:00','Spectacol principal'),(3,3,1,3,2000,'2026-02-01 20:00:00','2026-02-01 21:00:00','Artist invitat special'),(4,5,6,1,1000,'2026-03-10 17:30:00','2026-03-10 18:50:00','One-Liner Show'),(5,6,7,1,1800,'2026-03-15 18:00:00','2026-03-15 20:10:00','Comedie Muzicala'),(6,9,10,1,1400,'2026-02-25 17:30:00','2026-02-25 19:10:00','Headliner'),(7,4,5,1,1600,'2026-03-05 19:00:00','2026-03-05 20:50:00','Storytelling'),(8,7,8,1,1100,'2026-03-20 17:00:00','2026-03-20 18:40:00','Sketchuri'),(9,1,1,1,1000,'2026-02-01 18:00:00','2026-02-01 18:45:00','Opening Act'),(10,8,9,1,1300,'2026-01-10 19:00:00','2026-01-10 20:30:00','Improvizatie');
/*!40000 ALTER TABLE `performances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `promotions` (
  `promo_id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `discount_type` varchar(10) DEFAULT NULL,
  `value` double DEFAULT NULL,
  `min_order_value` double DEFAULT NULL,
  `valid_from` timestamp NOT NULL DEFAULT current_timestamp(),
  `valid_until` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `usage_limit` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`promo_id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'EARLYBIRD10','Reducere 10% pentru cumparare timpurie','PROCENT',0.1,50,'2025-10-31 22:00:00','2025-12-31 21:59:59',500,'2025-10-25 05:00:00'),(2,'GRUP50','Reducere 50 RON la minim 4 bilete','FIX',50,200,'2025-10-31 22:00:00','2026-03-31 20:59:59',200,'2025-10-25 05:00:00'),(3,'STUDENT20','20% discount pentru studenti','PROCENT',0.2,30,'2025-10-31 22:00:00','2026-06-30 20:59:59',1000,'2025-10-25 05:00:00'),(4,'VIPFREE','Bilet gratuit pentru zona VIP','FIX',100,1000,'2025-11-30 22:00:00','2026-01-31 21:59:59',50,'2025-11-20 08:00:00'),(5,'WEEKEND15','15% la spectacolele de weekend','PROCENT',0.15,60,'2025-11-21 22:00:00','2025-12-31 21:59:59',300,'2025-11-18 07:00:00'),(6,'PRIMA100','100 RON reducere la prima comanda','FIX',100,150,'2025-10-31 22:00:00','2026-12-31 21:59:59',1000,'2025-10-01 05:00:00'),(7,'CLUJ25','25% reducere pentru show-urile din Cluj','PROCENT',0.25,75,'2025-10-31 22:00:00','2026-02-28 21:59:59',400,'2025-10-15 07:00:00'),(8,'FREEBEER','O bautura gratuita inclusa (valoare 20 RON)','FIX',20,0,'2025-10-31 22:00:00','2026-03-31 20:59:59',500,'2025-10-05 08:00:00'),(9,'ULTIMAMINA','10% reducere in ultimele 24 de ore','PROCENT',0.1,50,'2025-10-31 22:00:00','2026-12-31 21:59:59',9999,'2025-10-01 09:00:00'),(10,'LOYALTY10','10% reducere pentru clientii fideli','PROCENT',0.1,50,'2024-12-31 22:00:00','2026-12-31 21:59:59',9999,'2024-12-01 12:00:00');
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review_feedback`
--

DROP TABLE IF EXISTS `review_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `review_feedback` (
  `review_id` int(11) NOT NULL AUTO_INCREMENT,
  `show_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `visible` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `show_id` (`show_id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `review_feedback_ibfk_1` FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`),
  CONSTRAINT `review_feedback_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_feedback`
--

LOCK TABLES `review_feedback` WRITE;
/*!40000 ALTER TABLE `review_feedback` DISABLE KEYS */;
INSERT INTO `review_feedback` VALUES (1,9,2,5,'Super spectacol de improvizatie, foarte amuzant!','2026-01-11 10:00:00',1),(2,9,3,4,'Locatia a fost cam aglomerata, dar artistii au fost buni.','2026-01-11 12:30:00',1),(3,2,1,5,'Andu este genial, cele mai bune observatii.','2026-01-16 08:00:00',1),(4,1,5,3,'Am asteptat mai mult de la acest show. A fost ok.','2026-02-02 07:00:00',1),(5,6,6,5,'One-liners-urile au fost excelente, am ras cu lacrimi!','2026-03-11 10:00:00',1),(6,5,4,4,'Povestile au fost interesante, dar ritmul a fost cam lent.','2026-03-06 13:30:00',1),(7,7,9,5,'Format nou si distractiv! Muzica si umor - o combinatie reusita.','2026-03-16 09:00:00',1),(8,10,10,4,'Un show potrivit pentru toata familia. Recomand!','2026-02-26 08:00:00',1),(9,3,7,5,'Cea mai buna seara de impro! Cristina a fost sclipitoare.','2026-01-21 14:00:00',0),(10,2,5,5,'Super atmosfera in Clubul Comedian. Show excelent!','2026-01-16 09:00:00',1);
/*!40000 ALTER TABLE `review_feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat_map`
--

DROP TABLE IF EXISTS `seat_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `seat_map` (
  `seat_id` int(11) NOT NULL AUTO_INCREMENT,
  `venue_id` int(11) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `row` varchar(10) DEFAULT NULL,
  `number` varchar(10) DEFAULT NULL,
  `seat_label` text DEFAULT NULL,
  `price_tier` varchar(30) DEFAULT NULL,
  `is_accessible` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`seat_id`),
  KEY `venue_id` (`venue_id`),
  CONSTRAINT `seat_map_ibfk_1` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat_map`
--

LOCK TABLES `seat_map` WRITE;
/*!40000 ALTER TABLE `seat_map` DISABLE KEYS */;
INSERT INTO `seat_map` VALUES (1,1,'A','1','1','A1-1','Standard',0),(2,1,'A','1','2','A1-2','Standard',0),(3,1,'B','5','10','B5-10','Standard',0),(4,2,'VIP','1','1','V1-1','Premium',0),(5,2,'VIP','1','2','V1-2','Premium',0),(6,3,'Loja','1','1','L1-1','VIP',1),(7,3,'Loja','1','2','L1-2','VIP',1),(8,4,'Parter','10','5','P10-5','Standard',0),(9,5,'Balcon','2','8','B2-8','Standard',0),(10,6,'Fata','3','3','F3-3','Premium',0);
/*!40000 ALTER TABLE `seat_map` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shows`
--

DROP TABLE IF EXISTS `shows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shows` (
  `show_id` int(11) NOT NULL AUTO_INCREMENT,
  `venue_id` int(11) DEFAULT NULL,
  `title` text NOT NULL,
  `subtitle` text DEFAULT NULL,
  `date_time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `duration_minutes` int(11) DEFAULT NULL,
  `capacity_override` int(11) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `ticket_policy` text DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ticket_type` varchar(255) NOT NULL,
  `ticket_price` int(11) DEFAULT NULL,
  PRIMARY KEY (`show_id`),
  KEY `venue_id` (`venue_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `shows_ibfk_1` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`),
  CONSTRAINT `shows_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shows`
--

LOCK TABLES `shows` WRITE;
/*!40000 ALTER TABLE `shows` DISABLE KEYS */;
INSERT INTO `shows` VALUES (1,3,'Spectacolul Anului','Cel mai bun stand-up romanesc','2026-01-21 19:57:18',120,750,'Programat','No Refunds',1,'2026-01-21 19:57:18','2025-11-19 23:03:54','VIP',1000),(2,1,'Observatii de Zi cu Zi','Stand-Up Clasic cu Andu','2026-01-21 19:57:55',90,150,'Sold Out','No Refunds',1,'2026-01-21 19:57:55','2025-11-19 23:03:54','STANDARD',90),(3,2,'Seara de Improvizatie','Publicul dicteaza glumele','2026-01-21 19:58:14',100,500,'Programat','Refund pana la 24h',1,'2026-01-21 19:58:14','2025-11-19 23:03:54','STANDARD',50),(4,4,'Satira la Putere','Umor politic cu MD','2026-01-21 19:58:20',95,100,'Anulat','Refund integral',1,'2026-01-21 19:58:20','2025-11-19 23:03:54','STANDARD',50),(5,5,'Povesti de Calatorie','Storytelling cu IoanaB','2026-01-21 19:58:36',110,600,'Programat','No Refunds',7,'2026-01-21 19:58:36','2025-11-19 23:03:54','PREMIUM',120),(6,6,'Glume la Sec','Cel mai bun One-Liner cu Flo','2026-01-21 19:58:57',80,200,'Programat','No Refunds',7,'2026-01-21 19:58:57','2025-11-19 23:03:54','STANDARD',80),(7,7,'Cabaret Music Show','Umor si Muzica','2026-01-21 19:58:42',130,300,'Programat','Refund pana la 72h',7,'2026-01-21 19:58:42','2025-11-19 23:03:54','PREMIUM',120),(8,8,'Sketchuri Absurde','O serie de scenete neasteptate','2026-01-21 19:59:11',100,700,'Programat','No Refunds',7,'2026-01-21 19:59:11','2025-11-19 23:03:54','STANDARD',100),(9,9,'Best Of Impro','Seara de Improvizatie cu VladC','2026-01-21 19:59:26',90,90,'Terminat','No Refunds',1,'2026-01-21 19:59:26','2025-11-19 23:03:54','PREMIUM',150),(10,10,'Umor pentru Toti','Stand-up de familie','2026-01-21 19:59:32',100,1200,'Programat','No Refunds',7,'2026-01-21 19:59:32','2025-11-19 23:03:54','PREMIUM',150),(11,1,'Standup cu Andu','Standup cu Andu','2026-01-30 21:07:00',120,500,'Programat','No refunds',2,'2026-01-21 21:07:16','2026-01-21 21:07:16','Standard',90);
/*!40000 ALTER TABLE `shows` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staff` (
  `staff_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` text NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `password_hash` text DEFAULT NULL,
  `permissions` text DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,'Popescu Andrei','a.popescu@mgmt.ro','0721001001','Manager Eveniment','hash1','manage_shows',1,'2024-01-10 07:00:00'),(2,'Ionescu Maria','m.ionescu@mgmt.ro','0721002002','Vanzari Bilete','hash2','manage_tickets, manage_orders',1,'2024-01-15 08:30:00'),(3,'Georgescu Ion','i.georgescu@mgmt.ro','0721003003','Marketing','hash3','manage_promotions, manage_notifications',1,'2024-01-20 09:00:00'),(4,'Dumitru Elena','e.dumitru@mgmt.ro','0721004004','Contabilitate','hash4','view_orders, manage_fees',1,'2024-02-01 10:45:00'),(5,'Preda Cosmin','c.preda@mgmt.ro','0721005005','IT Suport','hash5','sys_admin',1,'2024-02-10 12:00:00'),(6,'Stancu Dana','d.stancu@mgmt.ro','0721006006','HR','hash6','manage_staff',1,'2024-02-15 13:30:00'),(7,'Vasilescu Mihai','m.vasilescu@mgmt.ro','0721007007','Asistent Manager','hash7','manage_shows',1,'2024-03-01 14:00:00'),(8,'Neagu Simona','s.neagu@mgmt.ro','0721008008','Ghid Locatie','hash8','venue_access',1,'2024-03-10 15:00:00'),(9,'Calin Alexandru','a.calin@mgmt.ro','0721009009','Coordonator Tehnica','hash9','technical_setup',1,'2024-03-15 16:30:00'),(10,'Voicu Raluca','r.voicu@mgmt.ro','0721010010','Social Media','hash10','manage_social',1,'2024-04-01 16:00:00');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff_venues`
--

DROP TABLE IF EXISTS `staff_venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staff_venues` (
  `staff_id` int(11) NOT NULL,
  `venue_id` int(11) NOT NULL,
  `role_at_venue` varchar(50) DEFAULT NULL,
  `assigned_from` timestamp NOT NULL DEFAULT current_timestamp(),
  `assigned_to` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`staff_id`,`venue_id`),
  KEY `venue_id` (`venue_id`),
  CONSTRAINT `staff_venues_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `staff_venues_ibfk_2` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_venues`
--

LOCK TABLES `staff_venues` WRITE;
/*!40000 ALTER TABLE `staff_venues` DISABLE KEYS */;
INSERT INTO `staff_venues` VALUES (1,1,'Manager Locatie','2023-12-31 22:00:00','2025-11-19 23:10:28'),(1,2,'Coordonator Regional','2023-12-31 22:00:00','2025-11-19 23:10:28'),(1,3,'Manager Locatie','2023-12-31 22:00:00','2025-11-19 23:10:28'),(2,1,'Vanzari Bilete','2024-01-14 22:00:00','2025-11-19 23:10:28'),(4,10,'Contabil','2024-01-31 22:00:00','2025-11-19 23:10:28'),(7,3,'Asistent Locatie','2024-02-29 22:00:00','2025-11-19 23:10:28'),(7,5,'Coordonator','2024-02-29 22:00:00','2025-11-19 23:10:28'),(8,7,'Ghid Locatie','2024-03-09 22:00:00','2025-11-19 23:10:28'),(9,3,'Tehnician','2024-03-14 22:00:00','2025-11-19 23:10:28'),(10,1,'Social Media Manager','2024-03-31 21:00:00','2025-11-19 23:10:28');
/*!40000 ALTER TABLE `staff_venues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tickets` (
  `ticket_id` int(11) NOT NULL AUTO_INCREMENT,
  `show_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `ticket_type` varchar(30) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `seat_id` int(11) DEFAULT NULL,
  `seat_label` varchar(20) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `qr_code_url` text DEFAULT NULL,
  `issued_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `checked_in_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ticket_id`),
  KEY `show_id` (`show_id`),
  KEY `order_id` (`order_id`),
  KEY `seat_id` (`seat_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`),
  CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `tickets_ibfk_3` FOREIGN KEY (`seat_id`) REFERENCES `seat_map` (`seat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (1,2,1,'Standard',90,1,'A1-1','Valid','qr1','2025-11-18 08:00:00','2026-01-15 17:00:00'),(2,2,1,'Standard',90,2,'A1-2','Valid','qr2','2025-11-18 08:00:00','2026-01-15 17:00:00'),(3,9,2,'Standard',50,7,'L1-2','Utilizat','qr3','2025-11-17 09:30:00','2026-01-10 18:45:00'),(4,3,3,'Premium',125,4,'V1-1','Valid','qr4','2025-11-16 10:45:00','2025-11-19 23:05:40'),(5,3,3,'Premium',125,5,'V1-2','Valid','qr5','2025-11-16 10:45:00','2025-11-19 23:05:40'),(6,5,4,'Student',80,8,'P10-5','Valid','qr6','2025-11-15 12:00:00','2025-11-19 23:05:40'),(7,1,5,'VIP',1000,6,'L1-1','Valid','qr7','2025-11-14 13:30:00','2025-11-19 23:05:40'),(8,6,6,'Standard',60,10,'F3-3','Valid','qr8','2025-11-13 14:00:00','2025-11-19 23:05:40'),(9,7,9,'Standard',150,9,'B2-8','Valid','qr9','2025-11-10 17:00:00','2025-11-19 23:05:40'),(10,10,10,'Student',40,3,'B5-10','Valid','qr10','2025-11-09 18:15:00','2025-11-19 23:05:40');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('ADMIN','STAFF','CLIENT') NOT NULL DEFAULT 'CLIENT',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_users_customer` (`customer_id`),
  CONSTRAINT `fk_users_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,NULL,'admin@local.com','8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918','ADMIN','2026-01-21 13:48:46'),(4,12,'anaiacob@gmail.com','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','CLIENT','2026-01-21 13:52:31'),(5,NULL,'staff@local.com','d58bd8fe4c21c63f9b4c0d34d5c8f74c9b6f0e5e1d3e4f4d5c0f7b1f6e8e7f9d','STAFF','2026-01-21 13:54:03');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venues`
--

DROP TABLE IF EXISTS `venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `venues` (
  `venue_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  PRIMARY KEY (`venue_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venues`
--

LOCK TABLES `venues` WRITE;
/*!40000 ALTER TABLE `venues` DISABLE KEYS */;
INSERT INTO `venues` VALUES (1,'Clubul Comedian','Strada Vasile Parvan 10, Bucuresti',150),(2,'Sala Teatrului Nou','Bulevardul Dacia 5, Cluj-Napoca',500),(3,'Arena Stand-Up','Calea Victoriei 100, Bucuresti',800),(4,'The Basement','Strada Universului 1, Timisoara',100),(5,'Casa de Cultura','Piata Unirii 20, Iasi',600),(6,'Atelierul de Glume','Strada Mihai Viteazu 3, Constanta',200),(7,'Cabaret V','Strada Smardan 5, Bucuresti',300),(8,'Cinema Pro','Bulevardul Carol I 12, Ploiesti',700),(9,'Cafeneaua Artistilor','Strada Primaverii 8, Brasov',90),(10,'Centrul de Evenimente','Bulevardul 1 Decembrie 1918, Sibiu',1200);
/*!40000 ALTER TABLE `venues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'tema_bd'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22  3:48:24
