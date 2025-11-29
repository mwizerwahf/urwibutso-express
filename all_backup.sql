-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: 
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Current Database: `community_hub_groups`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `community_hub_groups` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `community_hub_groups`;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `action` varchar(100) NOT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_action` (`action`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=101641 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (100001,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:09:03'),(100002,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:10:15'),(100003,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:10:26'),(100004,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:13:46'),(100005,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:14:04'),(100006,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:14:35'),(100007,1007,'group_created','Created group: Stand and shine','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:15:36'),(100008,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:16:37'),(100009,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:17:40'),(100010,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:18:07'),(100011,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:24:24'),(100012,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:24:57'),(100013,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:25:46'),(100014,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:26:29'),(100015,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:47:49'),(100016,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:48:24'),(100017,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:57:19'),(100018,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 11:59:07'),(100019,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:00:45'),(100020,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:02:12'),(100021,1004,'join_request','Requested to join group: Stand and shine','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:04:21'),(100022,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:04:28'),(100023,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:04:44'),(100024,1007,'process_join_request','Processed join request: approve for user Umuhire Halila','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:05:41'),(100025,1007,'contribution_recorded','Recorded contribution: 26,000 RWF for member #1004','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:08:14'),(100026,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:09:27'),(100027,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:09:52'),(100028,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:16:06'),(100029,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:27:22'),(100030,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:28:07'),(100031,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:28:24'),(100032,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 12:29:11'),(100033,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:37:50'),(100034,1004,'loan_applied','Applied for loan: 6,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:40:17'),(100035,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:40:36'),(100036,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:41:02'),(100037,1007,'loan_approved','Approved loan for Umuhire Halila: 6,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:41:50'),(100038,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:42:27'),(100039,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:42:48'),(100040,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:43:23'),(100041,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:43:35'),(100042,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 16:57:09'),(100043,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:07:39'),(100044,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:11:37'),(100045,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:11:52'),(100046,1001,'meeting_scheduled','Scheduled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:14:07'),(100047,1001,'meeting_scheduled','Scheduled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:16:48'),(100048,1001,'meeting_cancelled','Cancelled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:17:23'),(100049,1001,'meeting_scheduled','Scheduled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:19:31'),(100050,1001,'meeting_cancelled','Cancelled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:19:51'),(100051,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:20:27'),(100052,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:20:44'),(100053,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:23:20'),(100054,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:23:33'),(100055,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-11 17:23:43'),(100056,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:36:38'),(100057,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:37:05'),(100058,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:37:18'),(100059,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:38:43'),(100060,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:38:54'),(100061,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:39:28'),(100062,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:39:46'),(100063,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:41:09'),(100064,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:41:29'),(100065,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 09:41:39'),(100066,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:12:13'),(100067,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:12:50'),(100068,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:13:12'),(100069,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:13:27'),(100070,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:13:53'),(100071,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:14:03'),(100072,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:14:23'),(100073,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:16:05'),(100074,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:16:45'),(100075,1004,'loan_accepted','Accepted loan: 6,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:18:00'),(100076,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:18:30'),(100077,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:18:54'),(100078,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:33:26'),(100079,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:33:41'),(100080,1007,'contribution_recorded','Recorded contribution: 26,000 RWF for member #1003','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:35:42'),(100081,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:36:44'),(100082,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:36:57'),(100083,1001,'contribution_recorded','Recorded contribution: 10,000 RWF for member #1000','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:37:26'),(100084,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:42:11'),(100085,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:42:26'),(100086,1003,'loan_payment_submitted','Submitted loan payment of 3,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:44:39'),(100087,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:45:15'),(100088,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:45:27'),(100089,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:46:26'),(100090,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:46:37'),(100091,1003,'loan_accepted','Accepted loan: 60,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 10:48:03'),(100092,1003,'contribution_submitted','Submitted contribution of 10,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:00:33'),(100093,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:00:51'),(100094,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:01:05'),(100095,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:01:56'),(100096,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:02:10'),(100097,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:14:30'),(100098,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:14:43'),(100099,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:15:37'),(100100,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:16:09'),(100101,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:18:00'),(100102,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:18:23'),(100103,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:19:02'),(100104,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:19:16'),(100105,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:20:01'),(100106,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:20:15'),(100107,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:20:29'),(100108,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:20:42'),(100109,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:21:02'),(100110,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:21:15'),(100111,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:22:17'),(100112,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:22:32'),(100113,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:28:54'),(100114,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:29:07'),(100115,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:29:12'),(100116,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:29:24'),(100117,1007,'announcement_created','Created announcement: time for party😘❤️ (Target: group_members)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:33:37'),(100118,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:36:27'),(100119,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:36:42'),(100120,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:37:15'),(100121,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:37:27'),(100122,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:37:32'),(100123,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:37:44'),(100124,1001,'announcement_created','Created announcement: ikibazo (Target: all_users)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:39:24'),(100125,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:39:29'),(100126,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:39:40'),(100127,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:40:28'),(100128,1008,'group_created','Created group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:43:04'),(100129,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:43:24'),(100130,1000,'group_approved','Approved group: better tomorow (ID: 104)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:45:16'),(100132,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:46:29'),(100133,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:46:43'),(100134,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:46:58'),(100138,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:49:06'),(100139,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:49:31'),(100140,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:50:57'),(100141,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:54:44'),(100142,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:54:57'),(100143,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:55:10'),(100145,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:58:20'),(100146,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 11:58:42'),(100149,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:01:52'),(100150,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:02:27'),(100151,1011,'member_registered','Member account created: ikibasumba njyewe','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:04:21'),(100152,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:04:37'),(100153,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:05:42'),(100154,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:05:59'),(100155,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:06:28'),(100156,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:06:38'),(100157,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:41:47'),(100158,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:42:06'),(100159,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:45:48'),(100160,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:46:54'),(100161,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:47:49'),(100162,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:48:04'),(100163,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:51:46'),(100164,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:52:11'),(100165,1003,'join_request','Requested to join group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:07'),(100166,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:15'),(100167,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:25'),(100168,1008,'process_join_request','Processed join request: reject for user kazungu kaboss','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:34'),(100169,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:40'),(100170,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:55:51'),(100171,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:56:10'),(100172,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:57:33'),(100173,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 12:58:31'),(100174,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:17:34'),(100175,1003,'registration_fee_paid','Paid registration fee: 1,000 RWF for group: Truth','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:18:36'),(100176,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:18:51'),(100177,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:19:02'),(100178,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:23:18'),(100179,1012,'member_registered','Member account created: byiri samuel','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:45:48'),(100180,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:46:36'),(100181,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:47:24'),(100182,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:49:30'),(100183,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:56:43'),(100184,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:57:24'),(100185,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:57:39'),(100186,1013,'member_registered','Member account created: Murekatete Fatuma','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:58:57'),(100187,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:59:22'),(100188,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:59:27'),(100189,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 13:59:38'),(100190,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:00:41'),(100191,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:01:44'),(100192,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:01:59'),(100193,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:02:10'),(100194,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:12:29'),(100195,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:18:12'),(100196,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:19:28'),(100197,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:28:35'),(100198,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:28:39'),(100199,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:31:04'),(100200,1013,'join_request','Requested to join group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:32:04'),(100201,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:32:27'),(100202,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:32:39'),(100203,1008,'process_join_request','Processed join request: approve for user Murekatete Fatuma','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:33:41'),(100204,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:34:02'),(100205,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:34:19'),(100206,1013,'registration_fee_paid','Paid registration fee: 10,000 RWF for group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:34:57'),(100207,1013,'contribution_submitted','Submitted contribution of 15,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:35:55'),(100208,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:36:33'),(100209,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:37:42'),(100210,1012,'join_request','Requested to join group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:38:06'),(100211,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:38:36'),(100212,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:39:54'),(100213,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 14:40:09'),(100214,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:31:48'),(100215,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:36:00'),(100216,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:36:30'),(100217,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:36:47'),(100218,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:36:58'),(100219,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:37:04'),(100220,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:38:07'),(100221,1008,'process_join_request','Processed join request: approve for user byiri samuel','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:43:35'),(100222,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:46:22'),(100223,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:46:58'),(100224,1012,'registration_fee_paid','Paid registration fee: 10,000 RWF for group: better tomorow','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:49:58'),(100225,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:54:44'),(100226,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:55:24'),(100227,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 16:56:41'),(100228,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:33:19'),(100229,1013,'contribution_submitted','Submitted contribution of 15,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:34:11'),(100230,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:34:47'),(100231,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:35:00'),(100232,1008,'process_join_request','Processed join request: reject for user kazungu kaboss','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:35:14'),(100233,1008,'process_join_request','Processed join request: reject for user sage BYIRINGIRO','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:35:22'),(100234,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:36:05'),(100235,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:36:17'),(100236,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:37:30'),(100237,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:39:07'),(100238,1001,'registration_fee_paid','Paid registration fee: 1,000 RWF for group: Truth','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:40:52'),(100239,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:41:44'),(100240,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:41:55'),(100241,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:43:35'),(100242,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:43:56'),(100243,1007,'process_join_request','Processed join request: reject for user Murekatete Fatuma','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:44:08'),(100244,1007,'registration_fee_paid','Paid registration fee: 15,000 RWF for group: Stand and shine','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-12 21:44:31'),(100245,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 08:03:10'),(100246,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 08:24:49'),(100247,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 08:25:02'),(100248,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 08:40:40'),(100249,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:01:42'),(100250,1012,'contribution_submitted','Submitted contribution of 15,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:02:24'),(100251,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:02:41'),(100252,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:02:57'),(100253,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:04:23'),(100254,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:07:02'),(100255,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 09:13:20'),(100256,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 10:06:47'),(100257,1001,'process_join_request','Processed join request: reject for user byiri samuel','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 10:40:36'),(100258,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 10:40:50'),(100259,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 10:42:51'),(100260,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 11:19:47'),(100261,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 11:55:58'),(100262,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:02:00'),(100263,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:03:21'),(100264,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:03:30'),(100265,1021,'member_registered','Member account created: juju juju','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:12:56'),(100266,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:13:58'),(100267,1007,'process_join_request','Processed join request: reject for user Visitor Test User','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:14:10'),(100268,1007,'process_join_request','Processed join request: approve for user juju juju','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:15:29'),(100269,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:15:39'),(100270,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:31:51'),(100271,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:31:59'),(100272,1022,'member_registered','Member account created: kazenga alice','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:32:44'),(100273,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:33:22'),(100274,1008,'process_join_request','Processed join request: reject for user ikibasumba njyewe','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:33:42'),(100275,1008,'process_join_request','Processed join request: approve for user kazenga alice','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:34:52'),(100276,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:35:00'),(100277,1022,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:35:43'),(100278,1022,'contribution_submitted','Submitted contribution of 15,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:36:20'),(100279,1022,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:36:32'),(100280,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 12:36:45'),(100281,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:06:19'),(100282,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:06:35'),(100284,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:09:59'),(100285,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:10:13'),(100286,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:14:54'),(100287,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:15:11'),(100288,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 13:56:19'),(100289,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:21:18'),(100290,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:23:01'),(100291,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:24:04'),(100292,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:26:29'),(100293,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:26:50'),(100294,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:37:14'),(100295,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:39:00'),(100296,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-13 14:41:30'),(100297,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 07:45:39'),(100298,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 07:49:05'),(100299,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 07:49:21'),(100300,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 07:50:24'),(100301,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 07:53:08'),(100302,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 08:02:07'),(100303,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:17:51'),(100304,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:18:50'),(100305,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:38:30'),(100306,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:44:35'),(100307,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:51:13'),(100308,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:52:35'),(100309,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:52:46'),(100310,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:53:35'),(100311,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 09:53:45'),(100312,1000,'settings_updated','General settings updated by admin: System Administrator','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:00:11'),(100313,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:03:38'),(100314,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:04:05'),(100315,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:05:15'),(100316,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:05:25'),(100317,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:08:19'),(100318,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:10:04'),(100319,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:14:31'),(100320,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:14:52'),(100321,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:16:23'),(100322,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:16:45'),(100323,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:17:12'),(100324,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:17:30'),(100329,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:34:53'),(100330,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:35:18'),(100335,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:52:23'),(100336,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 10:52:32'),(100337,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:02:16'),(100338,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:02:26'),(100339,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:30:36'),(100340,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:30:51'),(100341,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:30:58'),(100342,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:31:09'),(100343,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:31:11'),(100344,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:31:29'),(100345,1012,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:31:53'),(100346,1012,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:38:01'),(100347,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:38:04'),(100348,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:38:21'),(100349,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:40:25'),(100350,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:48:49'),(100351,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 11:51:44'),(100352,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:07:41'),(100353,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:07:52'),(100354,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:10:08'),(100355,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:11:16'),(100356,1001,'feedback_submitted','Feedback submitted: gushima','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:12:19'),(100357,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:12:30'),(100358,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:12:40'),(100359,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:26:01'),(100360,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:26:20'),(100361,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:39:16'),(100362,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:39:31'),(100363,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:41:32'),(100364,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:41:56'),(100365,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:42:04'),(100366,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:42:16'),(100367,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:43:29'),(100368,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:44:11'),(100369,1000,'financial_settings_updated','Financial settings updated by admin: System Administrator','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:59:42'),(100370,1000,'settings_updated','General settings updated by admin: System Administrator','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 12:59:50'),(100371,1000,'feedback_responded','Responded to feedback ID: 5','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:16:09'),(100372,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:24:56'),(100373,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:25:54'),(100374,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:26:17'),(100375,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:26:35'),(100376,1001,'member_feedback_responded','Responded to member feedback ID: 3','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:33:14'),(100377,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:33:19'),(100378,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:33:39'),(100379,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:35:09'),(100380,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:35:34'),(100381,1001,'member_feedback_responded','Responded to member feedback ID: 2','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:38:28'),(100382,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:42:45'),(100383,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:43:22'),(100384,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:48:00'),(100385,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:48:19'),(100386,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:48:38'),(100387,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:48:49'),(100388,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:49:32'),(100389,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:49:53'),(100390,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:54:12'),(100391,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:54:22'),(100392,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:56:20'),(100393,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 13:56:35'),(100394,1001,'announcement_created','Created announcement: about fines (Target: group_members)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:01:31'),(100395,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:01:56'),(100396,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:02:06'),(100397,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:24:20'),(100398,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:24:33'),(100399,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:25:52'),(100400,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 14:57:16'),(100401,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:19:21'),(100402,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:33:37'),(100403,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:34:31'),(100404,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:34:49'),(100405,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:35:09'),(100406,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:35:55'),(100407,1012,'feedback_submitted','Feedback submitted: Ndarega','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:37:06'),(100408,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:37:25'),(100409,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:37:48'),(100410,1008,'member_feedback_responded','Responded to member feedback ID: 16','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:38:19'),(100411,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:38:23'),(100412,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:38:41'),(100413,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:39:39'),(100414,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:40:02'),(100415,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:54:03'),(100416,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:54:19'),(100417,1000,'feedback_responded','Responded to feedback ID: 1','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:54:39'),(100418,1000,'feedback_responded','Responded to feedback ID: 6','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:54:49'),(100419,1000,'feedback_responded','Responded to feedback ID: 7','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 15:54:56'),(100420,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:01:16'),(100421,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:01:30'),(100422,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:03:46'),(100423,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:04:33'),(100424,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:05:16'),(100425,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:05:27'),(100426,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:32:11'),(100427,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:32:27'),(100428,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:38:37'),(100429,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:38:49'),(100430,1000,'feedback_responded','Responded to feedback ID: 4','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:39:13'),(100431,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:39:56'),(100432,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:44:10'),(100433,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:50:08'),(100434,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:50:24'),(100435,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:51:35'),(100436,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:58:11'),(100437,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 16:59:47'),(100438,1023,'member_registered','Member account created: Mamadou Diala','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:01:16'),(100439,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:03:16'),(100440,1007,'process_join_request','Processed join request: approve for user Mamadou Diala','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:04:00'),(100441,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:04:12'),(100442,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:04:24'),(100443,1023,'feedback_submitted','Feedback submitted: deal','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:05:36'),(100444,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:05:47'),(100445,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:06:07'),(100446,1007,'member_feedback_responded','Responded to member feedback ID: 17','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:06:41'),(100447,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:06:47'),(100448,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:07:03'),(100449,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:07:33'),(100450,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:15:16'),(100451,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:15:33'),(100452,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:25:34'),(100453,1023,'registration_fee_paid','Paid registration fee: 15,000 RWF for group: Stand and shine via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:36:24'),(100454,1023,'contribution_submitted','Submitted contribution of 26,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:37:12'),(100455,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:37:19'),(100456,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:37:38'),(100457,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 17:38:07'),(100458,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 18:56:49'),(100459,1023,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 18:59:04'),(100460,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 18:59:10'),(100461,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 18:59:23'),(100462,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:35:46'),(100463,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:36:05'),(100464,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:37:37'),(100465,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:37:52'),(100466,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:38:33'),(100467,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:38:45'),(100468,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:50:07'),(100469,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:50:25'),(100470,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:50:35'),(100471,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:50:47'),(100472,1001,'meeting_updated','Updated meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:54:18'),(100473,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:54:37'),(100474,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:54:54'),(100475,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:55:31'),(100476,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:55:45'),(100477,1001,'meeting_cancelled','Cancelled meeting for 2025-06-19','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 19:56:41'),(100478,1001,'meeting_scheduled','Scheduled meeting for 2025-06-20','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:01:23'),(100479,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:01:27'),(100480,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:01:41'),(100481,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:02:21'),(100482,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:02:33'),(100483,1001,'meeting_cancelled','Cancelled meeting for 2025-06-20','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:04:30'),(100484,1001,'meeting_scheduled','Scheduled meeting for 2025-06-21','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:05:28'),(100485,1001,'meeting_completed','Marked meeting as completed for 2025-06-21','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:07:25'),(100486,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:07:33'),(100487,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:07:50'),(100488,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:08:01'),(100489,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:08:12'),(100490,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:20:36'),(100491,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:20:48'),(100492,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:29:14'),(100493,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:29:28'),(100494,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:30:27'),(100495,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:30:43'),(100496,1004,'registration_fee_paid','Paid registration fee: 15,000 RWF for group: Stand and shine via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:31:52'),(100497,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:32:19'),(100498,1012,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:32:32'),(100499,1012,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:32:41'),(100500,1022,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:34:32'),(100501,1022,'registration_fee_paid','Paid registration fee: 10,000 RWF for group: better tomorow via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:34:53'),(100502,1022,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:35:33'),(100503,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:35:48'),(100504,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:35:53'),(100505,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:36:05'),(100506,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:36:47'),(100507,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:58:01'),(100508,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-17 20:58:21'),(100509,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:09:09'),(100510,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:10:15'),(100511,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:10:28'),(100512,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:12:20'),(100513,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:12:49'),(100514,1007,'meeting_scheduled','Scheduled meeting for 2025-06-30','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:14:13'),(100515,1007,'meeting_updated','Updated meeting for 2025-06-30','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:14:35'),(100516,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:14:51'),(100517,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:15:02'),(100518,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:16:42'),(100519,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:16:57'),(100520,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:19:00'),(100521,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:19:16'),(100522,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:19:56'),(100523,1021,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:20:12'),(100524,1021,'registration_fee_paid','Paid registration fee: 15,000 RWF for group: Stand and shine via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:20:59'),(100525,1021,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:21:54'),(100526,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 08:22:10'),(100527,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 10:32:46'),(100528,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 10:33:17'),(100529,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 13:57:03'),(100530,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 13:57:47'),(100531,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 13:58:01'),(100532,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:09:37'),(100533,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:10:06'),(100534,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Trae/1.98.2 Chrome/132.0.6834.196 Electron/34.2.0 Safari/537.36','2025-06-18 14:15:44'),(100535,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:34:53'),(100536,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:35:11'),(100537,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:48:17'),(100538,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 14:55:04'),(100539,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-18 15:06:29'),(100540,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-19 14:14:29'),(100541,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-19 14:17:14'),(100542,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 11:48:37'),(100543,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:03:50'),(100544,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:04:13'),(100545,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:12:25'),(100546,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:12:44'),(100547,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:17:18'),(100548,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:17:32'),(100549,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:28:06'),(100550,1021,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','2025-06-22 12:28:35'),(100551,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:12:11'),(100552,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:13:25'),(100553,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:16:08'),(100554,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:16:33'),(100555,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:16:43'),(100556,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:23:02'),(100557,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:25:24'),(100558,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:56:59'),(100559,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:57:09'),(100560,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 11:57:54'),(100561,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:00:11'),(100562,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:12:21'),(100563,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:12:31'),(100564,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:14:31'),(100565,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:19:52'),(100566,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:20:25'),(100567,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:20:43'),(100568,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:21:25'),(100569,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:55:27'),(100570,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:56:47'),(100571,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 12:56:58'),(100572,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:19:14'),(100573,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:19:26'),(100574,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:20:35'),(100575,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:20:45'),(100576,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:21:25'),(100577,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:22:15'),(100578,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:22:52'),(100579,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:34:10'),(100580,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:34:53'),(100581,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:35:25'),(100582,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:40:27'),(100583,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:40:38'),(100584,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:41:18'),(100585,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:41:36'),(100586,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:43:25'),(100587,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:43:54'),(100588,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:43:58'),(100589,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:44:08'),(100590,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:54:16'),(100591,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:55:56'),(100592,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:56:06'),(100593,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:56:26'),(100594,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:58:59'),(100595,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 13:59:09'),(100596,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:06:47'),(100597,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:06:58'),(100598,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:08:49'),(100599,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:08:59'),(100600,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:09:43'),(100601,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:09:53'),(100602,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 14:10:12'),(100603,1001,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 15:36:39'),(100604,1001,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 15:37:32'),(100605,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 15:37:47'),(100606,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 15:38:02'),(100607,1021,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:19:41'),(100608,1021,'contribution_submitted','Submitted contribution of 26,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:21:14'),(100609,1021,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:28:02'),(100610,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:28:15'),(100611,1007,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:30:59'),(100612,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:36:59'),(100613,1021,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:37:16'),(100614,1021,'loan_applied','Applied for loan: 10,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:38:58'),(100615,1021,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:40:15'),(100616,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:40:27'),(100617,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:40:52'),(100618,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:41:12'),(100619,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:41:46'),(100620,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 16:41:57'),(100621,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:16:11'),(100622,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:16:23'),(100623,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:18:04'),(100624,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:18:15'),(100625,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:19:46'),(100626,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:19:59'),(100627,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:26:56'),(100628,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:27:44'),(100629,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:28:27'),(100630,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:28:43'),(100631,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:30:01'),(100632,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:35:53'),(100633,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:36:08'),(100634,1004,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:36:21'),(100635,1004,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:46:18'),(100636,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:46:33'),(100637,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 17:47:52'),(100638,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:20:59'),(100639,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:21:07'),(100640,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:21:36'),(100641,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:23:00'),(100642,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:23:21'),(100643,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:25:04'),(100644,1001,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:25:41'),(100645,1001,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:26:49'),(100646,1001,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:27:43'),(100647,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:28:52'),(100648,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:33:48'),(100649,1001,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:34:26'),(100650,1001,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:34:57'),(100651,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:35:08'),(100652,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:35:26'),(100653,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:42:58'),(100654,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:43:14'),(100655,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:43:52'),(100656,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:44:19'),(100657,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:46:33'),(100658,1021,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:46:46'),(100659,1021,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:47:42'),(100660,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 19:47:54'),(100661,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:49:47'),(100662,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 19:49:58'),(100663,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-03 20:00:38'),(100664,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:02:05'),(100665,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:02:16'),(100666,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:10:32'),(100667,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:12:37'),(100668,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:13:52'),(100669,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-03 20:14:03'),(100670,1024,'member_registered','Member account created: solo love','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 11:51:55'),(100671,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 11:54:01'),(100672,1007,'process_join_request','Processed join request: approve for user solo love','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 11:54:14'),(100673,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 11:54:22'),(100674,1025,'group_created','Created group: let&#039;s love each other','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:03:29'),(100675,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:03:47'),(100676,1000,'group_approved','Approved group: let&#039;s love each other (ID: 105)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:09:04'),(100678,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:10:34'),(100679,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:10:52'),(100680,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:11:01'),(100681,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:11:28'),(100682,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:11:48'),(100683,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:12:01'),(100684,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:13:26'),(100685,1023,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:13:45'),(100686,1023,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:18:45'),(100687,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:19:32'),(100688,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:38:55'),(100689,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:39:21'),(100690,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:39:42'),(100691,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:39:54'),(100692,1003,'contribution_submitted','Submitted contribution of 10,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:40:43'),(100693,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:40:56'),(100694,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 12:41:18'),(100695,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:15:18'),(100696,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:22:22'),(100697,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:23:45'),(100698,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:24:04'),(100699,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:49:53'),(100700,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 13:50:22'),(100701,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:05:56'),(100702,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:06:11'),(100703,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:06:30'),(100704,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:06:50'),(100705,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:07:30'),(100706,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:33:35'),(100707,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:33:45'),(100708,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:34:05'),(100709,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:34:36'),(100710,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:34:52'),(100711,1008,'meeting_scheduled','Scheduled meeting for 2025-07-10','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:37:49'),(100712,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:54:57'),(100713,1002,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:57:08'),(100714,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:58:58'),(100715,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:59:33'),(100716,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 15:59:47'),(100717,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:00:26'),(100718,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:00:45'),(100719,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:15:58'),(100720,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:16:12'),(100721,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:18:14'),(100722,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:19:16'),(100723,1008,'contribution_recorded','Recorded own contribution: 15,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:23:51'),(100724,1008,'contribution_recorded','Recorded own contribution: 15,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 16:24:41'),(100725,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 18:17:23'),(100726,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 18:44:03'),(100727,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 20:41:08'),(100728,1013,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-09 20:43:07'),(100729,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 09:34:19'),(100730,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 09:38:45'),(100731,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:29:48'),(100732,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:31:12'),(100733,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:32:17'),(100734,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:34:01'),(100735,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:34:22'),(100736,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:34:27'),(100737,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:34:41'),(100738,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:36:59'),(100739,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:37:14'),(100740,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:38:15'),(100741,1026,'member_registered','Member account created: Japhet','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:41:28'),(100742,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:41:42'),(100743,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:42:16'),(100744,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:46:16'),(100745,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:46:51'),(100746,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:46:53'),(100747,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:46:55'),(100748,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:46:58'),(100749,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:00'),(100750,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:02'),(100751,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:05'),(100752,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:07'),(100753,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:09'),(100754,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:11'),(100755,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:14'),(100756,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:16'),(100757,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:18'),(100758,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:21'),(100759,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:23'),(100760,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:25'),(100761,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:27'),(100762,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:30'),(100763,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:32'),(100764,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:34'),(100765,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:37'),(100766,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:39'),(100767,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:41'),(100768,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:47:58'),(100769,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:01'),(100770,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:03'),(100771,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:05'),(100772,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:08'),(100773,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:10'),(100774,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:12'),(100775,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:14'),(100776,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:17'),(100777,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:19'),(100778,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:21'),(100779,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:24'),(100780,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:26'),(100781,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:28'),(100782,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:31'),(100783,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:33'),(100784,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:35'),(100785,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:37'),(100786,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:40'),(100787,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:42'),(100788,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:45'),(100789,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:49'),(100790,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:53'),(100791,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:48:57'),(100792,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:01'),(100793,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:05'),(100794,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:09'),(100795,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:13'),(100796,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:17'),(100797,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:21'),(100798,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:25'),(100799,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:29'),(100800,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:32'),(100801,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:35'),(100802,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:37'),(100803,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:39'),(100804,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:42'),(100805,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:46'),(100806,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:50'),(100807,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:54'),(100808,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:49:58'),(100809,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:02'),(100810,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:06'),(100811,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:10'),(100812,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:14'),(100813,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:18'),(100814,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:22'),(100815,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:26'),(100816,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:30'),(100817,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:34'),(100818,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:38'),(100819,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:42'),(100820,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:46'),(100821,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:50'),(100822,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:54'),(100823,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:50:58'),(100824,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:02'),(100825,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:06'),(100826,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:10'),(100827,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:14'),(100828,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:18'),(100829,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:22'),(100830,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:26'),(100831,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:30'),(100832,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:34'),(100833,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:38'),(100834,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:42'),(100835,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:46'),(100836,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:50'),(100837,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:54'),(100838,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:51:58'),(100839,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:02'),(100840,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:06'),(100841,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:10'),(100842,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:14'),(100843,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:18'),(100844,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:22'),(100845,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:26'),(100846,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:30'),(100847,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:34'),(100848,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:38'),(100849,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:42'),(100850,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:46'),(100851,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:50'),(100852,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:54'),(100853,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:52:58'),(100854,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:02'),(100855,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:09'),(100856,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:19'),(100857,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:25'),(100858,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:29'),(100859,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:33'),(100860,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:39'),(100861,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:43'),(100862,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:47'),(100863,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:51'),(100864,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:53:56'),(100865,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:01'),(100866,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:05'),(100867,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:09'),(100868,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:13'),(100869,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:15'),(100870,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:18'),(100871,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:21'),(100872,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:25'),(100873,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:29'),(100874,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:33'),(100875,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:37'),(100876,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:41'),(100877,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:45'),(100878,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:49'),(100879,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:53'),(100880,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:54:57'),(100881,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:01'),(100882,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:05'),(100883,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:09'),(100884,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:13'),(100885,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:17'),(100886,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:21'),(100887,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:25'),(100888,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:29'),(100889,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:33'),(100890,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:37'),(100891,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:41'),(100892,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:47'),(100893,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:50'),(100894,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:54'),(100895,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:55:58'),(100896,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:02'),(100897,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:06'),(100898,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:10'),(100899,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:14'),(100900,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:18'),(100901,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:22'),(100902,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:26'),(100903,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:30'),(100904,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:34'),(100905,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:38'),(100906,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:42'),(100907,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:46'),(100908,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:50'),(100909,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:54'),(100910,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:56:58'),(100911,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:02'),(100912,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:06'),(100913,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:10'),(100914,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:14'),(100915,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:18'),(100916,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:22'),(100917,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:26'),(100918,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:30'),(100919,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:34'),(100920,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:38'),(100921,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:42'),(100922,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:46'),(100923,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:50'),(100924,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:57:54'),(100925,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:10'),(100926,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:14'),(100927,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:18'),(100928,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:22'),(100929,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:26'),(100930,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:30'),(100931,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:34'),(100932,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:38'),(100933,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:42'),(100934,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:46'),(100935,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:50'),(100936,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:54'),(100937,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:58:58'),(100938,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:02'),(100939,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:06'),(100940,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:10'),(100941,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:14'),(100942,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:18'),(100943,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:22'),(100944,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:26'),(100945,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:30'),(100946,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:34'),(100947,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:38'),(100948,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:42'),(100949,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:46'),(100950,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:50'),(100951,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:54'),(100952,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 13:59:58'),(100953,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:02'),(100954,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:06'),(100955,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:10'),(100956,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:14'),(100957,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:18'),(100958,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:22'),(100959,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:26'),(100960,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:30'),(100961,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:34'),(100962,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:38'),(100963,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:42'),(100964,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:46'),(100965,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:50'),(100966,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:54'),(100967,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:00:58'),(100968,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:02'),(100969,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:06'),(100970,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:10'),(100971,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:14'),(100972,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:18'),(100973,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:22'),(100974,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:26'),(100975,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:30'),(100976,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:34'),(100977,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:38'),(100978,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:42'),(100979,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:46'),(100980,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:50'),(100981,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:54'),(100982,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:01:58'),(100983,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:02'),(100984,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:06'),(100985,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:10'),(100986,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:14'),(100987,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:18'),(100988,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:22'),(100989,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:26'),(100990,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:30'),(100991,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:34'),(100992,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:38'),(100993,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:42'),(100994,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:46'),(100995,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:50'),(100996,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:54'),(100997,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:02:58'),(100998,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:02'),(100999,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:06'),(101000,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:10'),(101001,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:14'),(101002,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:18'),(101003,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:22'),(101004,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:26'),(101005,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:30'),(101006,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:34'),(101007,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:38'),(101008,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:42'),(101009,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:46'),(101010,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:50'),(101011,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:54'),(101012,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:03:58'),(101013,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:02'),(101014,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:06'),(101015,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:10'),(101016,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:14'),(101017,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:18'),(101018,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:22'),(101019,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:26'),(101020,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:30'),(101021,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:34'),(101022,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:38'),(101023,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:42'),(101024,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:46'),(101025,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:50'),(101026,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:54'),(101027,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:04:58'),(101028,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:02'),(101029,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:06'),(101030,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:10'),(101031,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:14'),(101032,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:18'),(101033,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:22'),(101034,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:26'),(101035,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:30'),(101036,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:34'),(101037,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:38'),(101038,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:42'),(101039,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:46'),(101040,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:50'),(101041,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:54'),(101042,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:05:58'),(101043,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:02'),(101044,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:06'),(101045,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:10'),(101046,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:14'),(101047,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:18'),(101048,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:22'),(101049,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:26'),(101050,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:30'),(101051,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:34'),(101052,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:38'),(101053,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:42'),(101054,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:46'),(101055,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:50'),(101056,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:54'),(101057,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:06:58'),(101058,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:02'),(101059,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:06'),(101060,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:10'),(101061,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:14'),(101062,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:18'),(101063,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:22'),(101064,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:26'),(101065,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:30'),(101066,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:34'),(101067,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:38'),(101068,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:42'),(101069,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:46'),(101070,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:50'),(101071,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:54'),(101072,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:07:58'),(101073,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:02'),(101074,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:06'),(101075,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:10'),(101076,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:14'),(101077,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:18'),(101078,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:22'),(101079,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:26'),(101080,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:30'),(101081,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:34'),(101082,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:38'),(101083,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:42'),(101084,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:46'),(101085,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:50'),(101086,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:54'),(101087,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:08:58'),(101088,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:02'),(101089,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:06'),(101090,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:10'),(101091,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:14'),(101092,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:18'),(101093,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:22'),(101094,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:26'),(101095,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:30'),(101096,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:34'),(101097,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:38'),(101098,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:42'),(101099,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:48'),(101100,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:53'),(101101,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:09:57'),(101102,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:01'),(101103,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:05'),(101104,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:09'),(101105,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:13'),(101106,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:17'),(101107,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:21'),(101108,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:25'),(101109,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:30'),(101110,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:34'),(101111,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:38'),(101112,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:42'),(101113,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:46'),(101114,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:50'),(101115,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:54'),(101116,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:10:58'),(101117,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:02'),(101118,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:06'),(101119,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:10'),(101120,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:14'),(101121,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:18'),(101122,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:22'),(101123,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:26'),(101124,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:30'),(101125,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:35'),(101126,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:39'),(101127,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:43'),(101128,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:47'),(101129,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:51'),(101130,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:55'),(101131,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:11:59'),(101132,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:03'),(101133,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:07'),(101134,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:11'),(101135,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:15'),(101136,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:19'),(101137,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:23'),(101138,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:27'),(101139,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:31'),(101140,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:35'),(101141,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:39'),(101142,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:43'),(101143,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:47'),(101144,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:12:51'),(101145,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:13:09'),(101146,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:15'),(101147,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:19'),(101148,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:23'),(101149,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:27'),(101150,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:31'),(101151,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:35'),(101152,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:39'),(101153,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:43'),(101154,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:16:47'),(101155,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:15'),(101156,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:19'),(101157,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:22'),(101158,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:26'),(101159,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:30'),(101160,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:32'),(101161,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:34'),(101162,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:38'),(101163,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:38'),(101164,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:43'),(101165,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:43'),(101166,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:48'),(101167,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:48'),(101168,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:53'),(101169,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:54'),(101170,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:58'),(101171,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:24:59'),(101172,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:03'),(101173,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:04'),(101174,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:08'),(101175,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:09'),(101176,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:13'),(101177,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:14'),(101178,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:18'),(101179,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:19'),(101180,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:23'),(101181,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:24'),(101182,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:28'),(101183,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:29'),(101184,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:33'),(101185,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:34'),(101186,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:38'),(101187,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:39'),(101188,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:43'),(101189,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:44'),(101190,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:48'),(101191,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:49'),(101192,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:53'),(101193,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:54'),(101194,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:58'),(101195,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:25:59'),(101196,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:03'),(101197,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:04'),(101198,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:08'),(101199,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:08'),(101200,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:12'),(101201,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:13'),(101202,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:16'),(101203,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:18'),(101204,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:20'),(101205,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:23'),(101206,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:23'),(101207,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:27'),(101208,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:28'),(101209,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:31'),(101210,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:33'),(101211,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:34'),(101212,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:38'),(101213,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:38'),(101214,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:42'),(101215,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:43'),(101216,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:46'),(101217,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:48'),(101218,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:50'),(101219,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:53'),(101220,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:53'),(101221,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:57'),(101222,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:26:58'),(101223,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:01'),(101224,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:03'),(101225,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:04'),(101226,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:08'),(101227,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:08'),(101228,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:12'),(101229,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:13'),(101230,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:16'),(101231,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:18'),(101232,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:19'),(101233,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:23'),(101234,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:23'),(101235,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:27'),(101236,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:28'),(101237,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:30'),(101238,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:33'),(101239,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:34'),(101240,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:38'),(101241,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:38'),(101242,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:41'),(101243,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:43'),(101244,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:45'),(101245,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:48'),(101246,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:49'),(101247,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:52'),(101248,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:53'),(101249,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:27:56'),(101250,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:00'),(101251,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:04'),(101252,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:08'),(101253,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:12'),(101254,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:16'),(101255,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:20'),(101256,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:24'),(101257,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:27'),(101258,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:31'),(101259,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:35'),(101260,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:39'),(101261,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:43'),(101262,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:47'),(101263,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:50'),(101264,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:54'),(101265,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:28:58'),(101266,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:02'),(101267,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:05'),(101268,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:09'),(101269,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:13'),(101270,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:17'),(101271,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:21'),(101272,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:25'),(101273,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:28'),(101274,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:32'),(101275,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:36'),(101276,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:40'),(101277,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:44'),(101278,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:47'),(101279,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:51'),(101280,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:55'),(101281,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:29:59'),(101282,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:03'),(101283,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:06'),(101284,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:10'),(101285,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:14'),(101286,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:18'),(101287,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:22'),(101288,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:25'),(101289,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:29'),(101290,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:33'),(101291,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:37'),(101292,1026,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:40'),(101293,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:47'),(101294,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:30:58'),(101295,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:31:12'),(101296,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:35:15'),(101297,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:35:28'),(101298,1008,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:35:49'),(101299,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:35:54'),(101300,1007,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:36:05'),(101301,1007,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:36:11'),(101302,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:36:26'),(101303,1026,'join_request','Requested to join group: let&#039;s love each other','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:40:46'),(101304,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:40:57'),(101305,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:48:17'),(101306,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:48:25'),(101307,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:48:54'),(101308,1025,'process_join_request','Processed join request: approve for user Japhet','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 14:49:07'),(101309,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:01:46'),(101310,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:02:07'),(101311,1026,'registration_fee_paid','Paid registration fee: 5,000 RWF for group: let&#039;s love each other via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:03:02'),(101312,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:03:34'),(101313,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:03:49'),(101314,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:04:12'),(101315,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:04:28'),(101316,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:06:38'),(101317,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:17:09'),(101318,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:17:32'),(101319,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:19:57'),(101320,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:20:16'),(101321,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:20:28'),(101322,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:21:28'),(101323,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:22:23'),(101324,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:23:02'),(101325,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:26:37'),(101326,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:27:51'),(101327,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:42:53'),(101328,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:43:29'),(101329,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:43:55'),(101330,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:47:09'),(101331,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 15:55:40'),(101332,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:16:48'),(101333,1026,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:18:03'),(101334,1026,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:18:23'),(101335,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:50:01'),(101336,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:50:14'),(101337,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 16:50:31'),(101338,1013,'contribution_submitted','Submitted contribution of 15,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:13:01'),(101339,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:13:58'),(101340,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:14:10'),(101341,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:14:54'),(101342,1001,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:16:20'),(101343,1002,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:21:42'),(101344,1002,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-10 17:22:49'),(101345,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-10 17:23:04'),(101346,1002,'registration_fee_paid','Paid registration fee: 1,000 RWF for group: Truth via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-10 17:24:15'),(101347,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:24:44'),(101348,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:25:35'),(101349,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:27:23'),(101350,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:28:00'),(101351,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:28:30'),(101352,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:29:04'),(101353,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:29:18'),(101354,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:30:01'),(101355,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:30:56'),(101356,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:31:20'),(101357,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:31:35'),(101358,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:31:54'),(101359,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:33:28'),(101360,1002,'contribution_submitted','Submitted contribution of 10,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:34:04'),(101361,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:34:16'),(101362,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:34:33'),(101363,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:35:07'),(101364,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:35:18'),(101365,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:35:30'),(101366,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:35:52'),(101367,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 17:36:44'),(101368,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-10 17:46:47'),(101369,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:15:07'),(101370,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:15:38'),(101371,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:15:54'),(101372,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:16:38'),(101373,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:16:52'),(101374,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:17:42'),(101375,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:17:56'),(101376,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-10 18:35:58'),(101377,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-11 19:19:18'),(101378,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-11 19:20:58'),(101379,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-11 19:33:08'),(101380,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:38:19'),(101381,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:38:54'),(101382,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:39:11'),(101383,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:39:48'),(101384,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:40:05'),(101385,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-13 17:49:27'),(101386,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 11:09:45'),(101387,1000,'avatar_updated','Admin avatar updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 11:10:28'),(101388,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 12:45:39'),(101389,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 12:46:31'),(101390,1001,'attendance_recorded','Recorded attendance for meeting on 2025-06-21','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 12:59:57'),(101391,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 13:01:31'),(101392,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 13:01:47'),(101393,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 13:02:25'),(101394,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 13:03:15'),(101395,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 15:55:19'),(101396,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 15:55:36'),(101397,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 17:11:01'),(101398,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 17:11:23'),(101399,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 17:36:21'),(101400,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 17:37:48'),(101401,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:01:08'),(101402,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:01:28'),(101403,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:05:18'),(101404,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:05:43'),(101405,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:14:19'),(101406,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:14:38'),(101407,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:39:19'),(101408,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 18:39:45'),(101409,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-14 19:01:19'),(101410,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 07:29:24'),(101411,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 07:40:26'),(101412,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 07:47:19'),(101413,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 07:47:27'),(101414,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:09:43'),(101415,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:16:54'),(101416,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:28:14'),(101417,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:33:53'),(101418,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:56:59'),(101419,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 08:57:09'),(101420,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 09:12:45'),(101421,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 09:23:23'),(101422,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 09:23:41'),(101423,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 11:26:53'),(101424,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 11:57:23'),(101425,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 11:57:28'),(101426,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 12:08:32'),(101427,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-20 12:13:53'),(101428,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 07:46:08'),(101429,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 08:27:56'),(101430,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 08:56:24'),(101431,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 09:01:57'),(101432,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 09:02:40'),(101433,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 10:43:38'),(101434,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-22 10:43:52'),(101435,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 08:09:00'),(101436,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 08:18:19'),(101437,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 08:36:49'),(101438,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 10:31:30'),(101439,1001,'reminders_sent','Sent send_loan_reminders to selected members','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 15:40:05'),(101440,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 15:46:47'),(101441,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 15:46:59'),(101442,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 15:50:21'),(101443,1002,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 15:51:04'),(101444,1002,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-23 15:58:40'),(101445,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:04'),(101446,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:40'),(101447,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:42'),(101448,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:44'),(101449,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:47'),(101450,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:49'),(101451,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:51'),(101452,1002,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:00:53'),(101453,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:01:03'),(101454,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:01:29'),(101455,1001,'reminders_sent','Sent send_loan_reminders to selected members','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-23 16:05:57'),(101456,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 06:08:14'),(101457,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 06:13:34'),(101458,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 06:14:03'),(101459,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 06:19:54'),(101460,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 06:20:21'),(101461,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:20:01'),(101462,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:20:14'),(101463,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:22:01'),(101464,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:22:15'),(101465,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:45:49'),(101466,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:45:52'),(101467,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:45:54'),(101468,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:45:56'),(101469,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:45:59'),(101470,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:46:01'),(101471,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:46:21'),(101472,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:46:24'),(101473,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:49:12'),(101474,1001,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:49:14'),(101475,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:52:54'),(101476,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 09:55:25'),(101477,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:35:45'),(101478,1027,'member_registered','Member account created: Uwase allier Carine','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:40:32'),(101479,1027,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:42:03'),(101480,1027,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:42:36'),(101481,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:42:54'),(101482,1025,'process_join_request','Processed join request: approve for user Uwase allier Carine','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:43:07'),(101483,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:43:12'),(101484,1027,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 10:44:45'),(101485,1027,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 11:07:03'),(101486,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 11:07:16'),(101487,1001,'contribution_recorded','Recorded own contribution: 10,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 11:21:27'),(101488,1001,'attendance_recorded','Recorded attendance for meeting on 2025-06-21','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 11:37:37'),(101489,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 12:44:35'),(101490,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 12:44:47'),(101491,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 12:45:59'),(101492,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 12:46:09'),(101493,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:14:08'),(101494,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:14:25'),(101495,1025,'contribution_recorded','Recorded own contribution: 12,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:14:57'),(101496,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:15:18'),(101497,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:15:45'),(101498,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:16:32'),(101499,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:19:04'),(101500,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:30:32'),(101501,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 13:30:45'),(101502,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:23:28'),(101503,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:24:48'),(101504,1013,'loan_applied','Applied for loan: 15,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:27:10'),(101505,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:29:30'),(101506,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:29:40'),(101507,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:32:04'),(101508,1013,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:32:13'),(101509,1013,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:33:09'),(101510,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:33:20'),(101511,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:46:09'),(101512,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-25 18:46:21'),(101513,1028,'group_created','Created group: Igiceri Program','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:05:51'),(101514,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:06:07'),(101515,1000,'group_approved','Approved group: Igiceri Program (ID: 106)','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:06:46'),(101517,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:08:28'),(101518,1028,'password_reset_request','Password reset requested via email','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:10:03'),(101519,1028,'password_reset_complete','Password reset completed successfully','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36','2025-07-26 17:11:38'),(101520,1028,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:11:58'),(101521,1028,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:12:39'),(101522,1028,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:12:41'),(101523,1028,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-26 17:13:25'),(101524,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 06:55:58'),(101525,1001,'meeting_scheduled','Scheduled meeting for 2025-07-28 with immediate notifications sent','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 06:59:49'),(101526,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:00:17'),(101527,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:00:25'),(101528,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:01:13'),(101529,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:01:22'),(101530,1001,'meeting_management','Action: review_excuse for meeting 1007','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:02:32'),(101531,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:02:57'),(101532,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:04:03'),(101533,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:04:24'),(101534,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:04:32'),(101535,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:05:56'),(101536,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:06:07'),(101537,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:07:05'),(101538,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:07:18'),(101539,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:08:26'),(101540,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:08:36'),(101541,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:12:32'),(101542,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:12:49'),(101543,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:13:12'),(101544,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 07:13:30'),(101545,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 08:56:46'),(101546,1027,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 08:58:50'),(101547,1027,'registration_fee_paid','Paid registration fee: 5,000 RWF for group: love each other via mobile_money','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 08:59:39'),(101548,1027,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 09:02:45'),(101549,1028,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:02:13'),(101550,1028,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:02:32'),(101551,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:02:40'),(101552,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:05:47'),(101553,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:07:30'),(101554,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:07:50'),(101555,1008,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:08:01'),(101556,1008,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:08:10'),(101557,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:08:34'),(101558,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:08:54'),(101559,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:09:04'),(101560,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:09:58'),(101561,1025,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:10:17'),(101562,1025,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:10:30'),(101563,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:10:43'),(101564,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:13:54'),(101565,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 11:14:07'),(101566,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 12:31:43'),(101567,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 12:31:53'),(101568,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 12:53:44'),(101569,1028,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 12:55:07'),(101570,1028,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 13:05:01'),(101571,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 13:05:09'),(101572,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 13:58:52'),(101573,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 13:59:01'),(101574,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:01:38'),(101575,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:01:55'),(101576,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:02:17'),(101577,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:02:26'),(101578,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:03:02'),(101579,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:03:19'),(101580,1001,'meeting_management','Action: send_individual_reminder for meeting 1007','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:30:13'),(101581,1001,'meeting_management','Action: send_individual_reminder for meeting 1007','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 14:30:53'),(101582,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 15:34:00'),(101583,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 15:34:29'),(101584,1002,'loan_applied','Applied for loan: 70,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 15:36:24'),(101585,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 15:36:49'),(101586,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 15:36:59'),(101587,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:02:51'),(101588,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:03:01'),(101589,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:42:30'),(101590,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:45:02'),(101591,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:45:33'),(101592,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:46:04'),(101593,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:46:15'),(101594,1001,'loan_approved','Approved loan for sage BYIRINGIRO: 70,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 16:59:00'),(101595,1001,'loan_approved','Approved loan for sage BYIRINGIRO: 70,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:07:57'),(101596,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:16:06'),(101597,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:16:23'),(101598,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:16:45'),(101599,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:16:55'),(101600,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:46:09'),(101601,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:46:26'),(101602,1002,'loan_payment_submitted','Submitted loan payment of 3,500 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:48:10'),(101603,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:48:17'),(101604,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:48:29'),(101605,1001,'loan_disbursed','Disbursed loan for sage BYIRINGIRO: 70,000 RWF','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 17:57:49'),(101606,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 19:49:08'),(101607,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 21:19:03'),(101608,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 21:20:02'),(101609,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 21:20:17'),(101610,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 21:21:47'),(101611,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-27 21:45:53'),(101612,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:08:55'),(101613,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:10:10'),(101614,1003,'profile_updated','Profile information updated','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:10:37'),(101615,1003,'contribution_submitted','Submitted contribution of 10,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:11:21'),(101616,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:11:26'),(101617,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:11:37'),(101618,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:12:25'),(101619,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-28 23:13:13'),(101620,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:04:56'),(101621,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:05:35'),(101622,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:12:05'),(101623,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:12:56'),(101624,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:13:07'),(101625,1003,'loan_payment_submitted','Submitted loan payment of 3,000 RWF for approval','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:14:30'),(101626,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:14:43'),(101627,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:14:53'),(101628,1001,'meeting_scheduled','Scheduled meeting for 2025-07-30 with immediate notifications sent','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:20:57'),(101629,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:21:05'),(101630,1003,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:21:18'),(101631,1003,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:21:53'),(101632,1002,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:22:14'),(101633,1002,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:22:36'),(101634,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:22:50'),(101635,1001,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','2025-07-29 07:55:01'),(101636,1001,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0','2025-08-14 12:05:57'),(101637,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','2025-08-14 17:29:45'),(101638,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','2025-08-14 17:33:24'),(101639,1000,'login','User logged in','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','2025-08-26 14:02:22'),(101640,1000,'logout','User logged out','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','2025-08-26 14:02:37');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attendance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `meeting_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `status` enum('present','absent','excused') DEFAULT 'absent',
  `notes` text DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_member` (`meeting_id`,`member_id`),
  KEY `member_id` (`member_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10004 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (10001,1004,1002,'present','','2025-07-25 11:37:37'),(10002,1004,1001,'present','','2025-07-25 11:37:37'),(10003,1004,1000,'excused','APPROVED: yes','2025-07-25 11:37:37');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contributions`
--

DROP TABLE IF EXISTS `contributions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contributions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `contribution_date` date NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT 'cash',
  `reference_number` varchar(50) DEFAULT NULL,
  `recorded_by` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('pending','confirmed','disputed') DEFAULT 'confirmed',
  `confirmed_by` int(11) DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `recorded_by` (`recorded_by`),
  KEY `idx_contributions_member_date` (`member_id`,`contribution_date`),
  KEY `idx_status` (`status`),
  KEY `contributions_confirmed_by_fk` (`confirmed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=10021 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contributions`
--

LOCK TABLES `contributions` WRITE;
/*!40000 ALTER TABLE `contributions` DISABLE KEYS */;
INSERT INTO `contributions` VALUES (10000,1004,103,26000.00,'2025-06-11','mobile_money','0787643419',1007,'Paid','confirmed',NULL,NULL,'2025-06-11 12:08:14'),(10003,1003,103,26000.00,'2025-06-12','cash','0781109937',1007,'umuyobozi yishyuye','confirmed',NULL,NULL,'2025-06-12 10:35:42'),(10004,1000,100,10000.00,'2025-06-12','mobile_money','0788556650',1001,'yes','confirmed',NULL,NULL,'2025-06-12 10:37:26'),(10005,1000,100,10000.00,'2025-06-12','mobile_money','MM123456789',1001,'Monthly contribution payment via mobile money','confirmed',NULL,NULL,'2025-06-12 10:38:04'),(10006,1002,100,10000.00,'2025-06-12','mobile_money','0787643419',1001,'contribution','confirmed',NULL,NULL,'2025-06-12 11:01:36'),(10007,1007,104,15000.00,'2025-06-12','mobile_money','0799999999',1008,'nohereje amafranga','confirmed',NULL,NULL,'2025-06-12 21:35:51'),(10008,1011,104,15000.00,'2025-06-13','bank_transfer','078966528',1008,'Thanks','confirmed',NULL,NULL,'2025-06-13 12:41:54'),(10009,1007,104,15000.00,'2025-06-12','mobile_money','0788556650',1008,'ndabikije','confirmed',NULL,NULL,'2025-06-13 12:42:08'),(10010,1009,104,15000.00,'2025-06-13','mobile_money','0733556650',1008,'yes sir','confirmed',NULL,NULL,'2025-06-13 13:52:56'),(10011,1012,103,26000.00,'2025-06-17','mobile_money','0798765432',1007,'','confirmed',NULL,NULL,'2025-06-17 17:37:50'),(10012,1002,100,10000.00,'2025-07-09','mobile_money','0788888888',1001,'yes','confirmed',NULL,NULL,'2025-07-09 15:05:49'),(10013,1010,103,26000.00,'2025-07-03','mobile_money','0788888888',1007,'Murakoze','confirmed',NULL,NULL,'2025-07-09 15:07:21'),(10014,1005,104,15000.00,'2025-07-09','mobile_money','0788888888',1008,'umusanzu','confirmed',NULL,NULL,'2025-07-09 16:23:51'),(10015,1005,104,15000.00,'2025-07-09','mobile_money','0788888888',1008,'yes','confirmed',NULL,NULL,'2025-07-09 16:24:41'),(10016,1007,104,15000.00,'2025-07-10','mobile_money','0788888888',1008,'yes','confirmed',NULL,NULL,'2025-07-10 17:14:36'),(10017,1001,100,10000.00,'2025-07-10','mobile_money','0792002198',1001,'','confirmed',NULL,NULL,'2025-07-10 17:35:02'),(10018,1000,100,10000.00,'2025-07-25','cash','0787643419',1001,'yes','confirmed',NULL,NULL,'2025-07-25 11:21:27'),(10019,1014,105,12000.00,'2025-07-25','mobile_money','0788556650',1025,'yes','confirmed',NULL,NULL,'2025-07-25 13:14:57'),(10020,1002,100,10000.00,'2025-07-29','mobile_money','0731234567',1001,'contribution','confirmed',NULL,NULL,'2025-07-28 23:11:50');
/*!40000 ALTER TABLE `contributions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback` (
  `feedback_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `feedback_type` enum('suggestion','bug_report','feature_request','complaint','compliment','other') NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `priority` enum('low','medium','high','urgent') DEFAULT 'medium',
  `status` enum('pending','reviewed','in_progress','resolved','closed') DEFAULT 'pending',
  `admin_response` text DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`feedback_id`),
  KEY `user_id` (`user_id`),
  KEY `admin_id` (`admin_id`),
  KEY `status` (`status`),
  KEY `feedback_type` (`feedback_type`),
  KEY `priority` (`priority`),
  KEY `created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,1001,'suggestion','Improve Dashboard Layout','The dashboard could be more user-friendly with better organization of the menu items. Consider grouping related functions together.','medium','reviewed','ok',1000,'2025-06-17 15:54:39','2025-06-17 12:10:18','2025-06-17 15:54:39'),(2,1002,'bug_report','Profile Picture Upload Issue','Sometimes the profile picture upload fails without showing an error message. This happens when the file size is large.','high','resolved','byemeye',1001,'2025-06-17 13:38:28','2025-06-17 12:10:18','2025-06-17 13:38:28'),(3,1003,'compliment','Great System Design','I really appreciate the clean and intuitive design of the system. It makes managing our group activities much easier.','low','resolved','saw',1001,'2025-06-17 13:33:14','2025-06-17 12:10:18','2025-06-17 13:33:14'),(4,1001,'compliment','gushima','sisitumu ninziza cyane kbsss','high','in_progress','m',1000,'2025-06-17 16:39:13','2025-06-17 12:12:19','2025-06-17 16:39:13'),(5,1001,'suggestion','Improve Member Management Interface','The current member management interface could be improved with better filtering options and bulk actions. It would be helpful to have the ability to export member lists and send bulk notifications.','medium','resolved','thanks',1000,'2025-06-17 13:16:09','2025-06-17 12:44:39','2025-06-17 13:16:09'),(6,1007,'bug_report','Payment Approval System Issue','There seems to be an issue with the payment approval system. Sometimes when I approve a payment, it shows as approved but the member still sees it as pending. This is causing confusion among members.','high','reviewed','ok',1000,'2025-06-17 15:54:49','2025-06-17 12:44:39','2025-06-17 15:54:49'),(7,1008,'feature_request','Mobile App for Group Management','Many of our group members use mobile phones primarily. It would be great to have a mobile app version of the system that allows basic functions like viewing balances, making payments, and receiving notifications.','low','reviewed','ok',1000,'2025-06-17 15:54:56','2025-06-17 12:44:39','2025-06-17 15:54:56'),(8,1001,'complaint','Slow System Performance During Peak Hours','The system becomes very slow during peak hours (evenings and weekends) when most members are active. Page loading times increase significantly and sometimes transactions timeout.','urgent','pending',NULL,NULL,NULL,'2025-06-17 12:44:39','2025-06-17 12:44:39'),(9,1007,'compliment','Great Reporting Features','I want to commend the development team for the excellent reporting features. The financial reports are very detailed and help me manage the group finances effectively. The export functionality is particularly useful.','low','pending',NULL,NULL,NULL,'2025-06-17 12:44:39','2025-06-17 12:44:39'),(10,1002,'suggestion','Improve Meeting Schedule Notifications','It would be helpful if we could receive meeting reminders via SMS or WhatsApp, not just through the system. Many members don\'t check the system daily and miss important meetings.','medium','pending',NULL,NULL,NULL,'2025-06-17 13:46:56','2025-06-17 13:46:56'),(11,1003,'complaint','Difficulty Making Loan Payments','The loan payment process is confusing. I tried to make a payment last week but couldn\'t figure out how to complete it. The instructions are not clear enough for non-tech-savvy members.','high','pending',NULL,NULL,NULL,'2025-06-17 13:46:56','2025-06-17 13:46:56'),(12,1004,'feature_request','Mobile-Friendly Interface Needed','Most of us access the system from our phones, but the interface is difficult to use on mobile. Please make it more mobile-friendly with larger buttons and simpler navigation.','high','pending',NULL,NULL,NULL,'2025-06-17 13:46:56','2025-06-17 13:46:56'),(13,1002,'bug_report','Balance Display Issue','My account balance sometimes shows incorrect amounts. Yesterday it showed 50,000 RWF but today it shows 45,000 RWF without any transactions. This is causing confusion and worry.','urgent','pending',NULL,NULL,NULL,'2025-06-17 13:46:56','2025-06-17 13:46:56'),(14,1003,'compliment','Great Savings Tracking Feature','I really appreciate the savings tracking feature. It helps me see my progress and motivates me to save more. The charts and graphs are very helpful and easy to understand.','low','pending',NULL,NULL,NULL,'2025-06-17 13:46:56','2025-06-17 13:46:56'),(15,1002,'suggestion','Test Feedback - 2025-06-17 16:12:58','This is a test feedback message to verify that the feedback submission system is working correctly. The message contains enough characters to pass validation.','medium','pending',NULL,NULL,NULL,'2025-06-17 14:12:58','2025-06-17 14:12:58'),(16,1012,'suggestion','Ndarega','ndarenga umunyamuryango watwambuye','high','reviewed','sawa',1008,'2025-06-17 15:38:19','2025-06-17 15:37:06','2025-06-17 15:38:19'),(17,1023,'suggestion','deal','its fine oooh','medium','reviewed','thanks',1007,'2025-06-17 17:06:41','2025-06-17 17:05:36','2025-06-17 17:06:41');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_categories`
--

DROP TABLE IF EXISTS `feedback_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_key` varchar(50) NOT NULL,
  `name_en` varchar(100) NOT NULL,
  `name_rw` varchar(100) NOT NULL,
  `description_en` text DEFAULT NULL,
  `description_rw` text DEFAULT NULL,
  `icon` varchar(50) DEFAULT 'fas fa-comment',
  `color` varchar(7) DEFAULT '#007cba',
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `category_key` (`category_key`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_categories`
--

LOCK TABLES `feedback_categories` WRITE;
/*!40000 ALTER TABLE `feedback_categories` DISABLE KEYS */;
INSERT INTO `feedback_categories` VALUES (1,'general_inquiry','General Inquiry','Ibibazo Rusange','General questions about the platform','Ibibazo rusange ku rubuga','fas fa-question-circle','#007cba',1,1,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(2,'technical_support','Technical Support','Ubufasha bw\'Ikoranabuhanga','Technical issues and support requests','Ibibazo by\'ikoranabuhanga n\'ubufasha','fas fa-tools','#dc3545',1,2,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(3,'group_management','Group Management','Gucunga Ikimina','Help with managing savings groups','Ubufasha mu gucunga ibimina by\'ubuzigame','fas fa-users-cog','#28a745',1,3,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(4,'partnership','Partnership','Ubufatanye','Partnership and collaboration opportunities','Amahirwe yo gufatanya no gukorana','fas fa-handshake','#17a2b8',1,4,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(5,'feedback','Feedback & Suggestions','Ibitekerezo n\'Ibyifuzo','User feedback and improvement suggestions','Ibitekerezo by\'abakoresha n\'ibyifuzo byo guteza imbere','fas fa-lightbulb','#ffc107',1,5,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(6,'bug_report','Bug Report','Raporo y\'Amakosa','Report system bugs and errors','Raporo y\'amakosa n\'amakosa ya sisitemu','fas fa-bug','#e74c3c',1,6,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(7,'feature_request','Feature Request','Gusaba Ibintu Bishya','Request new features and functionality','Gusaba ibintu bishya n\'imikorere','fas fa-plus-circle','#9b59b6',1,7,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(8,'system_improvement','System Improvement','Guteza Imbere Sisitemu','Suggestions for system improvements','Ibyifuzo byo guteza imbere sisitemu','fas fa-chart-line','#3498db',1,8,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(9,'user_experience','User Experience','Uburambe bw\'Ukoresha','Feedback about user experience and interface','Ibitekerezo ku burambe bw\'ukoresha n\'interface','fas fa-smile','#f39c12',1,9,'2025-06-13 14:28:33','2025-06-13 14:28:33'),(10,'other','Other','Ibindi','Other types of feedback and messages','Ubundi bwoko bw\'ibitekerezo n\'ubutumwa','fas fa-ellipsis-h','#6c757d',1,10,'2025-06-13 14:28:33','2025-06-13 14:28:33');
/*!40000 ALTER TABLE `feedback_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_messages`
--

DROP TABLE IF EXISTS `feedback_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_role` enum('member','group_leader','association_admin','guest') DEFAULT 'guest',
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `category` enum('general_inquiry','technical_support','group_management','partnership','feedback','bug_report','feature_request','system_improvement','user_experience','other') NOT NULL DEFAULT 'general_inquiry',
  `priority` enum('low','normal','high','urgent') DEFAULT 'normal',
  `status` enum('new','in_progress','resolved','closed','archived') DEFAULT 'new',
  `source` enum('contact_form','member_dashboard','leader_dashboard','system_generated') NOT NULL,
  `page_url` varchar(500) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `admin_response` text DEFAULT NULL,
  `responded_by` int(11) DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `read_by` int(11) DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attachments`)),
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`tags`)),
  `internal_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `responded_by` (`responded_by`),
  KEY `read_by` (`read_by`),
  KEY `idx_status_created` (`status`,`created_at`),
  KEY `idx_category_priority` (`category`,`priority`),
  KEY `idx_user_created` (`user_id`,`created_at`),
  KEY `idx_source_status` (`source`,`status`),
  KEY `idx_is_read_created` (`is_read`,`created_at`),
  KEY `idx_priority_status` (`priority`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_messages`
--

LOCK TABLES `feedback_messages` WRITE;
/*!40000 ALTER TABLE `feedback_messages` DISABLE KEYS */;
INSERT INTO `feedback_messages` VALUES (1,NULL,'Test User','test@example.com','guest','Test Contact Form Message','This is a test message from the contact form to verify the feedback system is working correctly.','general_inquiry','normal','new','contact_form',NULL,NULL,NULL,NULL,NULL,NULL,1,1000,'2025-06-17 10:07:43',NULL,NULL,NULL,'2025-06-13 14:32:41','2025-06-17 10:07:43'),(2,NULL,'Member Test','member@example.com','member','System Feedback from Member','This is test feedback from a member dashboard to check the feedback functionality.','feedback','normal','new','member_dashboard',NULL,NULL,NULL,NULL,NULL,NULL,1,1000,'2025-06-17 10:07:48',NULL,NULL,NULL,'2025-06-13 14:32:41','2025-06-17 10:07:48'),(3,NULL,'Leader Test','leader@example.com','group_leader','Group Management Suggestion','This is test feedback from a group leader about group management features.','group_management','high','new','leader_dashboard',NULL,NULL,NULL,NULL,NULL,NULL,1,1000,'2025-06-17 07:53:47',NULL,NULL,NULL,'2025-06-13 14:32:41','2025-06-17 07:53:47'),(4,NULL,'umuhire kamwanya nuswayiba','umu@gmail.com','guest','general_inquiry','mwiriwe neza nasabaga ubusobanuro kuri website yanyu kubinjyanye nuko ikora','general_inquiry','normal','new','contact_form','http://localhost/Ikimina%20Pro/contact.php','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Safari/537.36 Edg/137.0.0.0','::1',NULL,NULL,NULL,1,1000,'2025-06-17 07:54:19',NULL,NULL,NULL,'2025-06-17 07:52:41','2025-06-17 07:54:19'),(5,NULL,'umuhire nuswayiba','umuhirenouswabah@gmail.com','guest','general_inquiry','kwiyandikisha byananiye','general_inquiry','normal','new','contact_form','http://localhost/Ikimina%20Pro/contact.php','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36 Edg/138.0.0.0','::1',NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,'2025-07-03 12:19:40','2025-07-03 12:19:40');
/*!40000 ALTER TABLE `feedback_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback_responses`
--

DROP TABLE IF EXISTS `feedback_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback_responses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `feedback_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `response_text` text NOT NULL,
  `is_internal` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_feedback_created` (`feedback_id`,`created_at`),
  KEY `idx_admin_created` (`admin_id`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback_responses`
--

LOCK TABLES `feedback_responses` WRITE;
/*!40000 ALTER TABLE `feedback_responses` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback_responses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `financial_reports`
--

DROP TABLE IF EXISTS `financial_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `financial_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ikimina_id` int(11) NOT NULL,
  `report_type` enum('monthly','quarterly','annual','custom') NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `total_contributions` decimal(12,2) DEFAULT 0.00,
  `total_loans` decimal(12,2) DEFAULT 0.00,
  `total_repayments` decimal(12,2) DEFAULT 0.00,
  `outstanding_loans` decimal(12,2) DEFAULT 0.00,
  `total_interest` decimal(12,2) DEFAULT 0.00,
  `total_fees` decimal(12,2) DEFAULT 0.00,
  `net_savings` decimal(12,2) DEFAULT 0.00,
  `report_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`report_data`)),
  `generated_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `generated_by` (`generated_by`),
  KEY `idx_group` (`ikimina_id`),
  KEY `idx_type` (`report_type`),
  KEY `idx_period` (`period_start`,`period_end`)
) ENGINE=InnoDB AUTO_INCREMENT=1000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financial_reports`
--

LOCK TABLES `financial_reports` WRITE;
/*!40000 ALTER TABLE `financial_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `financial_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fines`
--

DROP TABLE IF EXISTS `fines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fines` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reason_en` varchar(200) NOT NULL,
  `reason_rw` varchar(200) NOT NULL,
  `fine_date` date NOT NULL,
  `status` enum('pending','paid') DEFAULT 'pending',
  `recorded_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `meeting_id` int(11) DEFAULT NULL,
  `fine_type` enum('manual','auto_no_response','auto_absence','excuse_rejected') DEFAULT 'manual',
  PRIMARY KEY (`id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `recorded_by` (`recorded_by`)
) ENGINE=InnoDB AUTO_INCREMENT=1000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fines`
--

LOCK TABLES `fines` WRITE;
/*!40000 ALTER TABLE `fines` DISABLE KEYS */;
/*!40000 ALTER TABLE `fines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fines_enhanced`
--

DROP TABLE IF EXISTS `fines_enhanced`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fines_enhanced` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `fine_type` enum('late_profit_payment','meeting_absence','late_contribution','other') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reason_en` varchar(500) NOT NULL,
  `reason_rw` varchar(500) NOT NULL,
  `fine_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` enum('pending','paid','waived') DEFAULT 'pending',
  `payment_date` date DEFAULT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `recorded_by` int(11) NOT NULL,
  `waived_by` int(11) DEFAULT NULL,
  `waived_reason` text DEFAULT NULL,
  `related_loan_id` int(11) DEFAULT NULL,
  `related_meeting_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `fine_type` (`fine_type`),
  KEY `status` (`status`),
  KEY `fine_date` (`fine_date`),
  KEY `fines_enhanced_ibfk_3` (`recorded_by`),
  KEY `fines_enhanced_ibfk_4` (`waived_by`),
  KEY `fines_enhanced_ibfk_5` (`related_loan_id`),
  KEY `fines_enhanced_ibfk_6` (`related_meeting_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1003 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fines_enhanced`
--

LOCK TABLES `fines_enhanced` WRITE;
/*!40000 ALTER TABLE `fines_enhanced` DISABLE KEYS */;
INSERT INTO `fines_enhanced` VALUES (1000,1000,100,'late_profit_payment',500.00,'Late profit payment for loan','Gutinda kwishyura inyungu y\'inguzanyo','2025-06-11','2025-06-18','waived',NULL,NULL,NULL,1000,1001,'yh',NULL,NULL,'2025-06-11 17:00:48','2025-06-12 10:38:50'),(1001,1001,100,'meeting_absence',300.00,'Missed scheduled group meeting','Kutitabira inama y\'ikimina yateganijwe','2025-06-11','2025-06-18','paid','2025-06-12','bank_transfer','0792002198',1000,NULL,NULL,NULL,NULL,'2025-06-11 17:00:48','2025-06-12 10:40:19'),(1002,1002,100,'late_profit_payment',500.00,'Late profit payment for loan','Gutinda kwishyura inyungu y\'inguzanyo','2025-06-11','2025-06-18','waived',NULL,NULL,NULL,1000,1001,'murakoze',NULL,NULL,'2025-06-11 17:00:48','2025-06-12 10:41:10');
/*!40000 ALTER TABLE `fines_enhanced` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_activity_feed`
--

DROP TABLE IF EXISTS `group_activity_feed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `group_activity_feed` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ikimina_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity_type` enum('loan_application','loan_approval','loan_disbursement','loan_payment','contribution_submitted','contribution_approved','member_joined','meeting_scheduled','announcement','payment_method_updated') NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_rw` varchar(255) NOT NULL,
  `description_en` text NOT NULL,
  `description_rw` text NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `is_public` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_activity_feed_ikimina` (`ikimina_id`),
  KEY `idx_activity_feed_user` (`user_id`),
  KEY `idx_activity_feed_type` (`activity_type`),
  KEY `idx_activity_feed_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_activity_feed`
--

LOCK TABLES `group_activity_feed` WRITE;
/*!40000 ALTER TABLE `group_activity_feed` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_activity_feed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `group_announcements`
--

DROP TABLE IF EXISTS `group_announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `group_announcements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ikimina_id` int(11) NOT NULL,
  `announcement_type` enum('meeting','event','general','emergency') NOT NULL,
  `title_en` varchar(200) NOT NULL,
  `title_rw` varchar(200) NOT NULL,
  `message_en` text NOT NULL,
  `message_rw` text NOT NULL,
  `created_by` int(11) NOT NULL,
  `target_audience` enum('group_members','all_users','leaders_only') DEFAULT 'group_members',
  `priority` enum('low','normal','high','urgent') DEFAULT 'normal',
  `scheduled_date` datetime DEFAULT NULL,
  `event_date` datetime DEFAULT NULL,
  `location_en` varchar(200) DEFAULT NULL,
  `location_rw` varchar(200) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `created_by` (`created_by`),
  KEY `announcement_type` (`announcement_type`),
  KEY `target_audience` (`target_audience`),
  KEY `priority` (`priority`),
  KEY `scheduled_date` (`scheduled_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1006 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_announcements`
--

LOCK TABLES `group_announcements` WRITE;
/*!40000 ALTER TABLE `group_announcements` DISABLE KEYS */;
INSERT INTO `group_announcements` VALUES (1000,103,'event','time for party😘❤️','icyororii cyagarutseee😘❤️','come and celebrate with us','muzaze twishimane',1007,'group_members','high',NULL,'2025-08-01 20:32:00','kigali','kigali',1,'2025-06-12 11:33:37','2025-06-12 11:33:37'),(1001,100,'emergency','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha',1001,'all_users','high',NULL,NULL,'','',1,'2025-06-12 11:39:24','2025-06-12 11:39:24'),(1002,100,'meeting','about fines','kubinjyanye na mande','come and we talk about the fines','muzaze tuvuge kubinjyanye namande',1001,'group_members','high',NULL,'2025-06-19 16:01:00','selena hotel','',1,'2025-06-17 14:01:31','2025-06-17 14:01:31'),(1003,103,'meeting','Meeting Excuse from Umuhire Halila','Impamvu yo kutitabira inama ya Umuhire Halila','Umuhire Halila will not attend the meeting on 2025-06-30 at kivu.\n\nReason: i will not come due to the sickness','Umuhire Halila ntazitabira inama yo ku 2025-06-30 i kivu.\n\nImpamvu: ntago nzaza kubera ko ndwaye',1004,'group_members','normal',NULL,NULL,NULL,NULL,1,'2025-06-18 08:16:32','2025-06-18 08:16:32'),(1004,103,'meeting','Meeting Excuse from Mamadou Diala','Impamvu yo kutitabira inama ya Mamadou Diala','Mamadou Diala will not attend the meeting on 2025-06-30 at kivu.\n\nReason: i will come','Mamadou Diala ntazitabira inama yo ku 2025-06-30 i kivu.\n\nImpamvu: nzaz kbs',1023,'group_members','normal',NULL,NULL,NULL,NULL,1,'2025-06-18 08:19:50','2025-06-18 08:19:50'),(1005,103,'meeting','Meeting Excuse from juju juju','Impamvu yo kutitabira inama ya juju juju','juju juju will not attend the meeting on 2025-06-30 at kivu.\n\nReason: i will come','juju juju ntazitabira inama yo ku 2025-06-30 i kivu.\n\nImpamvu: nzaza kwer',1021,'group_members','normal',NULL,NULL,NULL,NULL,1,'2025-06-18 08:21:50','2025-06-18 08:21:50');
/*!40000 ALTER TABLE `group_announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guarantor_approvals`
--

DROP TABLE IF EXISTS `guarantor_approvals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guarantor_approvals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `guarantor_member_id` int(11) NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `response_date` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_loan_guarantor` (`loan_id`,`guarantor_member_id`),
  KEY `idx_loan_id` (`loan_id`),
  KEY `idx_guarantor_member_id` (`guarantor_member_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guarantor_approvals`
--

LOCK TABLES `guarantor_approvals` WRITE;
/*!40000 ALTER TABLE `guarantor_approvals` DISABLE KEYS */;
INSERT INTO `guarantor_approvals` VALUES (1,1000,1000,'accepted','2025-07-27 16:58:36','Kwemera vuba nk\'umuyobozi w\'itsinda','2025-06-11 11:04:39','2025-07-27 16:58:36'),(2,1001,1003,'pending',NULL,NULL,'2025-06-11 16:40:17','2025-07-03 17:27:08'),(3,1002,1004,'pending',NULL,NULL,'2025-07-03 16:38:58','2025-07-03 17:27:08'),(4,1003,1005,'pending',NULL,NULL,'2025-07-25 18:27:06','2025-07-25 18:27:06'),(5,1004,1000,'accepted','2025-07-27 16:57:24','Kwemera vuba nk\'umuyobozi w\'itsinda','2025-07-27 15:35:36','2025-07-27 16:57:24');
/*!40000 ALTER TABLE `guarantor_approvals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ibimina`
--

DROP TABLE IF EXISTS `ibimina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ibimina` (
  `ikimina_id` int(11) NOT NULL AUTO_INCREMENT,
  `name_en` varchar(100) NOT NULL,
  `name_rw` varchar(100) NOT NULL,
  `description_en` text DEFAULT NULL,
  `description_rw` text DEFAULT NULL,
  `leader_id` int(11) DEFAULT NULL,
  `contribution_amount` decimal(10,2) NOT NULL,
  `meeting_frequency` enum('weekly','biweekly','monthly') DEFAULT 'weekly',
  `meeting_day` enum('monday','tuesday','wednesday','thursday','friday','saturday','sunday') DEFAULT NULL,
  `meeting_time` time DEFAULT NULL,
  `location_en` varchar(200) DEFAULT NULL,
  `location_rw` varchar(200) DEFAULT NULL,
  `max_members` int(11) DEFAULT 20,
  `current_members` int(11) DEFAULT 0,
  `status` enum('pending','active','inactive','full','rejected') DEFAULT 'pending',
  `registration_fee` decimal(10,2) DEFAULT 0.00,
  `bank_name` varchar(100) DEFAULT NULL,
  `bank_account_number` varchar(50) DEFAULT NULL,
  `bank_account_name` varchar(100) DEFAULT NULL,
  `mobile_money_provider` enum('mtn','airtel','both') DEFAULT NULL,
  `mobile_money_number` varchar(20) DEFAULT NULL,
  `mobile_money_name` varchar(100) DEFAULT NULL,
  `payment_instructions_en` text DEFAULT NULL,
  `payment_instructions_rw` text DEFAULT NULL,
  `payment_info_updated_at` timestamp NULL DEFAULT NULL,
  `payment_info_updated_by` int(11) DEFAULT NULL,
  `payment_info_approval_status` enum('approved','pending','rejected') DEFAULT 'approved',
  `payment_info_approved_at` timestamp NULL DEFAULT NULL,
  `payment_info_approved_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `approved_at` datetime DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `rejected_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`ikimina_id`),
  KEY `leader_id` (`leader_id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ibimina`
--

LOCK TABLES `ibimina` WRITE;
/*!40000 ALTER TABLE `ibimina` DISABLE KEYS */;
INSERT INTO `ibimina` VALUES (100,'Truth','Ukuli','We here for you','Turahari kubwawe',1001,10000.00,'weekly','thursday','18:29:00','Goico','Munsi gato ya gare',20,3,'active',1000.00,'New Bank','NEW456','New Account','airtel','0731234567','New Mobile','New instructions EN','New instructions RW','2025-07-03 14:06:19',1001,'approved','2025-07-03 14:06:19',1000,'2025-06-11 11:04:39','2025-07-27 11:11:20','2025-06-11 13:04:39',1000,NULL,NULL),(103,'Stand and shine','Haguruka urabagirane','We better be who we are that than to be whom we don\'t believe','Icyiza nuko twaba abo turi bo kurusha uko twaba abo tutizera',1007,26000.00,'monthly','sunday','17:20:00','Kalisimbi','kalisimbi, ganza plaza',25,6,'active',15000.00,'BK','55667548965','Haguruka','both','0784567324','Haguruka urabagirane','Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w&#039;ikimina kugira ngo ubone amabwiriza yo kwishyura.','2025-07-03 14:09:11',1007,'approved','2025-07-03 14:09:11',1000,'2025-06-11 11:15:36','2025-07-09 11:54:08','2025-06-11 13:54:56',1000,NULL,NULL),(104,'better tomorow','ejo heza','come join us for better future','twiyungeho kubwa hazaza heza hacu twese',1008,15000.00,'weekly','monday','15:45:00','musanze','musanze',35,5,'active',10000.00,'BK','789456123078','Ejo heza group','both','0784587563','Umuhire','Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w&#039;ikimina kugira ngo ubone amabwiriza yo kwishyura.','2025-07-10 13:36:55',1008,'approved','2025-07-10 13:36:55',1000,'2025-06-12 11:43:04','2025-07-10 13:36:55','2025-06-12 13:44:25',1000,NULL,NULL),(105,'love each other','Dupendane','ngwino tuguhindurire ubuzima','come and we change your life',1025,12000.00,'weekly','tuesday','14:00:00','kigali','kigali',25,4,'active',5000.00,'BK','1789546321789','Dupendane','both','0789645341','Dupendane group','check well before send the money','reba neza aho ushyize amafranga',NULL,NULL,'approved','2025-07-10 15:41:17',1,'2025-07-09 12:03:29','2025-07-27 11:09:45','2025-07-09 14:08:58',1000,NULL,NULL),(106,'Igiceri Program','Coin Program','program for saving in some villages in rwanda','porogaramu yo kwizigama mimudugudu',1028,5000.00,'weekly','monday','07:00:00','Rusagara Village','Rusagara Village',50,1,'active',2000.00,'Sacco Bank','4007100739262','Igiceri Program','both','0788556650','Umuhire Nuswayiba',NULL,NULL,NULL,NULL,'pending','2025-07-26 17:05:51',1028,'2025-07-26 17:05:51','2025-07-26 17:06:40','2025-07-26 19:06:40',1000,NULL,NULL);
/*!40000 ALTER TABLE `ibimina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `join_requests`
--

DROP TABLE IF EXISTS `join_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `join_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `message_en` text DEFAULT NULL,
  `message_rw` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `request_date` date DEFAULT curdate(),
  `processed_by` int(11) DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_group_pending` (`user_id`,`ikimina_id`,`status`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_ikimina_id` (`ikimina_id`),
  KEY `idx_status` (`status`),
  KEY `idx_created_at` (`created_at`),
  KEY `processed_by` (`processed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `join_requests`
--

LOCK TABLES `join_requests` WRITE;
/*!40000 ALTER TABLE `join_requests` DISABLE KEYS */;
INSERT INTO `join_requests` VALUES (1,1012,104,'I would like to join this savings group to improve my financial future and learn about saving.','Ndashaka kwinjira muri iki kimina cy\'ubuzigame kugira ngo nteze imbere ejo hazaza h\'amafaranga yanjye kandi nige kubika.','approved','2025-06-12 16:30:45','2025-06-12 16:43:35','2025-06-12',1008,'2025-06-12 16:43:35',NULL),(2,1011,104,'I would like to join this savings group to improve my financial future and learn about saving.','Ndashaka kwinjira muri iki kimina cy\'ubuzigame kugira ngo nteze imbere ejo hazaza h\'amafaranga yanjye kandi nige kubika.','rejected','2025-06-12 16:30:45','2025-06-13 12:33:42','2025-06-12',1008,'2025-06-13 12:33:42',NULL),(3,1002,104,'I would like to join this savings group to improve my financial future and learn about saving.','Ndashaka kwinjira muri iki kimina cy\'ubuzigame kugira ngo nteze imbere ejo hazaza h\'amafaranga yanjye kandi nige kubika.','rejected','2025-06-12 16:30:45','2025-06-12 21:35:22','2025-06-12',1008,'2025-06-12 21:35:22',NULL),(4,1003,104,'I would like to join this savings group to improve my financial future and learn about saving.','Ndashaka kwinjira muri iki kimina cy\'ubuzigame kugira ngo nteze imbere ejo hazaza h\'amafaranga yanjye kandi nige kubika.','rejected','2025-06-12 16:30:45','2025-06-12 21:35:14','2025-06-12',1008,'2025-06-12 21:35:14',NULL),(5,1013,103,'I would like to join this savings group to improve my financial future and learn about saving.','Ndashaka kwinjira muri iki kimina cy\'ubuzigame kugira ngo nteze imbere ejo hazaza h\'amafaranga yanjye kandi nige kubika.','rejected','2025-06-12 16:30:45','2025-06-12 21:44:08','2025-06-12',1007,'2025-06-12 21:44:08',NULL),(6,1012,100,'I would like to join this group','I would like to join this group','rejected','2025-06-13 10:29:27','2025-06-13 10:40:36','2025-06-13',1001,'2025-06-13 10:40:36',NULL),(8,1020,103,'Automatically created during member registration','Akokanya Byaremwe mu gihe cyo kwiyandikisha','rejected','2025-06-13 12:11:48','2025-06-13 12:14:10','2025-06-13',1007,'2025-06-13 12:14:10',NULL),(9,1021,103,'Automatically created during member registration','Akokanya Byaremwe  mu gihe cyo kwiyandikisha','approved','2025-06-13 12:12:56','2025-06-13 12:15:29','2025-06-13',1007,'2025-06-13 12:15:29',NULL),(10,1022,104,'Automatically created during member registration','Akokanya Byaremwe  mu gihe cyo kwiyandikisha','approved','2025-06-13 12:32:44','2025-06-13 12:34:52','2025-06-13',1008,'2025-06-13 12:34:52',NULL),(11,1023,103,'Automatically created during member registration','Akokanya Byaremwe  mu gihe cyo kwiyandikisha','approved','2025-06-17 17:01:16','2025-06-17 17:04:00','2025-06-17',1007,'2025-06-17 17:04:00',NULL),(12,1024,103,'Automatically created during member registration','Akokanya Byaremwe  mu gihe cyo kwiyandikisha','approved','2025-07-09 11:51:55','2025-07-09 11:54:14','2025-07-09',1007,'2025-07-09 11:54:14',NULL),(13,1026,105,'','','approved','2025-07-10 14:40:46','2025-07-10 14:49:07','2025-07-10',1025,'2025-07-10 14:49:07',NULL),(14,1027,105,'Automatically created during member registration','Akokanya Byaremwe  mu gihe cyo kwiyandikisha','approved','2025-07-25 10:40:32','2025-07-25 10:43:07','2025-07-25',1025,'2025-07-25 10:43:07',NULL);
/*!40000 ALTER TABLE `join_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_notifications`
--

DROP TABLE IF EXISTS `loan_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loan_notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `notification_type` enum('loan_approved','loan_disbursed','loan_repaid','loan_defaulted') NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_rw` varchar(255) NOT NULL,
  `message_en` text NOT NULL,
  `message_rw` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_loan_id` (`loan_id`),
  KEY `idx_ikimina_id` (`ikimina_id`),
  KEY `idx_notification_type` (`notification_type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_notifications`
--

LOCK TABLES `loan_notifications` WRITE;
/*!40000 ALTER TABLE `loan_notifications` DISABLE KEYS */;
INSERT INTO `loan_notifications` VALUES (1,1004,100,'loan_approved','Loan Approved - sage BYIRINGIRO','Inguzanyo Yemewe - sage BYIRINGIRO','A loan of 70,000 RWF has been approved for sage BYIRINGIRO. Purpose: i want it','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO. Intego: ndayashaka','2025-07-27 16:59:00',1001),(2,1004,100,'loan_approved','Loan Approved - sage BYIRINGIRO','Inguzanyo Yemewe - sage BYIRINGIRO','A loan of 70,000 RWF has been approved for sage BYIRINGIRO. Purpose: i want it','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO. Intego: ndayashaka','2025-07-27 17:07:57',1001);
/*!40000 ALTER TABLE `loan_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_payments`
--

DROP TABLE IF EXISTS `loan_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loan_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT 'cash',
  `reference_number` varchar(50) DEFAULT NULL,
  `principal_amount` decimal(10,2) NOT NULL,
  `interest_amount` decimal(10,2) NOT NULL,
  `late_fee_amount` decimal(10,2) DEFAULT 0.00,
  `recorded_by` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('pending','confirmed','disputed') DEFAULT 'confirmed',
  `confirmed_by` int(11) DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `recorded_by` (`recorded_by`),
  KEY `idx_loan` (`loan_id`),
  KEY `idx_payment_date` (`payment_date`),
  KEY `idx_status` (`status`),
  KEY `loan_payments_confirmed_by_fk` (`confirmed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=10003 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_payments`
--

LOCK TABLES `loan_payments` WRITE;
/*!40000 ALTER TABLE `loan_payments` DISABLE KEYS */;
INSERT INTO `loan_payments` VALUES (10000,1000,3000.00,'2025-06-12','mobile_money','0788556650',0.00,3000.00,0.00,1001,'nayu kwezi','confirmed',NULL,NULL,'2025-06-12 10:46:18'),(10001,1004,3500.00,'2025-07-27','mobile_money','0788556650',0.00,3500.00,0.00,1001,'yes','confirmed',NULL,NULL,'2025-07-27 17:57:11'),(10002,1000,3000.00,'2025-07-29','mobile_money','0788556650',0.00,3000.00,0.00,1001,'profit','confirmed',NULL,NULL,'2025-07-29 07:15:09');
/*!40000 ALTER TABLE `loan_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_profit_payments`
--

DROP TABLE IF EXISTS `loan_profit_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loan_profit_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `month_number` int(11) NOT NULL,
  `due_date` date NOT NULL,
  `expected_amount` decimal(10,2) NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT 0.00,
  `payment_date` date DEFAULT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `status` enum('pending','paid','overdue','partially_paid') DEFAULT 'pending',
  `days_overdue` int(11) DEFAULT 0,
  `fine_applied` tinyint(1) DEFAULT 0,
  `fine_amount` decimal(10,2) DEFAULT 0.00,
  `recorded_by` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_loan_month` (`loan_id`,`month_number`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `status` (`status`),
  KEY `due_date` (`due_date`),
  KEY `loan_profit_payments_ibfk_4` (`recorded_by`)
) ENGINE=InnoDB AUTO_INCREMENT=1010 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_profit_payments`
--

LOCK TABLES `loan_profit_payments` WRITE;
/*!40000 ALTER TABLE `loan_profit_payments` DISABLE KEYS */;
INSERT INTO `loan_profit_payments` VALUES (1000,1000,1002,100,1,'2025-07-09',3000.00,3000.00,'2025-06-12',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:16'),(1001,1000,1002,100,2,'2025-08-09',3000.00,3000.00,'2025-06-12',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:37:52'),(1002,1000,1002,100,3,'2025-09-09',3000.00,3000.00,'2025-06-12',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:46:42'),(1003,1000,1002,100,4,'2025-10-09',3000.00,3000.00,'2025-07-29',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-29 07:15:09'),(1004,1000,1002,100,5,'2025-11-09',3000.00,0.00,NULL,NULL,NULL,'pending',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:15'),(1005,1000,1002,100,6,'2025-12-09',3000.00,0.00,NULL,NULL,NULL,'pending',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:15'),(1006,1001,1004,103,1,'2025-07-11',300.00,0.00,NULL,NULL,NULL,'pending',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:15'),(1007,1001,1004,103,2,'2025-08-11',300.00,0.00,NULL,NULL,NULL,'pending',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:15'),(1008,1004,1001,100,1,'2025-08-27',3500.00,3500.00,'2025-07-27',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:36:16'),(1009,1004,1001,100,2,'2025-09-27',3500.00,3500.00,'2025-07-27',NULL,NULL,'paid',0,0,0.00,NULL,NULL,'2025-07-27 19:36:15','2025-07-27 19:37:52');
/*!40000 ALTER TABLE `loan_profit_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_references`
--

DROP TABLE IF EXISTS `loan_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loan_references` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `reference_member_id` int(11) NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `response_date` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_loan_id` (`loan_id`),
  KEY `idx_reference_member_id` (`reference_member_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_references`
--

LOCK TABLES `loan_references` WRITE;
/*!40000 ALTER TABLE `loan_references` DISABLE KEYS */;
INSERT INTO `loan_references` VALUES (1,1002,1012,'pending',NULL,NULL,'2025-07-03 16:38:58','2025-07-03 16:38:58'),(2,1003,1005,'pending',NULL,NULL,'2025-07-25 18:27:08','2025-07-25 18:27:08'),(3,1004,1002,'accepted','2025-07-27 16:02:39','Quick approval','2025-07-27 15:36:04','2025-07-27 16:02:39');
/*!40000 ALTER TABLE `loan_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loan_repayments`
--

DROP TABLE IF EXISTS `loan_repayments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loan_repayments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `loan_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT 'cash',
  `reference_number` varchar(50) DEFAULT NULL,
  `recorded_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `loan_id` (`loan_id`),
  KEY `recorded_by` (`recorded_by`)
) ENGINE=InnoDB AUTO_INCREMENT=10000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loan_repayments`
--

LOCK TABLES `loan_repayments` WRITE;
/*!40000 ALTER TABLE `loan_repayments` DISABLE KEYS */;
/*!40000 ALTER TABLE `loan_repayments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `guarantor_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `interest_rate` decimal(5,2) DEFAULT 0.00,
  `loan_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` enum('pending','guarantor_pending','references_pending','approvals_pending','approvals_complete','approved','member_accepted','member_rejected','disbursed','repaid','defaulted','rejected') DEFAULT 'pending',
  `amount_repaid` decimal(10,2) DEFAULT 0.00,
  `approved_by` int(11) DEFAULT NULL,
  `purpose_en` text DEFAULT NULL,
  `purpose_rw` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `balance` decimal(10,2) DEFAULT 0.00,
  `requires_references` tinyint(1) DEFAULT 1 COMMENT 'Whether this loan requires member references',
  `reference_status` enum('pending','guarantor_pending','reference_pending','partial','complete','not_required') DEFAULT 'pending',
  `min_references` int(11) DEFAULT 1 COMMENT 'Minimum number of references required',
  `guarantor_status` enum('pending','accepted','rejected') DEFAULT 'pending' COMMENT 'Guarantor approval status',
  `guarantor_response_date` timestamp NULL DEFAULT NULL COMMENT 'When guarantor responded',
  `guarantor_notes` text DEFAULT NULL COMMENT 'Guarantor response notes',
  PRIMARY KEY (`id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `guarantor_id` (`guarantor_id`),
  KEY `approved_by` (`approved_by`),
  KEY `idx_loans_member_status` (`member_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=1005 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1000,1002,100,1000,60000.00,5.00,'2025-06-09','2025-12-09','',0.00,1000,'Kwiteza Imbere, Going on','Gucuruza','2025-06-11 11:04:39','2025-07-27 16:58:36',60000.00,1,'pending',1,'accepted','2025-07-27 16:58:36','Kwemera vuba nk\'umuyobozi w\'itsinda'),(1001,1004,103,1003,6000.00,5.00,'2025-06-11','2025-08-11','',0.00,1007,'trading','gucuruza','2025-06-11 16:40:17','2025-06-12 10:18:00',0.00,1,'pending',1,'pending',NULL,NULL),(1002,1010,103,1004,10000.00,5.00,'2025-07-03','2025-10-03','references_pending',0.00,NULL,'school fees','amafaranga y&#039;ishuri','2025-07-03 16:38:58','2025-07-03 16:38:58',0.00,1,'pending',1,'pending',NULL,NULL),(1003,1007,104,1005,15000.00,5.00,'2025-07-25','2025-10-25','approvals_pending',0.00,NULL,'school fees','amafranga yishuri','2025-07-25 18:27:06','2025-07-25 18:27:06',0.00,1,'guarantor_pending',1,'pending',NULL,NULL),(1004,1001,100,1000,70000.00,5.00,'2025-07-27','2025-09-27','disbursed',0.00,1001,'i want it','ndayashaka','2025-07-27 15:35:36','2025-07-27 17:57:49',0.00,1,'guarantor_pending',1,'accepted','2025-07-27 16:57:24','Kwemera vuba nk\'umuyobozi w\'itsinda');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_attendance`
--

DROP TABLE IF EXISTS `meeting_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meeting_attendance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `meeting_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `attendance_status` enum('attending','not_attending','maybe') NOT NULL,
  `reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_user` (`meeting_id`,`user_id`),
  KEY `idx_meeting_id` (`meeting_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_attendance_status` (`attendance_status`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=10007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_attendance`
--

LOCK TABLES `meeting_attendance` WRITE;
/*!40000 ALTER TABLE `meeting_attendance` DISABLE KEYS */;
INSERT INTO `meeting_attendance` VALUES (10000,1005,1004,'not_attending','i will not come due to the sickness','2025-06-18 08:16:32','2025-06-18 08:16:32'),(10001,1005,1023,'not_attending','i will come','2025-06-18 08:19:50','2025-06-18 08:19:50'),(10002,1005,1021,'not_attending','i will come','2025-06-18 08:21:50','2025-06-18 08:21:50'),(10003,1007,1003,'not_attending','ndarwaye','2025-07-27 07:00:53','2025-07-27 07:00:53'),(10004,1007,1002,'attending',NULL,'2025-07-27 07:04:20','2025-07-27 07:04:20'),(10005,1008,1003,'attending',NULL,'2025-07-29 07:21:47','2025-07-29 07:21:47'),(10006,1008,1002,'not_attending','i am sick','2025-07-29 07:22:32','2025-07-29 07:22:32');
/*!40000 ALTER TABLE `meeting_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_excuses`
--

DROP TABLE IF EXISTS `meeting_excuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meeting_excuses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `meeting_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `excuse_message_en` text NOT NULL,
  `excuse_message_rw` text NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `fine_waived` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_meeting_member_excuse` (`meeting_id`,`member_id`),
  KEY `member_id` (`member_id`),
  KEY `status` (`status`),
  KEY `meeting_excuses_ibfk_3` (`reviewed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=1005 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_excuses`
--

LOCK TABLES `meeting_excuses` WRITE;
/*!40000 ALTER TABLE `meeting_excuses` DISABLE KEYS */;
INSERT INTO `meeting_excuses` VALUES (1000,1005,1004,'i will not come due to the sickness','ntago nzaza kubera ko ndwaye','2025-06-18 08:16:32','pending',NULL,NULL,NULL,0),(1001,1005,1012,'i will come','nzaz kbs','2025-06-18 08:19:50','pending',NULL,NULL,NULL,0),(1002,1005,1010,'i will come','nzaza kwer','2025-06-18 08:21:50','pending',NULL,NULL,NULL,0),(1003,1007,1002,'ndarwaye','ndarwaye','2025-07-27 07:00:53','accepted',1001,'2025-07-27 07:02:32','Excuse accepted by leader',1),(1004,1008,1001,'i am sick','i am sick','2025-07-29 07:22:32','pending',NULL,NULL,NULL,0);
/*!40000 ALTER TABLE `meeting_excuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meetings`
--

DROP TABLE IF EXISTS `meetings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `meetings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ikimina_id` int(11) NOT NULL,
  `meeting_date` date NOT NULL,
  `meeting_time` time NOT NULL,
  `location_en` varchar(200) DEFAULT NULL,
  `location_rw` varchar(200) DEFAULT NULL,
  `agenda_en` text DEFAULT NULL,
  `agenda_rw` text DEFAULT NULL,
  `status` enum('scheduled','completed','cancelled') DEFAULT 'scheduled',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `response_deadline` datetime DEFAULT NULL,
  `auto_fine_amount` decimal(10,2) DEFAULT 0.00,
  `require_response` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `created_by` (`created_by`),
  KEY `idx_meetings_group_date` (`ikimina_id`,`meeting_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1009 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meetings`
--

LOCK TABLES `meetings` WRITE;
/*!40000 ALTER TABLE `meetings` DISABLE KEYS */;
INSERT INTO `meetings` VALUES (1000,100,'2025-06-19','19:31:00','mpenge','mpenge','Talking about registeration fees','kuganira kumafarang yo kwiyandikisha','cancelled',1001,'2025-06-11 17:14:07',NULL,0.00,1),(1001,100,'2025-06-19','19:31:00','Karere','karere','Talking about registeration fees','kuganira kumafarang yo kwiyandikisha','cancelled',1001,'2025-06-11 17:16:48',NULL,0.00,1),(1002,100,'2025-06-19','19:31:00','Karere','karere','Talking about registeration fees','kuganira kumafarang yo kwiyandikisha','cancelled',1001,'2025-06-11 17:19:31',NULL,0.00,1),(1003,100,'2025-06-20','12:05:00','selena hotel','selena hotel','come and we talk about the profit','muzaze tuvuge kubinjyanye ni nyungu','cancelled',1001,'2025-06-17 20:01:23',NULL,0.00,1),(1004,100,'2025-06-21','12:10:00','selena hotel','selena hotel','come early we share breakfast','muze kare dusangire ibya mugitondo','completed',1001,'2025-06-17 20:05:28',NULL,0.00,1),(1005,103,'2025-06-30','02:13:00','kivu','kivu','come and we discuss about the loan','muze tuganire kunguzanyo','scheduled',1007,'2025-06-18 08:14:13',NULL,0.00,1),(1006,104,'2025-07-10','07:40:00','kigali','kigali','meeting','inama','scheduled',1008,'2025-07-09 15:37:49','2025-07-09 17:40:00',1000.00,1),(1007,100,'2025-07-28','08:00:00','Rusagara Village','Rusagara Village','about loan','kwinguzanyo','scheduled',1001,'2025-07-27 06:59:35','2025-07-27 18:05:00',1000.00,1),(1008,100,'2025-07-30','22:19:00','Rusagara Village','Rusagara Village','loan','inguzanyo','scheduled',1001,'2025-07-29 07:20:42','2025-07-30 18:00:00',1000.00,1);
/*!40000 ALTER TABLE `meetings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `members` (
  `member_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `member_number` varchar(20) DEFAULT NULL,
  `join_date` date NOT NULL,
  `status` enum('active','inactive','suspended') DEFAULT 'active',
  `total_contributions` decimal(10,2) DEFAULT 0.00,
  `total_loans` decimal(10,2) DEFAULT 0.00,
  `total_fines` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `registration_fee_paid` tinyint(1) DEFAULT 0,
  `registration_fee_date` date DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `unique_member_group` (`user_id`,`ikimina_id`),
  UNIQUE KEY `member_number` (`member_number`),
  KEY `ikimina_id` (`ikimina_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1020 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1000,1001,100,'M100001','2025-06-05','active',30000.00,0.00,0.00,'2025-06-11 11:04:39','2025-07-25 11:21:27',1,'2025-06-12'),(1001,1002,100,'M100002','2025-06-05','active',10000.00,0.00,0.00,'2025-06-11 11:04:39','2025-07-10 17:35:02',1,'2025-07-10'),(1002,1003,100,'M100003','2025-06-05','active',30000.00,0.00,0.00,'2025-06-11 11:04:39','2025-07-28 23:11:50',1,'2025-06-12'),(1003,1007,103,'M103001','2025-06-11','active',26000.00,0.00,0.00,'2025-06-11 11:15:36','2025-06-12 21:44:31',1,'2025-06-12'),(1004,1004,103,'M103002','2025-06-11','active',26000.00,0.00,0.00,'2025-06-11 12:04:50','2025-06-17 20:31:52',1,'2025-06-17'),(1005,1008,104,'M104001','2025-06-12','active',30000.00,0.00,0.00,'2025-06-12 11:43:04','2025-07-09 16:24:41',0,NULL),(1007,1013,104,'M104002','2025-06-12','active',45000.00,0.00,0.00,'2025-06-12 14:32:50','2025-07-10 17:14:36',1,'2025-06-12'),(1009,1012,104,'M104003','2025-06-12','active',15000.00,0.00,0.00,'2025-06-12 16:42:44','2025-06-13 13:52:56',1,'2025-06-12'),(1010,1021,103,'M103003','2025-06-13','active',26000.00,0.00,0.00,'2025-06-13 12:14:38','2025-07-09 15:07:21',1,'2025-06-18'),(1011,1022,104,'M104004','2025-06-13','active',15000.00,0.00,0.00,'2025-06-13 12:34:01','2025-06-17 20:34:53',1,'2025-06-17'),(1012,1023,103,'M103004','2025-06-17','active',26000.00,0.00,0.00,'2025-06-17 17:03:29','2025-06-17 17:37:51',1,'2025-06-17'),(1013,1024,103,'M103005','2025-07-09','active',0.00,0.00,0.00,'2025-07-09 11:54:08','2025-07-09 11:54:08',0,NULL),(1014,1025,105,'M105001','2025-07-09','active',12000.00,0.00,0.00,'2025-07-09 12:03:29','2025-07-25 13:14:57',0,NULL),(1016,1026,105,'M105002','2025-07-10','active',0.00,0.00,0.00,'2025-07-10 14:49:01','2025-07-10 15:03:02',1,'2025-07-10'),(1017,1027,105,'M105003','2025-07-25','active',0.00,0.00,0.00,'2025-07-25 10:43:01','2025-07-27 08:59:39',1,'2025-07-27'),(1018,1028,106,'M106001','2025-07-26','active',0.00,0.00,0.00,'2025-07-26 17:05:51','2025-07-26 17:05:51',0,NULL);
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `update_group_member_count_insert` AFTER INSERT ON `members` FOR EACH ROW UPDATE ibimina
        SET current_members = (
            SELECT COUNT(*) FROM members
            WHERE ikimina_id = NEW.ikimina_id AND status = 'active'
        )
        WHERE ikimina_id = NEW.ikimina_id */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `notification_logs`
--

DROP TABLE IF EXISTS `notification_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notification_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `ikimina_id` int(11) DEFAULT NULL,
  `notification_type` varchar(50) NOT NULL,
  `channel` enum('in_app','email','push','sms') NOT NULL,
  `status` enum('sent','failed','pending') DEFAULT 'pending',
  `sent_at` timestamp NULL DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notification_logs_user` (`user_id`),
  KEY `idx_notification_logs_ikimina` (`ikimina_id`),
  KEY `idx_notification_logs_type` (`notification_type`),
  KEY `idx_notification_logs_status` (`status`),
  KEY `idx_notification_logs_channel` (`channel`),
  KEY `notification_logs_ibfk_3` (`notification_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_logs`
--

LOCK TABLES `notification_logs` WRITE;
/*!40000 ALTER TABLE `notification_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_templates`
--

DROP TABLE IF EXISTS `notification_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notification_templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `template_key` varchar(100) NOT NULL,
  `title_en` varchar(255) NOT NULL,
  `title_rw` varchar(255) NOT NULL,
  `message_en` text NOT NULL,
  `message_rw` text NOT NULL,
  `variables` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`variables`)),
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_template_key` (`template_key`),
  KEY `idx_template_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_templates`
--

LOCK TABLES `notification_templates` WRITE;
/*!40000 ALTER TABLE `notification_templates` DISABLE KEYS */;
INSERT INTO `notification_templates` VALUES (1,'loan_application','New Loan Application','Icyifuzo Gishya cy\'Inguzanyo','{member_name} has applied for a loan of {amount} in {group_name}. Purpose: {purpose}','{member_name} yasabye inguzanyo ya {amount} mu {group_name}. Intego: {purpose}','[\"member_name\", \"amount\", \"group_name\", \"purpose\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(2,'loan_approved','Loan Approved','Inguzanyo Yemewe','A loan of {amount} has been approved for {member_name} in {group_name}','Inguzanyo ya {amount} yemewe kuri {member_name} mu {group_name}','[\"member_name\", \"amount\", \"group_name\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(3,'contribution_submitted','New Contribution','Umusanzu Mushya','{member_name} has submitted a contribution of {amount} to {group_name}','{member_name} yohereje umusanzu wa {amount} kuri {group_name}','[\"member_name\", \"amount\", \"group_name\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(4,'contribution_approved','Contribution Approved','Umusanzu Wemewe','{member_name}\'s contribution of {amount} has been approved in {group_name}','Umusanzu wa {member_name} wa {amount} wemewe mu {group_name}','[\"member_name\", \"amount\", \"group_name\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(5,'meeting_scheduled','Meeting Scheduled','Inama Yateganijwe','Meeting scheduled for {group_name} on {date} at {time}','Inama yateganijwe kuri {group_name} ku wa {date} saa {time}','[\"group_name\", \"date\", \"time\", \"location\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(6,'new_member','New Member Joined','Umunyamuryango Mushya','Welcome {member_name} who has joined {group_name}!','Murakaza neza {member_name} winjiye mu {group_name}!','[\"member_name\", \"group_name\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24'),(7,'loan_payment','Loan Payment Made','Kwishyura kw\'Inguzanyo','{member_name} has made a payment of {amount} towards their loan in {group_name}','{member_name} yishyuye {amount} ku nguzanyo ye mu {group_name}','[\"member_name\", \"amount\", \"group_name\", \"remaining_balance\"]',1,'2025-07-10 16:39:24','2025-07-10 16:39:24');
/*!40000 ALTER TABLE `notification_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `ikimina_id` int(11) DEFAULT NULL,
  `type` enum('sms','email','system') NOT NULL,
  `title_en` varchar(200) DEFAULT NULL,
  `title_rw` varchar(200) DEFAULT NULL,
  `message_en` text NOT NULL,
  `message_rw` text NOT NULL,
  `status` enum('pending','sent','failed') DEFAULT 'pending',
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `idx_notifications_user_read` (`user_id`,`is_read`),
  KEY `idx_notifications_ikimina_type` (`ikimina_id`,`type`),
  KEY `idx_notifications_created_at` (`created_at`),
  KEY `idx_notifications_user_read_status` (`user_id`,`is_read`)
) ENGINE=InnoDB AUTO_INCREMENT=10310 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (10000,1000,NULL,'system','Welcome to Community Hub Groups','Murakaza neza ku Bimina by\'Abaturage','Welcome to the Community Hub Groups system!','Murakaza neza ku buryo bw\'Ibimina by\'Abaturage!','pending',NULL,'2025-06-11 11:04:39',0),(10001,1001,100,'system','Group Created Successfully','Ikimina Cyaremwe neza','Your group \'Truth\' has been created successfully.','Ikimina cyawe \'Ukuli\' cyaremwe neza.','pending',NULL,'2025-06-11 11:04:39',1),(10002,1007,103,'system','Group Registration Submitted','Icyifuzo cy\'Ikimina Cyoherejwe','Your group \'Stand and shine\' has been submitted for admin approval. You will be notified once it\'s reviewed.','Ikimina cyawe \'Haguruka urabagirane\' cyoherejwe kugira ngo gisuzumwe n\'umuyobozi mukuru. Uzamenyeshwa iyo gisuzumwe.','pending',NULL,'2025-06-11 11:15:36',1),(10003,1000,103,'system','New Group Registration','Ikimina Gishya Cyanditswe','New group \'Stand and shine\' registered by Haguruka urabagirane requires approval.','Ikimina gishya \'Haguruka urabagirane\' cyanditswe na Haguruka urabagirane gikeneye kwemezwa.','pending',NULL,'2025-06-11 11:15:36',0),(10004,1007,103,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','Umuhire Halila wants to join your group \'Stand and shine\'','Umuhire Halila ashaka kwinjira mu kimina cyawe \'Haguruka urabagirane\'','pending',NULL,'2025-06-11 12:04:21',1),(10006,1004,103,'','Contribution Recorded','Umusanzu Wanditswe','Your contribution of 26,000 RWF has been recorded by the group leader','Umusanzu wawe wa 26,000 RWF wanditswe n\'umuyobozi w\'ikimina','sent','2025-06-11 12:10:09','2025-06-11 12:08:14',1),(10007,1007,103,'system','New Loan Application','Icyifuzo Gishya cy\'Inguzanyo','New loan application of 6,000 RWF from a member in Stand and shine','Icyifuzo gishya cy\'inguzanyo ya 6,000 RWF kuva ku munyamuryango mu Haguruka urabagirane','pending',NULL,'2025-06-11 16:40:17',1),(10008,1004,103,'','Loan Approved','Inguzanyo Yemewe','Your loan request of 6,000 RWF has been approved.','Icyifuzo cyawe cy\'inguzanyo ya 6,000 RWF cyemewe.','pending',NULL,'2025-06-11 16:41:50',1),(10009,1001,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:14:07',1),(10010,1002,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:14:07',0),(10011,1003,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','sent','2025-06-11 17:21:10','2025-06-11 17:14:07',0),(10012,1001,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:16:48',1),(10013,1002,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:16:48',0),(10014,1003,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','sent','2025-06-11 17:21:08','2025-06-11 17:16:48',0),(10015,1001,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','pending',NULL,'2025-06-11 17:17:22',1),(10016,1002,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','pending',NULL,'2025-06-11 17:17:22',0),(10017,1003,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','sent','2025-06-11 17:21:06','2025-06-11 17:17:23',0),(10018,1001,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:19:31',1),(10019,1002,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:19:31',0),(10020,1003,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-19 at 19:31','Inama nshya yateganyijwe ku wa 2025-06-19 ku isaha 19:31','pending',NULL,'2025-06-11 17:19:31',0),(10021,1001,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','pending',NULL,'2025-06-11 17:19:51',1),(10022,1002,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','pending',NULL,'2025-06-11 17:19:51',0),(10023,1003,100,'','Meeting Cancelled','Inama Yahagaritswe','The meeting scheduled for 2025-06-19 has been cancelled. Reason: byabaye byinshi','Inama yari iteganijwe ku wa 2025-06-19 yahagaritswe. Impamvu: byabaye byinshi','sent','2025-06-11 17:20:55','2025-06-11 17:19:51',0),(10024,1007,103,'','Loan Accepted by Member','Inguzanyo Yemewe n\'Umunyamuryango','Member has accepted the loan of 6,000 RWF in Stand and shine. Ready for disbursement.','Umunyamuryango yemeye inguzanyo ya 6,000 RWF mu Haguruka urabagirane. Yiteguye gutangwa.','pending',NULL,'2025-06-12 10:18:00',1),(10025,1007,103,'','Contribution Recorded','Umusanzu Wanditswe','Your contribution of 26,000 RWF has been recorded by the group leader','Umusanzu wawe wa 26,000 RWF wanditswe n\'umuyobozi w\'ikimina','pending',NULL,'2025-06-12 10:35:42',1),(10026,1001,100,'','Contribution Recorded','Umusanzu Wanditswe','Your contribution of 10,000 RWF has been recorded by the group leader','Umusanzu wawe wa 10,000 RWF wanditswe n\'umuyobozi w\'ikimina','pending',NULL,'2025-06-12 10:37:26',1),(10027,1001,100,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 10,000 RWF has been approved and recorded.','Umusanzu wawe wa 10,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-12 10:38:04',1),(10028,1001,100,'system','New Loan Payment Submission','Kwishyura Inguzanyo Gushya','kazungu kaboss submitted a profit payment of 3,000 RWF for approval in Truth','kazungu kaboss yohereje profit payment ya 3,000 RWF kugira ngo yemezwe muri Ukuli','pending',NULL,'2025-06-12 10:44:39',1),(10029,1003,100,'system','Loan Payment Approved','Kwishyura Inguzanyo Byemewe','Your loan payment of 3,000 RWF has been approved and recorded.','Kwishyura inguzanyo yawe kwa 3,000 RWF byemewe kandi byanditswe.','sent','2025-06-12 10:48:45','2025-06-12 10:46:18',0),(10030,1001,100,'','Loan Accepted by Member','Inguzanyo Yemewe n\'Umunyamuryango','Member has accepted the loan of 60,000 RWF in Truth. Ready for disbursement.','Umunyamuryango yemeye inguzanyo ya 60,000 RWF mu Ukuli. Yiteguye gutangwa.','pending',NULL,'2025-06-12 10:48:03',1),(10031,1001,100,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','kazungu kaboss submitted a contribution of 10,000 RWF for approval in Truth','kazungu kaboss yohereje umusanzu wa 10,000 RWF kugira ngo wemezwe muri Ukuli','pending',NULL,'2025-06-12 11:00:32',1),(10032,1003,100,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 10,000 RWF has been approved and recorded.','Umusanzu wawe wa 10,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-12 11:01:36',0),(10033,1007,103,'system','time for party😘❤️','icyororii cyagarutseee😘❤️','come and celebrate with us','muzaze twishimane','pending',NULL,'2025-06-12 11:33:37',1),(10034,1004,103,'system','time for party😘❤️','icyororii cyagarutseee😘❤️','come and celebrate with us','muzaze twishimane','pending',NULL,'2025-06-12 11:33:37',1),(10035,1000,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',0),(10036,1001,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',1),(10037,1002,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',0),(10038,1003,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',0),(10039,1004,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',1),(10040,1007,NULL,'system','ikibazo','problem','are you having trouble of registering','murimo kugira ibibazo byo kwiyandikisha','pending',NULL,'2025-06-12 11:39:24',1),(10041,1008,104,'system','Group Registration Submitted','Icyifuzo cy\'Ikimina Cyoherejwe','Your group \'better tomorow\' has been submitted for admin approval. You will be notified once it\'s reviewed.','Ikimina cyawe \'ejo heza\' cyoherejwe kugira ngo gisuzumwe n\'umuyobozi mukuru. Uzamenyeshwa iyo gisuzumwe.','pending',NULL,'2025-06-12 11:43:04',0),(10042,1000,104,'system','New Group Registration','Ikimina Gishya Cyanditswe','New group \'better tomorow\' registered by ejo heza requires approval.','Ikimina gishya \'ejo heza\' cyanditswe na ejo heza gikeneye kwemezwa.','pending',NULL,'2025-06-12 11:43:04',0),(10044,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','kazungu kaboss wants to join your group \'better tomorow\'','kazungu kaboss ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 12:55:07',0),(10045,1003,104,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'better tomorow\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'ejo heza\' cyanze.','pending',NULL,'2025-06-12 12:55:34',0),(10046,1001,100,'system','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','kazungu kaboss has paid their registration fee of 1,000 RWF','kazungu kaboss yishyuye amafaranga y\'iyandikishe 1,000 RWF','pending',NULL,'2025-06-12 13:18:36',1),(10047,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','Murekatete Fatuma wants to join your group \'better tomorow\'','Murekatete Fatuma ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 14:32:04',0),(10049,1008,104,'system','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Murekatete Fatuma has paid their registration fee of 10,000 RWF','Murekatete Fatuma yishyuye amafaranga y\'iyandikishe 10,000 RWF','pending',NULL,'2025-06-12 14:34:57',0),(10050,1008,104,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','Murekatete Fatuma submitted a contribution of 15,000 RWF for approval in better tomorow','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kugira ngo wemezwe muri ejo heza','pending',NULL,'2025-06-12 14:35:55',0),(10051,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','byiri samuel wants to join your group \'better tomorow\'','byiri samuel ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 14:38:06',0),(10052,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','byiri samuel wants to join your group \'better tomorow\'','byiri samuel ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 16:30:45',0),(10053,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','ikibasumba njyewe wants to join your group \'better tomorow\'','ikibasumba njyewe ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 16:30:45',0),(10054,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','sage BYIRINGIRO wants to join your group \'better tomorow\'','sage BYIRINGIRO ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 16:30:45',0),(10055,1008,104,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','kazungu kaboss wants to join your group \'better tomorow\'','kazungu kaboss ashaka kwinjira mu kimina cyawe \'ejo heza\'','pending',NULL,'2025-06-12 16:30:45',0),(10056,1007,103,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','Murekatete Fatuma wants to join your group \'Stand and shine\'','Murekatete Fatuma ashaka kwinjira mu kimina cyawe \'Haguruka urabagirane\'','pending',NULL,'2025-06-12 16:30:45',1),(10059,1008,104,'system','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','byiri samuel has paid their registration fee of 10,000 RWF','byiri samuel yishyuye amafaranga y\'iyandikishe 10,000 RWF','pending',NULL,'2025-06-12 16:49:58',0),(10060,1008,104,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','Murekatete Fatuma submitted a contribution of 15,000 RWF for approval in better tomorow','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kugira ngo wemezwe muri ejo heza','pending',NULL,'2025-06-12 21:34:11',0),(10061,1003,104,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'better tomorow\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'ejo heza\' cyanze.','sent','2025-06-13 14:24:11','2025-06-12 21:35:14',0),(10062,1002,104,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'better tomorow\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'ejo heza\' cyanze.','pending',NULL,'2025-06-12 21:35:22',0),(10063,1013,104,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 15,000 RWF has been approved and recorded.','Umusanzu wawe wa 15,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-12 21:35:51',0),(10064,1001,100,'system','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','umuhire cynthia has paid their registration fee of 1,000 RWF','umuhire cynthia yishyuye amafaranga y\'iyandikishe 1,000 RWF','pending',NULL,'2025-06-12 21:40:52',1),(10065,1013,103,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'Stand and shine\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'Haguruka urabagirane\' cyanze.','pending',NULL,'2025-06-12 21:44:08',0),(10066,1007,103,'system','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Haguruka urabagirane has paid their registration fee of 15,000 RWF','Haguruka urabagirane yishyuye amafaranga y\'iyandikishe 15,000 RWF','pending',NULL,'2025-06-12 21:44:31',1),(10067,1008,104,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','byiri samuel submitted a contribution of 15,000 RWF for approval in better tomorow','byiri samuel yohereje umusanzu wa 15,000 RWF kugira ngo wemezwe muri ejo heza','pending',NULL,'2025-06-13 09:02:24',0),(10068,1012,100,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'Truth\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'Ukuli\' cyanze.','pending',NULL,'2025-06-13 10:40:36',0),(10069,1007,103,'','New Join Request','Icyifuzo Gishya cyo Kwinjira','juju juju has requested to join your group','juju juju yasabye kwinjira mu kimina cyawe','pending',NULL,'2025-06-13 12:12:56',1),(10070,1020,103,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'Stand and shine\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'Haguruka urabagirane\' cyanze.','pending',NULL,'2025-06-13 12:14:10',0),(10072,1008,104,'','New Join Request','Icyifuzo Gishya cyo Kwinjira','kazenga alice has requested to join your group','kazenga alice yasabye kwinjira mu kimina cyawe','pending',NULL,'2025-06-13 12:32:44',0),(10073,1011,104,'system','Join Request Rejected','Icyifuzo cyo Kwinjira Cyanze','Your request to join \'better tomorow\' has been rejected.','Icyifuzo cyawe cyo kwinjira mu \'ejo heza\' cyanze.','pending',NULL,'2025-06-13 12:33:42',0),(10075,1008,104,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','kazenga alice submitted a contribution of 15,000 RWF for approval in better tomorow','kazenga alice yohereje umusanzu wa 15,000 RWF kugira ngo wemezwe muri ejo heza','pending',NULL,'2025-06-13 12:36:20',0),(10076,1022,104,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 15,000 RWF has been approved and recorded.','Umusanzu wawe wa 15,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-13 12:41:54',0),(10077,1013,104,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 15,000 RWF has been approved and recorded.','Umusanzu wawe wa 15,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-13 12:42:08',0),(10078,1012,104,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 15,000 RWF has been approved and recorded.','Umusanzu wawe wa 15,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-13 13:52:56',0),(10079,1001,100,'system','about fines','kubinjyanye na mande','come and we talk about the fines','muzaze tuvuge kubinjyanye namande','pending',NULL,'2025-06-17 14:01:31',1),(10080,1002,100,'system','about fines','kubinjyanye na mande','come and we talk about the fines','muzaze tuvuge kubinjyanye namande','pending',NULL,'2025-06-17 14:01:31',0),(10081,1003,100,'system','about fines','kubinjyanye na mande','come and we talk about the fines','muzaze tuvuge kubinjyanye namande','pending',NULL,'2025-06-17 14:01:31',0),(10082,1007,103,'','New Join Request','Icyifuzo Gishya cyo Kwinjira','Mamadou Diala has requested to join your group','Mamadou Diala yasabye kwinjira mu kimina cyawe','pending',NULL,'2025-06-17 17:01:16',1),(10084,1007,103,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Mamadou Diala has paid their registration fee of 15,000 RWF via mobile_money','Mamadou Diala yishyuye amafaranga y\'iyandikishe 15,000 RWF binyuze muri mobile_money','pending',NULL,'2025-06-17 17:36:24',1),(10085,1023,103,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to Stand and shine! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri Stand and shine! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','pending',NULL,'2025-06-17 17:36:24',0),(10086,1007,103,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','Mamadou Diala submitted a contribution of 26,000 RWF for approval in Stand and shine','Mamadou Diala yohereje umusanzu wa 26,000 RWF kugira ngo wemezwe muri Haguruka urabagirane','pending',NULL,'2025-06-17 17:37:12',1),(10087,1023,103,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 26,000 RWF has been approved and recorded.','Umusanzu wawe wa 26,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-06-17 17:37:51',0),(10088,1001,100,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>New Date:</strong> 2025-06-19<br><strong>New Time:</strong> 19:31<br><strong>New Location:</strong> mpenge<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki Nshya:</strong> 2025-06-19<br><strong>Isaha Nshya:</strong> 19:31<br><strong>Ahantu Hashya:</strong> mpenge<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','pending',NULL,'2025-06-17 19:54:18',0),(10089,1002,100,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>New Date:</strong> 2025-06-19<br><strong>New Time:</strong> 19:31<br><strong>New Location:</strong> mpenge<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki Nshya:</strong> 2025-06-19<br><strong>Isaha Nshya:</strong> 19:31<br><strong>Ahantu Hashya:</strong> mpenge<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','pending',NULL,'2025-06-17 19:54:18',0),(10090,1003,100,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>New Date:</strong> 2025-06-19<br><strong>New Time:</strong> 19:31<br><strong>New Location:</strong> mpenge<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki Nshya:</strong> 2025-06-19<br><strong>Isaha Nshya:</strong> 19:31<br><strong>Ahantu Hashya:</strong> mpenge<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','pending',NULL,'2025-06-17 19:54:18',0),(10091,1001,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>Date:</strong> 2025-06-19<br><strong>Time:</strong> 02:00<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki:</strong> 2025-06-19<br><strong>Isaha:</strong> 02:00<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 19:56:41',0),(10092,1002,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>Date:</strong> 2025-06-19<br><strong>Time:</strong> 02:00<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki:</strong> 2025-06-19<br><strong>Isaha:</strong> 02:00<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 19:56:41',0),(10093,1003,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> Talking about registeration fees...<br><strong>Date:</strong> 2025-06-19<br><strong>Time:</strong> 02:00<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> kuganira kumafarang yo kwiyandikisha...<br><strong>Itariki:</strong> 2025-06-19<br><strong>Isaha:</strong> 02:00<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 19:56:41',0),(10094,1001,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-20 at 12:05','Inama nshya yateganyijwe ku wa 2025-06-20 ku isaha 12:05','pending',NULL,'2025-06-17 20:01:23',0),(10095,1002,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-20 at 12:05','Inama nshya yateganyijwe ku wa 2025-06-20 ku isaha 12:05','pending',NULL,'2025-06-17 20:01:23',0),(10096,1003,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-20 at 12:05','Inama nshya yateganyijwe ku wa 2025-06-20 ku isaha 12:05','sent','2025-06-17 20:01:49','2025-06-17 20:01:23',0),(10097,1001,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> come and we talk about the profit...<br><strong>Date:</strong> 2025-06-20<br><strong>Time:</strong> 12:05<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> muzaze tuvuge kubinjyanye ni nyungu...<br><strong>Itariki:</strong> 2025-06-20<br><strong>Isaha:</strong> 12:05<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 20:04:30',0),(10098,1002,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> come and we talk about the profit...<br><strong>Date:</strong> 2025-06-20<br><strong>Time:</strong> 12:05<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> muzaze tuvuge kubinjyanye ni nyungu...<br><strong>Itariki:</strong> 2025-06-20<br><strong>Isaha:</strong> 12:05<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 20:04:30',0),(10099,1003,100,'','🚫 Meeting Cancelled','🚫 Inama Yahagaritswe','📅 <strong>MEETING CANCELLED</strong><br><br><strong>Meeting:</strong> come and we talk about the profit...<br><strong>Date:</strong> 2025-06-20<br><strong>Time:</strong> 12:05<br><br><strong>Reason:</strong> ntago bikunda<br><br>Please stay tuned for future meeting announcements.','📅 <strong>INAMA YAHAGARITSWE</strong><br><br><strong>Inama:</strong> muzaze tuvuge kubinjyanye ni nyungu...<br><strong>Itariki:</strong> 2025-06-20<br><strong>Isaha:</strong> 12:05<br><br><strong>Impamvu:</strong> ntago bikunda<br><br>Nyamuneka komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 20:04:30',0),(10100,1001,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-21 at 12:10','Inama nshya yateganyijwe ku wa 2025-06-21 ku isaha 12:10','pending',NULL,'2025-06-17 20:05:28',0),(10101,1002,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-21 at 12:10','Inama nshya yateganyijwe ku wa 2025-06-21 ku isaha 12:10','pending',NULL,'2025-06-17 20:05:28',0),(10102,1003,100,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-21 at 12:10','Inama nshya yateganyijwe ku wa 2025-06-21 ku isaha 12:10','sent','2025-06-17 20:24:53','2025-06-17 20:05:28',0),(10103,1001,100,'','✅ Meeting Completed','✅ Inama Yarangiye','📅 <strong>MEETING COMPLETED</strong><br><br><strong>Meeting:</strong> come early we share breakfast...<br><strong>Date:</strong> 2025-06-21<br><strong>Time:</strong> 12:10<br><strong>Status:</strong> Successfully Completed ✅<br><br><strong>Summary:</strong> completed<br><br>Thank you for your participation. Stay tuned for next meeting announcements.','📅 <strong>INAMA YARANGIYE</strong><br><br><strong>Inama:</strong> muze kare dusangire ibya mugitondo...<br><strong>Itariki:</strong> 2025-06-21<br><strong>Isaha:</strong> 12:10<br><strong>Uko Bigenda:</strong> Yarangiye Neza ✅<br><br><strong>Incamake:</strong> completed<br><br>Murakoze kwitabira. Komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 20:07:25',0),(10104,1002,100,'','✅ Meeting Completed','✅ Inama Yarangiye','📅 <strong>MEETING COMPLETED</strong><br><br><strong>Meeting:</strong> come early we share breakfast...<br><strong>Date:</strong> 2025-06-21<br><strong>Time:</strong> 12:10<br><strong>Status:</strong> Successfully Completed ✅<br><br><strong>Summary:</strong> completed<br><br>Thank you for your participation. Stay tuned for next meeting announcements.','📅 <strong>INAMA YARANGIYE</strong><br><br><strong>Inama:</strong> muze kare dusangire ibya mugitondo...<br><strong>Itariki:</strong> 2025-06-21<br><strong>Isaha:</strong> 12:10<br><strong>Uko Bigenda:</strong> Yarangiye Neza ✅<br><br><strong>Incamake:</strong> completed<br><br>Murakoze kwitabira. Komeza ukurikirana amatangazo y\\\'inama zizaza.','pending',NULL,'2025-06-17 20:07:25',0),(10105,1003,100,'','✅ Meeting Completed','✅ Inama Yarangiye','📅 <strong>MEETING COMPLETED</strong><br><br><strong>Meeting:</strong> come early we share breakfast...<br><strong>Date:</strong> 2025-06-21<br><strong>Time:</strong> 12:10<br><strong>Status:</strong> Successfully Completed ✅<br><br><strong>Summary:</strong> completed<br><br>Thank you for your participation. Stay tuned for next meeting announcements.','📅 <strong>INAMA YARANGIYE</strong><br><br><strong>Inama:</strong> muze kare dusangire ibya mugitondo...<br><strong>Itariki:</strong> 2025-06-21<br><strong>Isaha:</strong> 12:10<br><strong>Uko Bigenda:</strong> Yarangiye Neza ✅<br><br><strong>Incamake:</strong> completed<br><br>Murakoze kwitabira. Komeza ukurikirana amatangazo y\\\'inama zizaza.','sent','2025-06-17 20:24:38','2025-06-17 20:07:25',0),(10106,1007,103,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Umuhire Halila has paid their registration fee of 15,000 RWF via mobile_money','Umuhire Halila yishyuye amafaranga y\'iyandikishe 15,000 RWF binyuze muri mobile_money','pending',NULL,'2025-06-17 20:31:52',1),(10107,1004,103,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to Haguruka urabagirane! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri Haguruka urabagirane! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','sent','2025-06-17 20:32:05','2025-06-17 20:31:52',0),(10108,1008,104,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','kazenga alice has paid their registration fee of 10,000 RWF via mobile_money','kazenga alice yishyuye amafaranga y\'iyandikishe 10,000 RWF binyuze muri mobile_money','pending',NULL,'2025-06-17 20:34:53',0),(10109,1022,104,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to better tomorow! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri better tomorow! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','pending',NULL,'2025-06-17 20:34:53',0),(10110,1007,103,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-30 at 02:13','Inama nshya yateganyijwe ku wa 2025-06-30 ku isaha 02:13','pending',NULL,'2025-06-18 08:14:13',1),(10111,1004,103,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-30 at 02:13','Inama nshya yateganyijwe ku wa 2025-06-30 ku isaha 02:13','pending',NULL,'2025-06-18 08:14:13',0),(10112,1021,103,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-30 at 02:13','Inama nshya yateganyijwe ku wa 2025-06-30 ku isaha 02:13','pending',NULL,'2025-06-18 08:14:13',0),(10113,1023,103,'','New Meeting Scheduled','Inama Nshya Yateganyijwe','A new meeting has been scheduled for 2025-06-30 at 02:13','Inama nshya yateganyijwe ku wa 2025-06-30 ku isaha 02:13','pending',NULL,'2025-06-18 08:14:13',0),(10114,1007,103,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> come and we discuss about the loan...<br><strong>New Date:</strong> 2025-06-30<br><strong>New Time:</strong> 02:13<br><strong>New Location:</strong> kivu<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> muze tuganire kunguzanyo...<br><strong>Itariki Nshya:</strong> 2025-06-30<br><strong>Isaha Nshya:</strong> 02:13<br><strong>Ahantu Hashya:</strong> kivu<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','pending',NULL,'2025-06-18 08:14:35',1),(10115,1004,103,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> come and we discuss about the loan...<br><strong>New Date:</strong> 2025-06-30<br><strong>New Time:</strong> 02:13<br><strong>New Location:</strong> kivu<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> muze tuganire kunguzanyo...<br><strong>Itariki Nshya:</strong> 2025-06-30<br><strong>Isaha Nshya:</strong> 02:13<br><strong>Ahantu Hashya:</strong> kivu<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','sent','2025-06-18 08:15:16','2025-06-18 08:14:35',0),(10116,1021,103,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> come and we discuss about the loan...<br><strong>New Date:</strong> 2025-06-30<br><strong>New Time:</strong> 02:13<br><strong>New Location:</strong> kivu<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> muze tuganire kunguzanyo...<br><strong>Itariki Nshya:</strong> 2025-06-30<br><strong>Isaha Nshya:</strong> 02:13<br><strong>Ahantu Hashya:</strong> kivu<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','pending',NULL,'2025-06-18 08:14:35',0),(10117,1023,103,'','📝 Meeting Updated','📝 Inama Yavuguruwe','📅 <strong>MEETING UPDATED</strong><br><br><strong>Meeting:</strong> come and we discuss about the loan...<br><strong>New Date:</strong> 2025-06-30<br><strong>New Time:</strong> 02:13<br><strong>New Location:</strong> kivu<br><br>⚠️ <strong>IMPORTANT:</strong> Meeting details have been changed!<br>Please update your calendar and make note of the new schedule.<br><br>We look forward to seeing you at the updated meeting.','📅 <strong>INAMA YAVUGURUWE</strong><br><br><strong>Inama:</strong> muze tuganire kunguzanyo...<br><strong>Itariki Nshya:</strong> 2025-06-30<br><strong>Isaha Nshya:</strong> 02:13<br><strong>Ahantu Hashya:</strong> kivu<br><br>⚠️ <strong>INGENZI:</strong> Amakuru y\'inama yahindutse!<br>Nyamuneka vugurura kalendari yawe kandi wandike gahunda nshya.<br><br>Turizera kubabona mu nama yavuguruwe.','sent','2025-06-22 12:13:00','2025-06-18 08:14:35',0),(10118,1007,103,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','juju juju has paid their registration fee of 15,000 RWF via mobile_money','juju juju yishyuye amafaranga y\'iyandikishe 15,000 RWF binyuze muri mobile_money','pending',NULL,'2025-06-18 08:20:59',0),(10119,1021,103,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to Haguruka urabagirane! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri Haguruka urabagirane! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','pending',NULL,'2025-06-18 08:20:59',0),(10120,1007,103,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','pending',NULL,'2025-06-22 12:27:08',0),(10121,1004,103,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','pending',NULL,'2025-06-22 12:27:08',0),(10122,1021,103,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','sent','2025-06-22 12:28:50','2025-06-22 12:27:08',0),(10123,1023,103,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','pending',NULL,'2025-06-22 12:27:08',0),(10126,1000,100,'','Test Notification','Ubutumwa bwo Kugerageza','This is a test notification for the payment workflow.','Ubu ni ubutumwa bwo kugerageza bw\'uburyo bwo kwishyura.','pending',NULL,'2025-07-03 13:07:40',0),(10130,1001,100,'','Payment Change Request Approve','Icyifuzo cyo Guhindura Kwishyura Cyemejwe','Your payment information change request for group \'Truth\' has been approved. Notes: thanks','Icyifuzo cyawe cyo guhindura amakuru yo kwishyura ku kimina \'Ukuli\' cyemejwe. Icyitonderwa: thanks','pending',NULL,'2025-07-03 14:06:37',0),(10131,1000,103,'','Payment Information Change Request','Icyifuzo cyo Guhindura Amakuru yo Kwishyura','Group leader Haguruka urabagirane has requested to change payment information for group \'Stand and shine\'. Please review and approve.','Umuyobozi w\'ikimina Haguruka urabagirane yasabye guhindura amakuru yo kwishyura y\'ikimina \'Haguruka urabagirane\'. Nyamuneka suzuma ukemeze.','pending',NULL,'2025-07-03 14:08:19',0),(10132,1007,103,'','Payment Change Request Submitted','Icyifuzo cyo Guhindura Amakuru Cyoherejwe','Your payment information change request for group \'Stand and shine\' has been submitted successfully. You will be notified once an admin reviews your request.','Icyifuzo cyawe cyo guhindura amakuru yo kwishyura y\'ikimina \'Haguruka urabagirane\' cyoherejwe neza. Uzahabwa ubutumwa iyo munyangazi asuzumye icyifuzo cyawe.','pending',NULL,'2025-07-03 14:08:19',0),(10137,1007,103,'','Payment Change Request Approve','Icyifuzo cyo Guhindura Kwishyura Cyemejwe','Your payment information change request for group \'Stand and shine\' has been approved. Notes: thanks','Icyifuzo cyawe cyo guhindura amakuru yo kwishyura ku kimina \'Haguruka urabagirane\' cyemejwe. Icyitonderwa: thanks','pending',NULL,'2025-07-03 14:09:35',0),(10138,1007,103,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','juju juju submitted a contribution of 26,000 RWF for approval in Stand and shine','juju juju yohereje umusanzu wa 26,000 RWF kugira ngo wemezwe muri Haguruka urabagirane','pending',NULL,'2025-07-03 16:21:14',0),(10139,1023,103,'','Loan Reference Request','Icyifuzo cyo Kuba Umushimangira','You have been selected as a reference for a loan of 10,000 RWF. Please review and respond.','Wahiswemo nk\'umushimangira w\'inguzanyo ya 10,000 RWF. Nyamuneka reba hanyuma usubize.','sent','2025-07-03 16:42:48','2025-07-03 16:38:58',0),(10140,1007,103,'system','New Loan Application','Icyifuzo Gishya cy\'Inguzanyo','New loan application of 10,000 RWF from a member in Stand and shine','Icyifuzo gishya cy\'inguzanyo ya 10,000 RWF kuva ku munyamuryango mu Haguruka urabagirane','pending',NULL,'2025-07-03 16:38:58',0),(10141,1007,103,'','New Join Request','Icyifuzo Gishya cyo Kwinjira','solo love has requested to join your group','solo love yasabye kwinjira mu kimina cyawe','pending',NULL,'2025-07-09 11:51:55',0),(10143,1025,105,'system','Group Registration Submitted','Icyifuzo cy\'Ikimina Cyoherejwe','Your group \'let&#039;s love each other\' has been submitted for admin approval. You will be notified once it\'s reviewed.','Ikimina cyawe \'Dupendane\' cyoherejwe kugira ngo gisuzumwe n\'umuyobozi mukuru. Uzamenyeshwa iyo gisuzumwe.','pending',NULL,'2025-07-09 12:03:29',0),(10144,1000,105,'system','New Group Registration','Ikimina Gishya Cyanditswe','New group \'let&#039;s love each other\' registered by Dupendane requires approval.','Ikimina gishya \'Dupendane\' cyanditswe na Dupendane gikeneye kwemezwa.','pending',NULL,'2025-07-09 12:03:29',0),(10146,1001,100,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','kazungu kaboss submitted a contribution of 10,000 RWF for approval in Truth','kazungu kaboss yohereje umusanzu wa 10,000 RWF kugira ngo wemezwe muri Ukuli','pending',NULL,'2025-07-09 12:40:43',0),(10147,1003,100,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 10,000 RWF has been approved and recorded.','Umusanzu wawe wa 10,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-07-09 15:05:49',0),(10148,1021,103,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 26,000 RWF has been approved and recorded.','Umusanzu wawe wa 26,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-07-09 15:07:21',0),(10149,1008,104,'','Meeting Scheduled','Inama Yateguwe','Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','pending',NULL,'2025-07-09 15:37:49',1),(10150,1013,104,'','Meeting Scheduled','Inama Yateguwe','Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','sent','2025-07-09 16:00:01','2025-07-09 15:37:49',0),(10151,1012,104,'','Meeting Scheduled','Inama Yateguwe','Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','pending',NULL,'2025-07-09 15:37:49',0),(10152,1022,104,'','Meeting Scheduled','Inama Yateguwe','Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','pending',NULL,'2025-07-09 15:37:49',0),(10153,1013,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:23:51',0),(10154,1012,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:23:51',0),(10155,1022,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:23:51',0),(10156,1013,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:24:41',0),(10157,1012,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:24:41',0),(10158,1022,104,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader ejo heza has recorded a contribution of 15,000 RWF','Umuyobozi w\'ikimina ejo heza yanditse umusanzu wa 15,000 RWF','pending',NULL,'2025-07-09 16:24:41',0),(10159,1000,104,'','Payment Information Change Request','Icyifuzo cyo Guhindura Amakuru yo Kwishyura','Group leader ejo heza has requested to change payment information for group \'better tomorow\'. Please review and approve.','Umuyobozi w\'ikimina ejo heza yasabye guhindura amakuru yo kwishyura y\'ikimina \'ejo heza\'. Nyamuneka suzuma ukemeze.','pending',NULL,'2025-07-10 13:33:54',0),(10160,1008,104,'','Payment Change Request Submitted','Icyifuzo cyo Guhindura Amakuru Cyoherejwe','Your payment information change request for group \'better tomorow\' has been submitted successfully. You will be notified once an admin reviews your request.','Icyifuzo cyawe cyo guhindura amakuru yo kwishyura y\'ikimina \'ejo heza\' cyoherejwe neza. Uzahabwa ubutumwa iyo munyangazi asuzumye icyifuzo cyawe.','pending',NULL,'2025-07-10 13:33:54',0),(10161,1008,104,'','Payment Change Request Approve','Icyifuzo cyo Guhindura Kwishyura Cyemejwe','Your payment information change request for group \'better tomorow\' has been approved. Notes: twemeje','Icyifuzo cyawe cyo guhindura amakuru yo kwishyura ku kimina \'ejo heza\' cyemejwe. Icyitonderwa: twemeje','pending',NULL,'2025-07-10 13:36:55',0),(10162,1025,105,'system','New Join Request','Icyifuzo Gishya cyo Kwinjira','Japhet wants to join your group \'let&#039;s love each other\'','Japhet ashaka kwinjira mu kimina cyawe \'Dupendane\'','pending',NULL,'2025-07-10 14:40:46',0),(10164,1025,105,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Japhet has paid their registration fee of 5,000 RWF via mobile_money','Japhet yishyuye amafaranga y\'iyandikishe 5,000 RWF binyuze muri mobile_money','pending',NULL,'2025-07-10 15:03:02',0),(10165,1026,105,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to let&#039;s love each other! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri let&#039;s love each other! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','sent','2025-07-10 15:26:46','2025-07-10 15:03:02',0),(10166,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:51:01',0),(10167,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:51:01',0),(10168,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:51:01',0),(10169,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:29',0),(10170,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:29',0),(10171,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:29',0),(10172,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:34',0),(10173,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:34',0),(10174,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:52:34',0),(10175,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:53:53',0),(10176,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:53:53',0),(10177,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:53:53',0),(10178,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:04',0),(10179,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:04',0),(10180,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:04',0),(10181,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:28',0),(10182,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:28',0),(10183,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 16:57:28',0),(10184,1008,104,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','Murekatete Fatuma submitted a contribution of 15,000 RWF for approval in better tomorow','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kugira ngo wemezwe muri ejo heza','pending',NULL,'2025-07-10 17:13:01',0),(10185,1008,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 17:13:01',0),(10186,1012,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 17:13:01',0),(10187,1022,104,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','Murekatete Fatuma has submitted a contribution of 15,000 RWF to better tomorow (pending approval)','Murekatete Fatuma yohereje umusanzu wa 15,000 RWF kuri ejo heza (utegereje kwemezwa)','pending',NULL,'2025-07-10 17:13:01',0),(10188,1008,104,'','Contribution Approved','Umusanzu Wemewe','Murekatete Fatuma\'s contribution of 15,000 RWF has been approved and recorded in better tomorow','Umusanzu wa Murekatete Fatuma wa 15,000 RWF wemewe kandi wanditswe mu ejo heza','pending',NULL,'2025-07-10 17:14:37',0),(10189,1012,104,'','Contribution Approved','Umusanzu Wemewe','Murekatete Fatuma\'s contribution of 15,000 RWF has been approved and recorded in better tomorow','Umusanzu wa Murekatete Fatuma wa 15,000 RWF wemewe kandi wanditswe mu ejo heza','pending',NULL,'2025-07-10 17:14:37',0),(10190,1022,104,'','Contribution Approved','Umusanzu Wemewe','Murekatete Fatuma\'s contribution of 15,000 RWF has been approved and recorded in better tomorow','Umusanzu wa Murekatete Fatuma wa 15,000 RWF wemewe kandi wanditswe mu ejo heza','pending',NULL,'2025-07-10 17:14:37',0),(10191,1013,104,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 15,000 RWF has been approved and recorded.','Umusanzu wawe wa 15,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-07-10 17:14:37',0),(10192,1001,100,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','sage BYIRINGIRO has paid their registration fee of 1,000 RWF via mobile_money','sage BYIRINGIRO yishyuye amafaranga y\'iyandikishe 1,000 RWF binyuze muri mobile_money','pending',NULL,'2025-07-10 17:24:14',0),(10193,1002,100,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to Truth! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri Truth! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','pending',NULL,'2025-07-10 17:24:14',0),(10194,1001,100,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','sage BYIRINGIRO submitted a contribution of 10,000 RWF for approval in Truth','sage BYIRINGIRO yohereje umusanzu wa 10,000 RWF kugira ngo wemezwe muri Ukuli','pending',NULL,'2025-07-10 17:34:04',0),(10195,1001,100,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','sage BYIRINGIRO has submitted a contribution of 10,000 RWF to Truth (pending approval)','sage BYIRINGIRO yohereje umusanzu wa 10,000 RWF kuri Ukuli (utegereje kwemezwa)','pending',NULL,'2025-07-10 17:34:04',0),(10196,1003,100,'','New Contribution Submitted','Umusanzu Mushya Woherejwe','sage BYIRINGIRO has submitted a contribution of 10,000 RWF to Truth (pending approval)','sage BYIRINGIRO yohereje umusanzu wa 10,000 RWF kuri Ukuli (utegereje kwemezwa)','sent','2025-07-14 17:31:27','2025-07-10 17:34:04',0),(10197,1001,100,'','Contribution Approved','Umusanzu Wemewe','sage BYIRINGIRO\'s contribution of 10,000 RWF has been approved and recorded in Truth','Umusanzu wa sage BYIRINGIRO wa 10,000 RWF wemewe kandi wanditswe mu Ukuli','pending',NULL,'2025-07-10 17:35:02',0),(10198,1003,100,'','Contribution Approved','Umusanzu Wemewe','sage BYIRINGIRO\'s contribution of 10,000 RWF has been approved and recorded in Truth','Umusanzu wa sage BYIRINGIRO wa 10,000 RWF wemewe kandi wanditswe mu Ukuli','sent','2025-07-10 17:36:18','2025-07-10 17:35:02',0),(10199,1002,100,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 10,000 RWF has been approved and recorded.','Umusanzu wawe wa 10,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-07-10 17:35:02',0),(10200,1003,100,'','Loan Payment Reminder','Iwibutso ryo Kwishyura Inguzanyo','This is a reminder about your outstanding loan payment. Please contact the group leader if you need assistance.','Iki ni iwibutso ku kwishyura inguzanyo yawe isigaye. Nyamuneka vugana n\'umuyobozi w\'ikimina niba ukeneye ubufasha.','pending',NULL,'2025-07-14 13:00:43',0),(10201,1003,100,'','Loan Payment Reminder','Iwibutso ryo Kwishyura Inguzanyo','This is a reminder about your outstanding loan payment. Please contact the group leader if you need assistance.','Iki ni iwibutso ku kwishyura inguzanyo yawe isigaye. Nyamuneka vugana n\'umuyobozi w\'ikimina niba ukeneye ubufasha.','pending',NULL,'2025-07-14 13:01:12',0),(10202,1003,100,'','Monthly Profit Payment Reminder','Iwibutso ryo Kwishyura Inyungu za Buri Kwezi','This is a reminder about your monthly loan profit payment. Please submit your payment as soon as possible.','Iki ni iwibutso ku kwishyura inyungu z\'inguzanyo za buri kwezi. Nyamuneka ohereza kwishyura kwawe vuba bishoboka.','sent','2025-07-14 13:01:56','2025-07-14 13:01:23',0),(10203,1001,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','pending',NULL,'2025-07-14 18:00:41',0),(10204,1002,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','pending',NULL,'2025-07-14 18:00:41',0),(10205,1003,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','sent','2025-07-20 09:12:59','2025-07-14 18:00:41',0),(10206,1001,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','pending',NULL,'2025-07-14 18:00:55',0),(10207,1002,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','pending',NULL,'2025-07-14 18:00:55',0),(10208,1003,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','pending',NULL,'2025-07-14 18:00:55',0),(10209,1001,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','pending',NULL,'2025-07-14 18:09:13',0),(10210,1002,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','pending',NULL,'2025-07-14 18:09:13',0),(10211,1003,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','sent','2025-07-14 18:16:04','2025-07-14 18:09:13',0),(10212,1001,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','pending',NULL,'2025-07-14 18:09:33',0),(10213,1002,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','pending',NULL,'2025-07-14 18:09:33',0),(10214,1003,100,'','Meeting Reminder','Urwibutso rw\'Inama','Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','sent','2025-07-14 18:15:33','2025-07-14 18:09:33',0),(10215,1003,100,'','Loan Payment Reminder','Urwibutso rwo Kwishyura Inguzanyo','Loan payment of RWF 60,000 is due on December 9, 2025','Kwishyura inguzanyo ya RWF 60,000 bigomba ku wa 9/12/2025','pending',NULL,'2025-07-23 15:40:00',0),(10216,1003,100,'','Loan Payment Reminder','Urwibutso rwo Kwishyura Inguzanyo','Loan payment of RWF 60,000 is due on December 9, 2025','Kwishyura inguzanyo ya RWF 60,000 bigomba ku wa 9/12/2025','pending',NULL,'2025-07-23 16:05:51',0),(10217,1001,100,'','Contribution Reminder','Urwibutso rw\'Umusanzu','Friendly reminder to make your contribution of RWF 10,000 to Truth.','Urwibutso rwo gutanga umusanzu wawe wa RWF 10,000 muri Ukuli.','pending',NULL,'2025-07-23 16:14:13',0),(10218,1002,100,'','Contribution Reminder','Urwibutso rw\'Umusanzu','Friendly reminder to make your contribution of RWF 10,000 to Truth.','Urwibutso rwo gutanga umusanzu wawe wa RWF 10,000 muri Ukuli.','pending',NULL,'2025-07-23 16:14:43',0),(10219,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 07:52:27',0),(10220,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 07:53:06',0),(10221,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:21:43',0),(10222,1002,100,'','Contribution Reminder','Contribution Reminder','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','pending',NULL,'2025-07-25 08:21:57',0),(10223,1003,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:22:01',0),(10224,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:22:49',0),(10225,1002,100,'','Contribution Reminder','Contribution Reminder','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','pending',NULL,'2025-07-25 08:22:52',0),(10226,1003,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:22:56',0),(10227,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:24:02',0),(10228,1002,100,'','Contribution Reminder','Contribution Reminder','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','pending',NULL,'2025-07-25 08:24:05',0),(10229,1003,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:24:09',0),(10230,1001,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-25 08:24:35',0),(10231,1001,100,'','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','pending',NULL,'2025-07-25 08:26:21',0),(10232,1002,100,'','Loan Payment Reminder','Loan Payment Reminder','Reminder: You have outstanding loan payments. Please check your loan status and make payments.','Reminder: You have outstanding loan payments. Please check your loan status and make payments.','pending',NULL,'2025-07-25 08:26:26',0),(10233,1003,100,'','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','pending',NULL,'2025-07-25 08:26:30',0),(10234,1001,100,'','Urwibutso rwo Kwishyura Ihazabu','Urwibutso rwo Kwishyura Ihazabu','Urwibutso: Ufite ihazabu zitarishyurwa. Nyamuneka wishyure ihazabu zawe.','Urwibutso: Ufite ihazabu zitarishyurwa. Nyamuneka wishyure ihazabu zawe.','pending',NULL,'2025-07-25 08:27:20',0),(10235,1002,100,'','Fine Payment Reminder','Fine Payment Reminder','Reminder: You have pending fine payments. Please settle your fines.','Reminder: You have pending fine payments. Please settle your fines.','pending',NULL,'2025-07-25 08:27:24',0),(10236,1003,100,'','Urwibutso rwo Kwishyura Ihazabu','Urwibutso rwo Kwishyura Ihazabu','Urwibutso: Ufite ihazabu zitarishyurwa. Nyamuneka wishyure ihazabu zawe.','Urwibutso: Ufite ihazabu zitarishyurwa. Nyamuneka wishyure ihazabu zawe.','pending',NULL,'2025-07-25 08:27:28',0),(10237,1001,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-25 08:35:26',0),(10238,1002,100,'','Meeting Reminder','Meeting Reminder','You have an upcoming meeting. Please confirm your attendance.','You have an upcoming meeting. Please confirm your attendance.','pending',NULL,'2025-07-25 08:35:30',0),(10239,1003,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-25 08:35:34',0),(10240,1001,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-25 08:36:29',0),(10241,1002,100,'','Meeting Reminder','Meeting Reminder','You have an upcoming meeting. Please confirm your attendance.','You have an upcoming meeting. Please confirm your attendance.','pending',NULL,'2025-07-25 08:36:33',0),(10242,1003,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-25 08:36:37',0),(10243,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:53:12',0),(10244,1002,100,'','Contribution Reminder','Contribution Reminder','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','pending',NULL,'2025-07-25 08:53:16',0),(10245,1003,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:53:20',0),(10246,1001,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:54:57',0),(10247,1002,100,'','Contribution Reminder','Contribution Reminder','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','Reminder: Your contribution of RWF 10000.00 is due. Please submit your payment.','pending',NULL,'2025-07-25 08:55:01',0),(10248,1003,100,'','Urwibutso rw\'Umusanzu','Urwibutso rw\'Umusanzu','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','Urwibutso: Umusanzu wawe wa RWF 10000.00 ugomba kwishyurwa. Nyamuneka ohereze amafaranga yawe.','pending',NULL,'2025-07-25 08:55:05',0),(10249,1003,100,'','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','sent','2025-07-25 09:20:27','2025-07-25 08:55:36',0),(10250,1025,105,'','New Join Request','Icyifuzo Gishya cyo Kwinjira','Uwase allier Carine has requested to join your group','Uwase allier Carine yasabye kwinjira mu kimina cyawe','pending',NULL,'2025-07-25 10:40:32',0),(10252,1002,100,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader umuhire cynthia has recorded a contribution of 10,000 RWF','Umuyobozi w\'ikimina umuhire cynthia yanditse umusanzu wa 10,000 RWF','pending',NULL,'2025-07-25 11:21:27',0),(10253,1003,100,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader umuhire cynthia has recorded a contribution of 10,000 RWF','Umuyobozi w\'ikimina umuhire cynthia yanditse umusanzu wa 10,000 RWF','pending',NULL,'2025-07-25 11:21:27',0),(10254,1001,100,'','Excuse Decision','Excuse Decision','Your excuse has been approved.','Your excuse has been approved.','pending',NULL,'2025-07-25 12:37:00',0),(10255,1001,100,'','Excuse Decision','Excuse Decision','Your excuse has been approved.','Your excuse has been approved.','pending',NULL,'2025-07-25 12:37:05',0),(10256,1001,100,'','Excuse Decision','Excuse Decision','Your excuse has been approved.','Your excuse has been approved.','pending',NULL,'2025-07-25 12:37:09',0),(10257,1001,100,'','Excuse Decision','Excuse Decision','Your excuse has been approved. Notes: ok','Your excuse has been approved. Notes: ok','pending',NULL,'2025-07-25 12:37:15',0),(10258,1001,100,'','Excuse Decision','Excuse Decision','Your excuse has been approved. Notes: yes','Your excuse has been approved. Notes: yes','pending',NULL,'2025-07-25 12:40:55',0),(10259,1026,105,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader Dupendane has recorded a contribution of 12,000 RWF','Umuyobozi w\'ikimina Dupendane yanditse umusanzu wa 12,000 RWF','pending',NULL,'2025-07-25 13:14:57',0),(10260,1027,105,'','Leader Contribution Recorded','Umusanzu w\'Umuyobozi Wanditswe','Group leader Dupendane has recorded a contribution of 12,000 RWF','Umuyobozi w\'ikimina Dupendane yanditse umusanzu wa 12,000 RWF','pending',NULL,'2025-07-25 13:14:57',0),(10261,1008,104,'','Loan Guarantor Request','Icyifuzo cyo Kuba Umwishingizi','Murekatete Fatuma has requested you to be a guarantor for a loan of 15,000 RWF. Please review and respond.','Murekatete Fatuma yakusabye kuba umwishingizi w\'inguzanyo ya 15,000 RWF. Nyamuneka reba hanyuma usubize.','pending',NULL,'2025-07-25 18:27:06',0),(10262,1008,104,'','Loan Reference Request','Icyifuzo cyo Kuba Umushimangira','Murekatete Fatuma has selected you as a reference for a loan of 15,000 RWF. Please review and respond.','Murekatete Fatuma yakuhisemo nk\'umushimangira w\'inguzanyo ya 15,000 RWF. Nyamuneka reba hanyuma usubize.','pending',NULL,'2025-07-25 18:27:08',0),(10263,1008,104,'system','New Loan Application','Icyifuzo Gishya cy\'Inguzanyo','New loan application of 15,000 RWF from a member in better tomorow','Icyifuzo gishya cy\'inguzanyo ya 15,000 RWF kuva ku munyamuryango mu ejo heza','pending',NULL,'2025-07-25 18:27:10',0),(10264,1028,106,'system','Group Registration Submitted','Icyifuzo cy\'Ikimina Cyoherejwe','Your group \'Igiceri Program\' has been submitted for admin approval. You will be notified once it\'s reviewed.','Ikimina cyawe \'Coin Program\' cyoherejwe kugira ngo gisuzumwe n\'umuyobozi mukuru. Uzamenyeshwa iyo gisuzumwe.','pending',NULL,'2025-07-26 17:05:51',0),(10265,1000,106,'system','New Group Registration','Ikimina Gishya Cyanditswe','New group \'Igiceri Program\' registered by Umuhire Nuswayiba requires approval.','Ikimina gishya \'Coin Program\' cyanditswe na Umuhire Nuswayiba gikeneye kwemezwa.','pending',NULL,'2025-07-26 17:05:51',0),(10267,1001,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','pending',NULL,'2025-07-27 06:59:35',0),(10268,1002,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','pending',NULL,'2025-07-27 06:59:35',0),(10269,1003,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','pending',NULL,'2025-07-27 06:59:35',0),(10270,1001,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 28, 2025 at 8:00 AM','Inama nshya yateguwe ya Ukuli ku wa 28/07/2025 saa 08:00','pending',NULL,'2025-07-27 06:59:49',0),(10271,1002,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 28, 2025 at 8:00 AM','Inama nshya yateguwe ya Ukuli ku wa 28/07/2025 saa 08:00','sent','2025-07-27 07:07:31','2025-07-27 06:59:49',0),(10272,1003,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 28, 2025 at 8:00 AM','Inama nshya yateguwe ya Ukuli ku wa 28/07/2025 saa 08:00','pending',NULL,'2025-07-27 06:59:49',0),(10273,1001,100,'system','Meeting Absence Excuse','Impamvu yo Kutaza mu Nama','kazungu kaboss will not attend the meeting on July 28, 2025. Reason: ndarwaye','kazungu kaboss ntazaza mu nama yo ku wa 28/07/2025. Impamvu: ndarwaye','pending',NULL,'2025-07-27 07:00:53',0),(10274,1025,105,'','Registration Fee Paid','Amafaranga y\'Iyandikishe Yishyuwe','Uwase allier Carine has paid their registration fee of 5,000 RWF via mobile_money','Uwase allier Carine yishyuye amafaranga y\'iyandikishe 5,000 RWF binyuze muri mobile_money','pending',NULL,'2025-07-27 08:59:39',0),(10275,1027,105,'system','Welcome to Your Group!','Murakaza Neza mu Kimina Cyanyu!','Welcome to love each other! Your registration fee has been paid. You can now access all group features.','Murakaza neza muri love each other! Amafaranga y\'iyandikishe yawe yishyuwe. Ubu ushobora gukoresha ibikoresho byose by\'ikimina.','pending',NULL,'2025-07-27 08:59:39',0),(10276,1001,100,'','Meeting Response Reminder','Kwibutsa Gusubiza Inama','Please respond to the meeting invitation for . Your response is required.','Nyamuneka subiza ubwiyitabiriye inama yo ku . Igisubizo cyawe gisabwa.','pending',NULL,'2025-07-27 14:30:51',0),(10277,1001,100,'','Loan Guarantor Request','Icyifuzo cyo Kuba Umwishingizi','sage BYIRINGIRO has requested you to be a guarantor for a loan of 70,000 RWF. Please review and respond.','sage BYIRINGIRO yakusabye kuba umwishingizi w\'inguzanyo ya 70,000 RWF. Nyamuneka reba hanyuma usubize.','pending',NULL,'2025-07-27 15:35:36',0),(10278,1003,100,'','Loan Reference Request','Icyifuzo cyo Kuba Umushimangira','sage BYIRINGIRO has selected you as a reference for a loan of 70,000 RWF. Please review and respond.','sage BYIRINGIRO yakuhisemo nk\'umushimangira w\'inguzanyo ya 70,000 RWF. Nyamuneka reba hanyuma usubize.','pending',NULL,'2025-07-27 15:36:04',0),(10279,1001,100,'system','New Loan Application','Icyifuzo Gishya cy\'Inguzanyo','New loan application of 70,000 RWF from a member in Truth','Icyifuzo gishya cy\'inguzanyo ya 70,000 RWF kuva ku munyamuryango mu Ukuli','pending',NULL,'2025-07-27 15:36:24',0),(10280,1002,NULL,'','Reference Approved','Reference Approved','Your loan reference has been approved by kazungu kaboss','Your loan reference has been approved by kazungu kaboss','pending',NULL,'2025-07-27 16:02:39',0),(10281,1002,100,'','Loan Approved','Inguzanyo Yemewe','Your loan request of 70,000 RWF has been approved.','Icyifuzo cyawe cy\'inguzanyo ya 70,000 RWF cyemewe.','pending',NULL,'2025-07-27 16:59:00',0),(10282,1001,100,'','Group Loan Approved','Inguzanyo y\'Ikimina Yemewe','A loan of 70,000 RWF has been approved for sage BYIRINGIRO in your group.','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO mu kimina cyawe.','pending',NULL,'2025-07-27 16:59:00',0),(10283,1003,100,'','Group Loan Approved','Inguzanyo y\'Ikimina Yemewe','A loan of 70,000 RWF has been approved for sage BYIRINGIRO in your group.','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO mu kimina cyawe.','pending',NULL,'2025-07-27 16:59:00',0),(10284,1002,100,'','Loan Approved','Inguzanyo Yemewe','Your loan request of 70,000 RWF has been approved.','Icyifuzo cyawe cy\'inguzanyo ya 70,000 RWF cyemewe.','pending',NULL,'2025-07-27 17:07:57',0),(10285,1001,100,'','Group Loan Approved','Inguzanyo y\'Ikimina Yemewe','A loan of 70,000 RWF has been approved for sage BYIRINGIRO in your group.','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO mu kimina cyawe.','pending',NULL,'2025-07-27 17:07:57',0),(10286,1003,100,'','Group Loan Approved','Inguzanyo y\'Ikimina Yemewe','A loan of 70,000 RWF has been approved for sage BYIRINGIRO in your group.','Inguzanyo ya 70,000 RWF yemewe kuri sage BYIRINGIRO mu kimina cyawe.','pending',NULL,'2025-07-27 17:07:57',0),(10287,1001,100,'system','New Loan Payment Submission','Kwishyura Inguzanyo nshya','sage BYIRINGIRO submitted a kwishyura inyungu of 3,500 RWF for approval in Truth','sage BYIRINGIRO yohereje kwishyura inyungu ya 3,500 RWF kugira ngo yemezwe muri Ukuli','pending',NULL,'2025-07-27 17:48:10',0),(10288,1002,100,'system','Loan Payment Approved','Kwishyura Inguzanyo Byemewe','Your loan payment of 3,500 RWF has been approved and recorded.','Kwishyura inguzanyo yawe kwa 3,500 RWF byemewe kandi byanditswe.','pending',NULL,'2025-07-27 17:57:11',0),(10289,1002,100,'','Loan Disbursed','Inguzanyo Yatanzwe','Your loan of 70,000 RWF has been disbursed.','Inguzanyo yawe ya 70,000 RWF yatanzwe.','pending',NULL,'2025-07-27 17:57:49',0),(10290,1001,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-27 18:17:19',0),(10291,1002,100,'','Meeting Reminder','Meeting Reminder','You have an upcoming meeting. Please confirm your attendance.','You have an upcoming meeting. Please confirm your attendance.','pending',NULL,'2025-07-27 18:17:24',0),(10292,1003,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-27 18:17:27',0),(10293,1003,100,'','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso rwo Kwishyura Inguzanyo','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','Urwibutso: Ufite inguzanyo zisigaye. Nyamuneka reba uko inguzanyo zawe zimeze hanyuma wishyure.','pending',NULL,'2025-07-27 18:51:28',0),(10294,1001,100,'system','New Contribution Submission','Umusanzu Mushya Woherejwe','kazungu kaboss submitted a contribution of 10,000 RWF for approval in Truth','kazungu kaboss yohereje umusanzu wa 10,000 RWF kugira ngo wemezwe muri Ukuli','pending',NULL,'2025-07-28 23:11:16',0),(10295,1003,100,'system','Contribution Approved','Umusanzu Wemewe','Your contribution of 10,000 RWF has been approved and recorded.','Umusanzu wawe wa 10,000 RWF wemewe kandi wanditswe.','pending',NULL,'2025-07-28 23:11:50',0),(10296,1001,100,'system','New Loan Payment Submission','Kwishyura Inguzanyo nshya','kazungu kaboss submitted a profit payment of 3,000 RWF for approval in Truth','kazungu kaboss yohereje profit payment ya 3,000 RWF kugira ngo yemezwe muri Ukuli','pending',NULL,'2025-07-29 07:14:30',0),(10297,1003,100,'system','Loan Payment Approved','Kwishyura Inguzanyo Byemewe','Your loan payment of 3,000 RWF has been approved and recorded.','Kwishyura inguzanyo yawe kwa 3,000 RWF byemewe kandi byanditswe.','pending',NULL,'2025-07-29 07:15:09',0),(10298,1001,100,'','Member Payment Activity','Igikorwa cy\'Umunyamuryango','kazungu kaboss made a profit payment of 3,000 RWF','kazungu kaboss yakoze kwishyura inyungu kwa 3,000 RWF','pending',NULL,'2025-07-29 07:15:13',0),(10299,1002,100,'','Member Payment Activity','Igikorwa cy\'Umunyamuryango','kazungu kaboss made a profit payment of 3,000 RWF','kazungu kaboss yakoze kwishyura inyungu kwa 3,000 RWF','pending',NULL,'2025-07-29 07:15:13',0),(10300,1001,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','pending',NULL,'2025-07-29 07:20:42',0),(10301,1002,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','pending',NULL,'2025-07-29 07:20:42',0),(10302,1003,100,'','Meeting Scheduled','Inama Yateguwe','Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','pending',NULL,'2025-07-29 07:20:42',0),(10303,1001,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 30, 2025 at 10:19 PM','Inama nshya yateguwe ya Ukuli ku wa 30/07/2025 saa 22:19','pending',NULL,'2025-07-29 07:20:57',0),(10304,1002,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 30, 2025 at 10:19 PM','Inama nshya yateguwe ya Ukuli ku wa 30/07/2025 saa 22:19','pending',NULL,'2025-07-29 07:20:57',0),(10305,1003,100,'','New Meeting Scheduled','Inama Nshya Yateguwe','A new meeting has been scheduled for Truth on July 30, 2025 at 10:19 PM','Inama nshya yateguwe ya Ukuli ku wa 30/07/2025 saa 22:19','pending',NULL,'2025-07-29 07:20:57',0),(10306,1001,100,'system','Meeting Absence Excuse','Impamvu yo Kutaza mu Nama','sage BYIRINGIRO will not attend the meeting on July 30, 2025. Reason: i am sick','sage BYIRINGIRO ntazaza mu nama yo ku wa 30/07/2025. Impamvu: i am sick','pending',NULL,'2025-07-29 07:22:32',0),(10307,1001,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-29 07:23:46',0),(10308,1002,100,'','Meeting Reminder','Meeting Reminder','You have an upcoming meeting. Please confirm your attendance.','You have an upcoming meeting. Please confirm your attendance.','pending',NULL,'2025-07-29 07:23:50',0),(10309,1003,100,'','Urwibutso rw\'Inama','Urwibutso rw\'Inama','Ufite inama izaza. Nyamuneka emeza ko uzaza.','Ufite inama izaza. Nyamuneka emeza ko uzaza.','pending',NULL,'2025-07-29 07:23:53',0);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_token` (`user_id`),
  UNIQUE KEY `unique_token` (`token`),
  KEY `idx_token` (`token`),
  KEY `idx_expires_at` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES (11,1001,'6b57233cf09c5cdb5a7c262bf2a8ed8c4e25a41310ec97f4a3b45cf6694bdb97','2025-07-10 20:16:14','2025-07-10 17:16:14');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `used` tinyint(1) DEFAULT 0,
  `used_at` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_token` (`token`),
  KEY `idx_expires` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=1000 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_info_change_requests`
--

DROP TABLE IF EXISTS `payment_info_change_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payment_info_change_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ikimina_id` int(11) NOT NULL,
  `requested_by` int(11) NOT NULL,
  `request_type` enum('bank_info','mobile_money','both') NOT NULL,
  `current_bank_name` varchar(100) DEFAULT NULL,
  `current_bank_account_number` varchar(50) DEFAULT NULL,
  `current_bank_account_name` varchar(100) DEFAULT NULL,
  `current_mobile_money_provider` enum('mtn','airtel','both') DEFAULT NULL,
  `current_mobile_money_number` varchar(20) DEFAULT NULL,
  `current_mobile_money_name` varchar(100) DEFAULT NULL,
  `current_payment_instructions_en` text DEFAULT NULL,
  `current_payment_instructions_rw` text DEFAULT NULL,
  `new_bank_name` varchar(100) DEFAULT NULL,
  `new_bank_account_number` varchar(50) DEFAULT NULL,
  `new_bank_account_name` varchar(100) DEFAULT NULL,
  `new_mobile_money_provider` enum('mtn','airtel','both') DEFAULT NULL,
  `new_mobile_money_number` varchar(20) DEFAULT NULL,
  `new_mobile_money_name` varchar(100) DEFAULT NULL,
  `new_payment_instructions_en` text DEFAULT NULL,
  `new_payment_instructions_rw` text DEFAULT NULL,
  `reason_for_change` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `requested_by` (`requested_by`),
  KEY `reviewed_by` (`reviewed_by`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_info_change_requests`
--

LOCK TABLES `payment_info_change_requests` WRITE;
/*!40000 ALTER TABLE `payment_info_change_requests` DISABLE KEYS */;
INSERT INTO `payment_info_change_requests` VALUES (3,100,1001,'bank_info','Old Bank','OLD123','Old Account','mtn','0781234567','Old Mobile','Old instructions EN','Old instructions RW','New Bank','NEW456','New Account','airtel','0731234567','New Mobile','New instructions EN','New instructions RW','Testing database insertion','approved','2025-07-03 14:03:35','2025-07-03 14:06:37',1000,'thanks'),(4,103,1007,'both',NULL,NULL,NULL,NULL,NULL,NULL,'Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w\'ikimina kugira ngo ubone amabwiriza yo kwishyura.','BK','55667548965','Haguruka','both','0784567324','Haguruka urabagirane','Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w&#039;ikimina kugira ngo ubone amabwiriza yo kwishyura.','For better performance','approved','2025-07-03 14:08:19','2025-07-03 14:09:35',1000,'thanks'),(5,104,1008,'both',NULL,NULL,NULL,NULL,NULL,NULL,'Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w\'ikimina kugira ngo ubone amabwiriza yo kwishyura.','BK','789456123078','Ejo heza group','both','0784587563','Umuhire','Please contact the group leader for payment instructions.','Nyamuneka hamagara umuyobozi w&#039;ikimina kugira ngo ubone amabwiriza yo kwishyura.','uburyo bwo kwirinda','approved','2025-07-10 13:33:54','2025-07-10 13:36:55',1000,'twemeje'),(6,106,1028,'both',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Sacco Bank','4007100739262','Igiceri Program','both','0788556650','Umuhire Nuswayiba',NULL,NULL,'Initial group registration','pending','2025-07-27 13:04:17',NULL,NULL,NULL);
/*!40000 ALTER TABLE `payment_info_change_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payouts`
--

DROP TABLE IF EXISTS `payouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payouts` (
  `id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payout_type` enum('cycle_end','emergency','loan_disbursement','other') NOT NULL,
  `payout_date` date NOT NULL,
  `description_en` text DEFAULT NULL,
  `description_rw` text DEFAULT NULL,
  `recorded_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `member_id` (`member_id`),
  KEY `recorded_by` (`recorded_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payouts`
--

LOCK TABLES `payouts` WRITE;
/*!40000 ALTER TABLE `payouts` DISABLE KEYS */;
/*!40000 ALTER TABLE `payouts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pending_contributions`
--

DROP TABLE IF EXISTS `pending_contributions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pending_contributions` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `contribution_date` date NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT 'cash',
  `reference_number` varchar(50) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `proof_image` varchar(255) DEFAULT NULL,
  `submitted_by` int(11) NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `approved_contribution_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `status` (`status`),
  KEY `contribution_date` (`contribution_date`),
  KEY `pending_contributions_ibfk_3` (`submitted_by`),
  KEY `pending_contributions_ibfk_4` (`reviewed_by`),
  KEY `pending_contributions_ibfk_5` (`approved_contribution_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pending_contributions`
--

LOCK TABLES `pending_contributions` WRITE;
/*!40000 ALTER TABLE `pending_contributions` DISABLE KEYS */;
INSERT INTO `pending_contributions` VALUES (1000,1000,100,10000.00,'2025-06-12','mobile_money','MM123456789','Monthly contribution payment via mobile money',NULL,1001,'approved',1001,'2025-06-12 10:38:04','nakiriye',10005,'2025-06-12 10:11:22','2025-06-12 10:38:04'),(1001,1002,100,10000.00,'2025-06-12','mobile_money','0787643419','contribution',NULL,1003,'approved',1001,'2025-06-12 11:01:36','nakiriye',10006,'2025-06-12 11:00:32','2025-06-12 11:01:36'),(1002,1007,104,15000.00,'2025-06-12','mobile_money','0799999999','nohereje amafranga',NULL,1013,'approved',1008,'2025-06-12 21:35:51','nakiriye',10007,'2025-06-12 14:35:55','2025-06-12 21:35:51'),(1003,1007,104,15000.00,'2025-06-12','mobile_money','0788556650','ndabikije',NULL,1013,'approved',1008,'2025-06-13 12:42:08','received',10009,'2025-06-12 21:34:11','2025-06-13 12:42:08'),(1004,1009,104,15000.00,'2025-06-13','mobile_money','0733556650','yes sir',NULL,1012,'approved',1008,'2025-06-13 13:52:56','',10010,'2025-06-13 09:02:24','2025-06-13 13:52:56'),(1005,1011,104,15000.00,'2025-06-13','bank_transfer','078966528','Thanks',NULL,1022,'approved',1008,'2025-06-13 12:41:54','received',10008,'2025-06-13 12:36:20','2025-06-13 12:41:54'),(1006,1012,103,26000.00,'2025-06-17','mobile_money','0798765432','',NULL,1023,'approved',1007,'2025-06-17 17:37:50','',10011,'2025-06-17 17:37:12','2025-06-17 17:37:50'),(1007,1010,103,26000.00,'2025-07-03','mobile_money','0788888888','Murakoze',NULL,1021,'approved',1007,'2025-07-09 15:07:21','yego',10013,'2025-07-03 16:21:14','2025-07-09 15:07:21'),(1008,1002,100,10000.00,'2025-07-09','mobile_money','0788888888','yes',NULL,1003,'approved',1001,'2025-07-09 15:05:49','twakiriye',10012,'2025-07-09 12:40:43','2025-07-09 15:05:49'),(1015,1007,104,15000.00,'2025-07-10','mobile_money','0788888888','yes',NULL,1013,'approved',1008,'2025-07-10 17:14:36','yego',10016,'2025-07-10 17:13:01','2025-07-10 17:14:36'),(1016,1001,100,10000.00,'2025-07-10','mobile_money','0792002198','',NULL,1002,'approved',1001,'2025-07-10 17:35:02','thanks',10017,'2025-07-10 17:34:04','2025-07-10 17:35:02'),(1017,1002,100,10000.00,'2025-07-29','mobile_money','0731234567','contribution',NULL,1003,'approved',1001,'2025-07-28 23:11:50','Quick approval',10020,'2025-07-28 23:11:16','2025-07-28 23:11:50');
/*!40000 ALTER TABLE `pending_contributions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pending_loan_payments`
--

DROP TABLE IF EXISTS `pending_loan_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pending_loan_payments` (
  `id` int(11) NOT NULL,
  `loan_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `payment_type` enum('profit_payment','principal_payment','full_repayment') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer') DEFAULT 'cash',
  `reference_number` varchar(50) DEFAULT NULL,
  `principal_amount` decimal(10,2) DEFAULT 0.00,
  `interest_amount` decimal(10,2) DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `proof_image` varchar(255) DEFAULT NULL,
  `submitted_by` int(11) NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `approved_payment_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `loan_id` (`loan_id`),
  KEY `member_id` (`member_id`),
  KEY `ikimina_id` (`ikimina_id`),
  KEY `status` (`status`),
  KEY `payment_date` (`payment_date`),
  KEY `pending_loan_payments_ibfk_4` (`submitted_by`),
  KEY `pending_loan_payments_ibfk_5` (`reviewed_by`),
  KEY `pending_loan_payments_ibfk_6` (`approved_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pending_loan_payments`
--

LOCK TABLES `pending_loan_payments` WRITE;
/*!40000 ALTER TABLE `pending_loan_payments` DISABLE KEYS */;
INSERT INTO `pending_loan_payments` VALUES (1000,1000,1002,100,'profit_payment',3000.00,'2025-06-12','mobile_money','0788556650',0.00,3000.00,'nayu kwezi',NULL,1003,'approved',1001,'2025-06-12 10:46:18','nakiriye',10000,'2025-06-12 10:44:39','2025-06-12 10:46:18'),(1001,1004,1001,100,'profit_payment',3500.00,'2025-07-27','mobile_money','0788556650',0.00,3500.00,'yes',NULL,1002,'approved',1001,'2025-07-27 17:57:11','Quick approval',10001,'2025-07-27 17:48:10','2025-07-27 17:57:11'),(1002,1000,1002,100,'profit_payment',3000.00,'2025-07-29','mobile_money','0788556650',0.00,3000.00,'profit',NULL,1003,'approved',1001,'2025-07-29 07:15:09','Quick approval',10002,'2025-07-29 07:14:30','2025-07-29 07:15:09');
/*!40000 ALTER TABLE `pending_loan_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registration_fee_payments`
--

DROP TABLE IF EXISTS `registration_fee_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `registration_fee_payments` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `ikimina_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','mobile_money','bank_transfer','other') NOT NULL,
  `payment_reference` varchar(100) DEFAULT NULL,
  `payment_notes` text DEFAULT NULL,
  `payment_date` date NOT NULL,
  `status` enum('pending','completed','failed') DEFAULT 'completed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_member_id` (`member_id`),
  KEY `idx_ikimina_id` (`ikimina_id`),
  KEY `idx_payment_date` (`payment_date`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registration_fee_payments`
--

LOCK TABLES `registration_fee_payments` WRITE;
/*!40000 ALTER TABLE `registration_fee_payments` DISABLE KEYS */;
INSERT INTO `registration_fee_payments` VALUES (1,1002,100,1000.00,'mobile_money','0792002198','ayo kwiyandikisha','2025-06-12','completed','2025-06-12 13:18:36','2025-06-12 13:18:36'),(2,1007,104,10000.00,'bank_transfer','0788888888','thx','2025-06-12','completed','2025-06-12 14:34:57','2025-06-12 14:34:57'),(3,1009,104,10000.00,'mobile_money','0788888888','sawa nyin','2025-06-12','completed','2025-06-12 16:49:58','2025-06-12 16:49:58'),(4,1000,100,1000.00,'cash','','yes','2025-06-12','completed','2025-06-12 21:40:52','2025-06-12 21:40:52'),(5,1003,103,15000.00,'cash','','','2025-06-12','completed','2025-06-12 21:44:31','2025-06-12 21:44:31'),(6,1012,103,15000.00,'mobile_money','0792002198','','2025-06-17','completed','2025-06-17 17:36:24','2025-06-17 17:36:24'),(7,1004,103,15000.00,'mobile_money','0792002198','done','2025-06-17','completed','2025-06-17 20:31:52','2025-06-17 20:31:52'),(8,1011,104,10000.00,'mobile_money','0792002198','well done','2025-06-17','completed','2025-06-17 20:34:53','2025-06-17 20:34:53'),(9,1010,103,15000.00,'mobile_money','0792002198','','2025-06-18','completed','2025-06-18 08:20:59','2025-06-18 08:20:59'),(10,1016,105,5000.00,'mobile_money','0789456123','added','2025-07-10','completed','2025-07-10 15:03:02','2025-07-10 15:03:02'),(11,1001,100,1000.00,'mobile_money','0787643419','','2025-07-10','completed','2025-07-10 17:24:14','2025-07-10 17:24:14'),(12,1017,105,5000.00,'mobile_money','0789456123','thanks','2025-07-27','completed','2025-07-27 08:59:39','2025-07-27 08:59:39');
/*!40000 ALTER TABLE `registration_fee_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reminders`
--

DROP TABLE IF EXISTS `reminders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reminders` (
  `id` int(11) NOT NULL,
  `meeting_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `reminder_type` enum('sms','email','notification') NOT NULL,
  `status` enum('pending','sent','failed') DEFAULT 'pending',
  `scheduled_time` datetime NOT NULL,
  `sent_time` datetime DEFAULT NULL,
  `message_en` text DEFAULT NULL,
  `message_rw` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `meeting_id` (`meeting_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reminders`
--

LOCK TABLES `reminders` WRITE;
/*!40000 ALTER TABLE `reminders` DISABLE KEYS */;
INSERT INTO `reminders` VALUES (1,1005,1007,'notification','pending','2025-06-22 14:27:08',NULL,'Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','2025-06-22 12:27:08'),(2,1005,1004,'notification','pending','2025-06-22 14:27:08',NULL,'Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','2025-06-22 12:27:08'),(3,1005,1021,'notification','pending','2025-06-22 14:27:08',NULL,'Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','2025-06-22 12:27:08'),(4,1005,1023,'notification','pending','2025-06-22 14:27:08',NULL,'Reminder: Stand and shine meeting scheduled for June 30, 2025 at 2:13 AM.','Urwibutso: Inama ya Haguruka urabagirane iteganyijwe ku wa 30/06/2025 saa 02:13.','2025-06-22 12:27:08'),(5,1006,1008,'notification','pending','2025-07-09 07:40:00',NULL,'Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','2025-07-09 15:37:49'),(6,1006,1013,'notification','pending','2025-07-09 07:40:00',NULL,'Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','2025-07-09 15:37:49'),(7,1006,1012,'notification','pending','2025-07-09 07:40:00',NULL,'Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','2025-07-09 15:37:49'),(8,1006,1022,'notification','pending','2025-07-09 07:40:00',NULL,'Reminder: better tomorow meeting scheduled for July 10, 2025 at 7:40 AM.','Urwibutso: Inama ya ejo heza iteganyijwe ku wa 10/07/2025 saa 07:40.','2025-07-09 15:37:49'),(9,1004,1001,'email','pending','2025-07-14 20:00:41',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:41'),(10,1004,1002,'email','pending','2025-07-14 20:00:41',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:41'),(11,1004,1003,'email','pending','2025-07-14 20:00:41',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:41'),(12,1004,1001,'email','pending','2025-07-14 20:00:55',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:55'),(13,1004,1002,'email','pending','2025-07-14 20:00:55',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:55'),(14,1004,1003,'email','pending','2025-07-14 20:00:55',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. Better if you all come','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. Better if you all come','2025-07-14 18:00:55'),(15,1004,1001,'email','pending','2025-07-14 20:09:13',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:13'),(16,1004,1002,'email','pending','2025-07-14 20:09:13',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:13'),(17,1004,1003,'email','pending','2025-07-14 20:09:13',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:13'),(18,1004,1001,'email','pending','2025-07-14 20:09:33',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:33'),(19,1004,1002,'email','pending','2025-07-14 20:09:33',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:33'),(20,1004,1003,'email','pending','2025-07-14 20:09:33',NULL,'Reminder: Truth meeting scheduled for June 21, 2025 at 12:10 PM. byihutirwa','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 21/06/2025 saa 12:10. byihutirwa','2025-07-14 18:09:33'),(21,1007,1001,'notification','pending','2025-07-27 08:00:00',NULL,'Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','2025-07-27 06:59:35'),(22,1007,1002,'notification','pending','2025-07-27 08:00:00',NULL,'Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','2025-07-27 06:59:35'),(23,1007,1003,'notification','pending','2025-07-27 08:00:00',NULL,'Reminder: Truth meeting scheduled for July 28, 2025 at 8:00 AM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 28/07/2025 saa 08:00.','2025-07-27 06:59:35'),(24,1008,1001,'notification','pending','2025-07-29 22:19:00',NULL,'Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','2025-07-29 07:20:42'),(25,1008,1002,'notification','pending','2025-07-29 22:19:00',NULL,'Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','2025-07-29 07:20:42'),(26,1008,1003,'notification','pending','2025-07-29 22:19:00',NULL,'Reminder: Truth meeting scheduled for July 30, 2025 at 10:19 PM.','Urwibutso: Inama ya Ukuli iteganyijwe ku wa 30/07/2025 saa 22:19.','2025-07-29 07:20:42');
/*!40000 ALTER TABLE `reminders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description_en` text DEFAULT NULL,
  `description_rw` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` VALUES (100,'site_name_en','Community Hub Groups','Site name in English','Izina ry\'urubuga mu Cyongereza','2025-06-11 11:04:39'),(101,'site_name_rw','Ibimina by\'Abaturage','Site name in Kinyarwanda','Izina ry\'urubuga mu Kinyarwanda','2025-06-11 11:04:39'),(102,'default_language','rw','Default system language','Ururimi rusanzwe rw\'uburyo','2025-06-11 11:04:39'),(103,'sms_enabled','1','Enable SMS notifications','Kwemerera ubutumwa bwa SMS','2025-06-11 11:04:39'),(104,'max_groups_per_admin','50','Maximum groups per admin','Amatsinda menshi y\'umuyobozi','2025-06-11 11:04:39'),(105,'late_profit_fine_amount','500','Fine amount for late profit payment (RWF)','Amafaranga y\'ihazabu ryo gutinda kwishyura inyungu (RWF)','2025-06-11 17:00:48'),(106,'meeting_absence_fine_amount','300','Fine amount for missing meetings (RWF)','Amafaranga y\'ihazabu ryo kutitabira inama (RWF)','2025-06-11 17:00:48'),(107,'profit_payment_grace_days','5','Grace period for profit payments (days)','Igihe cy\'ubwoba cyo kwishyura inyungu (iminsi)','2025-06-11 17:00:48'),(108,'auto_apply_fines','1','Automatically apply fines when due','Gushyira ihazabu mu buryo bwikora iyo igihe kigeze','2025-06-11 17:00:48'),(109,'allow_meeting_excuses','1','Allow members to submit meeting excuses','Kwemerera abanyamuryango gutanga impamvu zo kutitabira inama','2025-06-11 17:00:48'),(110,'member_can_submit_contributions','1','Allow members to submit their own contributions','Kwemerera abanyamuryango gutanga umusanzu wabo','2025-06-12 10:11:22'),(111,'member_can_submit_loan_payments','1','Allow members to submit their own loan payments','Kwemerera abanyamuryango gutanga amafaranga y\'inguzanyo yabo','2025-06-12 10:11:22'),(112,'require_payment_proof','0','Require proof image for member payments','Gusaba ishusho y\'icyemezo cy\'kwishyura','2025-06-12 10:11:22'),(113,'auto_approve_member_payments','0','Automatically approve member payments','Kwemeza mu buryo bwikora amafaranga y\'abanyamuryango','2025-06-12 10:11:22'),(114,'payment_approval_timeout_days','7','Days before pending payments expire','Iminsi mbere y\'uko amafaranga ategereje arangira','2025-06-12 10:11:22');
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_preferences`
--

DROP TABLE IF EXISTS `user_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_preferences` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `email_notifications` tinyint(1) DEFAULT 1,
  `push_notifications` tinyint(1) DEFAULT 1,
  `sms_notifications` tinyint(1) DEFAULT 0,
  `meeting_reminders` tinyint(1) DEFAULT 1,
  `loan_notifications` tinyint(1) DEFAULT 1,
  `contribution_notifications` tinyint(1) DEFAULT 1,
  `announcement_notifications` tinyint(1) DEFAULT 1,
  `fcm_token` varchar(255) DEFAULT NULL,
  `notification_frequency` enum('immediate','daily','weekly') DEFAULT 'immediate',
  `quiet_hours_start` time DEFAULT '22:00:00',
  `quiet_hours_end` time DEFAULT '07:00:00',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_preferences` (`user_id`),
  KEY `idx_user_preferences_user` (`user_id`),
  KEY `idx_fcm_token` (`fcm_token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_preferences`
--

LOCK TABLES `user_preferences` WRITE;
/*!40000 ALTER TABLE `user_preferences` DISABLE KEYS */;
INSERT INTO `user_preferences` VALUES (1,1000,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(2,1001,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(3,1002,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(4,1003,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(5,1004,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(6,1007,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(7,1008,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(8,1011,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(9,1012,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(10,1013,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(11,1014,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(12,1015,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(13,1016,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(14,1017,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(15,1018,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(16,1020,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(17,1021,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(18,1022,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(19,1023,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(20,1024,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(21,1025,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24'),(22,1026,1,1,0,1,1,1,1,NULL,'immediate','22:00:00','07:00:00','2025-07-10 16:39:24','2025-07-10 16:39:24');
/*!40000 ALTER TABLE `user_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `id_number` varchar(16) DEFAULT NULL,
  `role` enum('association_admin','group_leader','member') NOT NULL,
  `status` enum('active','inactive','pending') DEFAULT 'pending',
  `preferred_language` enum('en','rw') DEFAULT 'rw',
  `profile_picture` varchar(255) DEFAULT NULL COMMENT 'Path to user profile picture file',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL,
  `password_reset_required` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `id_number` (`id_number`),
  KEY `idx_last_login` (`last_login`),
  KEY `idx_password_reset_required` (`password_reset_required`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1000,'admin','admin@communityhub.rw','$2y$10$brFunqUllGAWi.gOulGX9epXW6M7tQfvycR.gH7hQny8CwSTadC0u','System Administrator','+250788000000',NULL,'association_admin','active','rw','uploads/avatars/admin_1000_1752491428.jpg','2025-06-11 11:04:39','2025-07-14 11:10:28','2025-06-11 11:04:39',0),(1001,'kamwanya','umuhirenouswaibah@gmail.com','$2y$10$E0c5JewKQbUGZjEW.y62.utMjLN2DMvpfJhOLBtivDhTvkDI3Wdau','umuhire cynthia','+250733353115',NULL,'group_leader','active','rw','uploads/profile_pictures/profile_1001_1753436954.jpg','2025-06-11 11:04:39','2025-07-25 09:49:14','2025-06-11 11:04:39',0),(1002,'Byiringiro','byiringirosauf@gmail.com','$2y$10$cY4.y9gBvTAMpjvrDyq7zOMgyYV4TSa5n71/b1H5pXgb7TrPa1UW2','sage BYIRINGIRO','0792002198',NULL,'member','active','en','uploads/profile_pictures/profile_1002_1753286453.jpg','2025-06-11 11:04:39','2025-07-23 16:00:53','2025-06-11 11:04:39',0),(1003,'Kazungu','uwalaurene250@gmail.com','$2y$10$jlGs6dmkT6J9DfTvgGD.hOjqviOBxnS9SvJY1rtV00TBSDXNiB4ry','kazungu kaboss','0788556650',NULL,'member','active','rw','uploads/profile_pictures/profile_1003_1750159869.webp','2025-06-11 11:04:39','2025-07-28 23:10:37','2025-06-11 11:04:39',0),(1004,'Halila','halila@gmail.com','$2y$10$rWn3AMWdA4Po/1aPTvvVfe6rDmbuYIcOocbkO9r2RfBxBvjfm00ha','Umuhire Halila','0791264001',NULL,'member','active','rw',NULL,'2025-06-11 11:04:39','2025-06-17 16:21:19','2025-06-11 11:04:39',0),(1007,'Haguruka','sage@gmail.com','$2y$10$JP5ODOsQxxY9erjw06QRCOoGOVM6/IDH4hYKbSmMK8j.w8uvA4.ym','Haguruka urabagirane','0792002198',NULL,'group_leader','active','rw','uploads/profile_pictures/profile_1007_1751560259.jpg','2025-06-11 11:15:36','2025-07-03 16:30:59','2025-06-11 11:15:36',0),(1008,'ejo heza','ejo@gmail.com','$2y$10$jnS0jmGd3eKPuI.Ae27y0Ob7CUXgv2O.dHixzuq1N6vE3jJrnL4Ne','ejo heza','0781109937',NULL,'group_leader','active','rw','uploads/profile_pictures/profile_1008_1752158149.webp','2025-06-12 11:43:04','2025-07-10 14:35:49','2025-06-12 11:43:04',0),(1011,'kibasumba','kiba@gmail.com','$2y$10$YPxcOvCTU80v37KNnTAx9OmSMJX1frtdexTsXnokGrYpi/dk4slvq','ikibasumba njyewe','0733333333',NULL,'member','active','rw',NULL,'2025-06-12 12:04:21','2025-06-17 16:21:19','2025-06-12 12:04:21',0),(1012,'samuel','sa@gmail.com','$2y$10$o3pz5nK7p4YdQ5fL1yqwBe/EiTvCqPMDcqisQUx1Z2Qhmok0wlWkC','Byiringiro samuel','0788885566',NULL,'member','active','rw','uploads/profile_pictures/profile_1012_1750160281.jpg','2025-06-12 13:45:48','2025-06-17 16:21:19','2025-06-12 13:45:48',0),(1013,'fatu','fatu@gmail.com','$2y$10$RTXMMdBNdE2pJdBanemMQeJcXOzv4eLBjxREHcrofrWc700i.T7fi','Murekatete Fatuma','0788888506',NULL,'member','active','rw','uploads/profile_pictures/profile_1013_1752093787.jpg','2025-06-12 13:58:57','2025-07-09 20:43:07','2025-06-12 13:58:57',0),(1014,'jean.baptiste.niyonzima','jean.baptiste@example.com','$2y$10$W9G1yghcOBn4xQBW.nAYiuhbZGseBDOfGUU6VfSImhivBgWvIwG0K','Jean Baptiste Niyonzima','+250788123456',NULL,'member','active','rw',NULL,'2025-06-13 11:19:12','2025-06-17 16:21:19','2025-06-13 11:19:12',0),(1015,'marie.claire.uwimana','marie.claire@example.com','$2y$10$ZIcz56bHxgjVV6bjKxPZNeMmydboOlnw55HweSfDpe8RCqXX/dCBi','Marie Claire Uwimana','+250788234567',NULL,'member','active','rw',NULL,'2025-06-13 11:19:12','2025-06-17 16:21:19','2025-06-13 11:19:12',0),(1016,'emmanuel.habimana','emmanuel.h@example.com','$2y$10$oVNgb/c8GLy5d9p7WLFUc.SSYuzHLABcn3Y3936WibBSmmz97TCnm','Emmanuel Habimana','+250788345678',NULL,'member','active','rw',NULL,'2025-06-13 11:19:12','2025-06-17 16:21:19','2025-06-13 11:19:12',0),(1017,'grace.mukamana','grace.mukamana@example.com','$2y$10$ElKUvOo9rzmNEM2P7D40AeibYfUaQ6/KFC7Nm2MHgldH6mWLva9/i','Grace Mukamana','+250788456789',NULL,'member','active','rw',NULL,'2025-06-13 11:19:12','2025-06-17 16:21:19','2025-06-13 11:19:12',0),(1018,'david.nsengimana','david.nseng@example.com','$2y$10$5KgsMAo4BcLFQi78TwtmFO5OtAST8M5dpVOTSsvi1ydJHdZ6ziXjW','David Nsengimana','+250788567890',NULL,'member','active','rw',NULL,'2025-06-13 11:19:12','2025-06-17 16:21:19','2025-06-13 11:19:12',0),(1020,'visitortest1749816708','visitor_test_1749816708@example.com','$2y$10$fGfwD014aluGp2Z/O02HVO/9ueCG5NWaR.jRnmdaBsyxFmwc4VYtq','Visitor Test User','+250788270458',NULL,'member','active','en',NULL,'2025-06-13 12:11:48','2025-06-17 16:21:19','2025-06-13 12:11:48',0),(1021,'juju','juju@gmail.com','$2y$10$jDpo8bJSEOphMlyUbrzJQOhXA2dGaXYQGgkLRaLpJgwqbHjz.Nazm','juju juju','0788888888',NULL,'member','active','rw',NULL,'2025-06-13 12:12:56','2025-06-17 16:21:19','2025-06-13 12:12:56',0),(1022,'kazenga12','kazenga12@gmail.com','$2y$10$5g22a85ZWZZADhirPXwFgOR6cZj58/L6FL2QdBAbw.91NjAokEb.e','kazenga alice','0788954625',NULL,'member','active','en',NULL,'2025-06-13 12:32:44','2025-06-17 16:21:19','2025-06-13 12:32:44',0),(1023,'boy','boy@gmail.com','$2y$10$aq0INYpXRE4FPmkbvwNsi.O51H4I2TCgSRNXLMHh1eeIzzo9zVCaC','Mamadou Diala','0788886650',NULL,'member','active','rw','uploads/profile_pictures/profile_1023_1750186744.jpg','2025-06-17 17:01:16','2025-06-17 18:59:04',NULL,0),(1024,'sellmyname23','sellmyname23@gmail.com','$2y$10$MStK.O/Qd3qWaNufxoWFeuu6tF9fBlhZ2aOLnfQVvQ4U1neONW7De','solo love','0785647344','1200458790675437','member','active','rw',NULL,'2025-07-09 11:51:55','2025-07-09 11:51:55',NULL,0),(1025,'dupendane','dupe@gmail.com','$2y$10$UIcgcg8Ej1qgEwPGZAmRSORcuOlnLlFAYarEzCablASVVj2Lyk4Be','Dupendane','0789456123','1234567890123456','group_leader','active','en',NULL,'2025-07-09 12:03:29','2025-07-09 12:03:29',NULL,0),(1026,'japheth984','japheth984@gmail.com','$2y$10$vRWhhvya5Kn7CD3FXrFave3tTETH9xvBwf4nDJaw8SSzntmHNLdoO','Japhet','0787878787','1199945677889745','member','active','en','uploads/profile_pictures/profile_1026_1752157840.jpg','2025-07-10 13:41:28','2025-07-10 14:30:40',NULL,0),(1027,'ug2323307','ug2323307@ines.ac.rw','$2y$10$QNVDUSAmc5EdfiClt.LcZ.zjsHm5iOlfSjuJJq69SwxhqnaJJRh.W','Uwase allier Carine','0738335349','1200115155035789','member','active','en',NULL,'2025-07-25 10:40:32','2025-07-25 10:40:32',NULL,0),(1028,'igiceri','ikiminapro@gmail.com','$2y$10$rmkd5hDXmeynZjU9kpC3Buc/L3AVbJESH6iAL82B35i6iq6glPz5e','Umuhire Nuswayiba','0788556650','1200171001515537','group_leader','active','en','uploads/profile_pictures/profile_1028_1753549961.jpg','2025-07-26 17:05:51','2025-07-26 17:12:41',NULL,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `crypto_arbitrage`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `crypto_arbitrage` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `crypto_arbitrage`;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `fileshare_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `fileshare_db` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `fileshare_db`;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_logs` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `activity_type` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `idx_activity_logs_user` (`user_id`),
  KEY `idx_activity_logs_created_at` (`created_at`),
  CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,2,'registration','User registration successful','192.168.0.5','2025-06-11 05:11:52'),(2,3,'registration','User registration successful','192.168.0.5','2025-06-11 05:13:06'),(3,4,'registration','User registration successful','192.168.0.5','2025-06-11 16:53:55'),(4,5,'registration','User registration successful','192.168.0.5','2025-06-11 16:56:58');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `faculty_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `unique_dept_faculty` (`department_name`,`faculty_id`),
  KEY `faculty_id` (`faculty_id`),
  CONSTRAINT `departments_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculties` (`faculty_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Computer Science',1,'2025-06-11 20:04:23'),(2,'Mathematics',1,'2025-06-11 20:04:23'),(3,'Physics',1,'2025-06-11 20:04:23'),(4,'Business Administration',2,'2025-06-11 20:04:23'),(5,'Economics',2,'2025-06-11 20:04:23'),(6,'Literature',3,'2025-06-11 20:04:23'),(7,'Psychology',3,'2025-06-11 20:04:23'),(8,'Medicine',4,'2025-06-11 20:04:23'),(9,'Nursing',4,'2025-06-11 20:04:23'),(10,'Education',5,'2025-06-11 20:04:23');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_collaboration`
--

DROP TABLE IF EXISTS `document_collaboration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `document_collaboration` (
  `session_id` int(11) NOT NULL AUTO_INCREMENT,
  `document_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `operation_type` enum('edit','comment','lock') NOT NULL,
  `content_diff` text DEFAULT NULL,
  `conflict_resolved` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`session_id`),
  KEY `document_id` (`document_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `document_collaboration_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `files` (`file_id`),
  CONSTRAINT `document_collaboration_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_collaboration`
--

LOCK TABLES `document_collaboration` WRITE;
/*!40000 ALTER TABLE `document_collaboration` DISABLE KEYS */;
/*!40000 ALTER TABLE `document_collaboration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `events` (
  `event_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_type` enum('announcement','notice','rule','general') NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `start_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `end_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`event_id`),
  KEY `created_by` (`created_by`),
  KEY `idx_events_department` (`department_id`),
  CONSTRAINT `events_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL,
  CONSTRAINT `events_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,'System Maintenance','Scheduled system maintenance and updates','announcement',1,4,'2025-06-14 22:00:00','2025-06-15 04:00:00','2025-06-11 20:04:56'),(2,'New File Sharing Policy','Updated guidelines for file sharing and permissions','rule',NULL,4,'2025-06-11 22:00:00',NULL,'2025-06-11 20:04:56'),(3,'Department File Review','Quarterly review of department files and archives','notice',1,4,'2025-06-20 07:00:00','2025-06-20 15:00:00','2025-06-11 20:04:56');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faculties`
--

DROP TABLE IF EXISTS `faculties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faculties` (
  `faculty_id` int(11) NOT NULL AUTO_INCREMENT,
  `faculty_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`faculty_id`),
  UNIQUE KEY `faculty_name` (`faculty_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faculties`
--

LOCK TABLES `faculties` WRITE;
/*!40000 ALTER TABLE `faculties` DISABLE KEYS */;
INSERT INTO `faculties` VALUES (1,'Faculty of Science and Technology','2025-06-11 20:04:01'),(2,'Faculty of Business and Economics','2025-06-11 20:04:01'),(3,'Faculty of Arts and Social Sciences','2025-06-11 20:04:01'),(4,'Faculty of Medicine','2025-06-11 20:04:01'),(5,'Faculty of Education','2025-06-11 20:04:01');
/*!40000 ALTER TABLE `faculties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_shares`
--

DROP TABLE IF EXISTS `file_shares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `file_shares` (
  `share_id` int(11) NOT NULL AUTO_INCREMENT,
  `file_id` int(11) DEFAULT NULL,
  `shared_with_user_id` int(11) DEFAULT NULL,
  `shared_with_group_id` int(11) DEFAULT NULL,
  `permission_level` enum('view','edit','admin') DEFAULT 'view',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`share_id`),
  KEY `file_id` (`file_id`),
  KEY `idx_file_shares_user` (`shared_with_user_id`),
  KEY `idx_file_shares_group` (`shared_with_group_id`),
  CONSTRAINT `file_shares_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`file_id`) ON DELETE CASCADE,
  CONSTRAINT `file_shares_ibfk_2` FOREIGN KEY (`shared_with_user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `file_shares_ibfk_3` FOREIGN KEY (`shared_with_group_id`) REFERENCES `groups` (`group_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_shares`
--

LOCK TABLES `file_shares` WRITE;
/*!40000 ALTER TABLE `file_shares` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_shares` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_stars`
--

DROP TABLE IF EXISTS `file_stars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `file_stars` (
  `user_id` int(11) NOT NULL,
  `file_id` int(11) NOT NULL,
  `starred_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`,`file_id`),
  KEY `file_id` (`file_id`),
  CONSTRAINT `file_stars_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `file_stars_ibfk_2` FOREIGN KEY (`file_id`) REFERENCES `files` (`file_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_stars`
--

LOCK TABLES `file_stars` WRITE;
/*!40000 ALTER TABLE `file_stars` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_stars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_versions`
--

DROP TABLE IF EXISTS `file_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `file_versions` (
  `version_id` int(11) NOT NULL AUTO_INCREMENT,
  `file_id` int(11) DEFAULT NULL,
  `version_number` int(11) DEFAULT NULL,
  `file_path` varchar(512) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `modified_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`version_id`),
  KEY `file_id` (`file_id`),
  KEY `modified_by` (`modified_by`),
  CONSTRAINT `file_versions_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`file_id`) ON DELETE CASCADE,
  CONSTRAINT `file_versions_ibfk_2` FOREIGN KEY (`modified_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_versions`
--

LOCK TABLES `file_versions` WRITE;
/*!40000 ALTER TABLE `file_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_versions` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER purge_old_versions
AFTER INSERT ON file_versions
FOR EACH ROW
BEGIN
    DELETE FROM file_versions 
    WHERE file_id = NEW.file_id 
    AND version_id < (
        SELECT version_id 
        FROM (
            SELECT version_id 
            FROM file_versions 
            WHERE file_id = NEW.file_id 
            ORDER BY version_id DESC 
            LIMIT 1 OFFSET 2
        ) AS old_versions
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `files` (
  `file_id` int(11) NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(512) NOT NULL,
  `file_type` varchar(100) DEFAULT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `version_number` int(11) NOT NULL DEFAULT 0,
  `owner_id` int(11) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `is_trashed` tinyint(1) DEFAULT 0,
  `trash_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `modified_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`file_id`),
  KEY `idx_files_owner` (`owner_id`),
  KEY `idx_files_department` (`department_id`),
  CONSTRAINT `files_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL,
  CONSTRAINT `files_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
INSERT INTO `files` VALUES (1,'document.txt','/uploads/doc123.txt',NULL,NULL,NULL,0,NULL,NULL,0,NULL,'2025-06-16 09:03:25','2025-06-16 09:03:25'),(2,'document.txt','/uploads/doc123.txt',NULL,NULL,NULL,0,NULL,NULL,0,NULL,'2025-06-16 09:03:41','2025-06-16 09:03:41');
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER document_versioning
BEFORE UPDATE ON files
FOR EACH ROW
BEGIN
    INSERT INTO file_versions(file_id, version_number, file_path)
    VALUES (OLD.file_id, OLD.version_number, OLD.file_path);
    
    SET NEW.version_number = OLD.version_number + 1;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `groups`
--

DROP TABLE IF EXISTS `groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `groups` (
  `group_id` int(11) NOT NULL AUTO_INCREMENT,
  `group_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groups`
--

LOCK TABLES `groups` WRITE;
/*!40000 ALTER TABLE `groups` DISABLE KEYS */;
INSERT INTO `groups` VALUES (1,'IT Administrators','System and technical administrators','2025-06-11 20:04:40'),(2,'Department Heads','Leaders of academic departments','2025-06-11 20:04:40'),(3,'Faculty Members','Teaching staff and professors','2025-06-11 20:04:40'),(4,'Administrative Staff','Non-teaching administrative personnel','2025-06-11 20:04:40'),(5,'Document Controllers','Staff responsible for document management','2025-06-11 20:04:40');
/*!40000 ALTER TABLE `groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_groups`
--

DROP TABLE IF EXISTS `user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_groups` (
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`,`group_id`),
  KEY `group_id` (`group_id`),
  CONSTRAINT `user_groups_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `user_groups_ibfk_2` FOREIGN KEY (`group_id`) REFERENCES `groups` (`group_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_groups`
--

LOCK TABLES `user_groups` WRITE;
/*!40000 ALTER TABLE `user_groups` DISABLE KEYS */;
INSERT INTO `user_groups` VALUES (4,1,'2025-06-11 20:05:08');
/*!40000 ALTER TABLE `user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `position` varchar(100) DEFAULT NULL,
  `role` enum('user','admin','superadmin') DEFAULT 'user',
  `status` enum('pending','active','suspended') DEFAULT 'pending',
  `profile_picture` varchar(255) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `employee_id` (`employee_id`),
  KEY `department_id` (`department_id`),
  KEY `idx_user_email` (`email`),
  KEY `idx_user_status` (`status`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (2,'EMP250611071151','mwizerwa','mwizerwa@test.1','pbkdf2:sha256:1000000$NUK2EBBmY7Jsw6tb$c3694780ad52c692613c56e53bf0d7d92a6dbc1aa2a14bbe5fe7867a41cf126f','MWIZERWA','',NULL,'user','active',NULL,NULL,NULL,'2025-06-11 05:11:52'),(3,'EMP250611071305','test','test@tes.2','pbkdf2:sha256:1000000$r1sZ3unzrQaWIgdd$c00ef78755553196037ead5d001cefbebcce6428ed6743d5f6b8ba2b2900cfa1','tes','',NULL,'user','active',NULL,NULL,NULL,'2025-06-11 05:13:06'),(4,'EMP250611185354','admin','admin@test.1','pbkdf2:sha256:1000000$ktCmOqQG06xavrgi$6bbbee93e8c9d813e80c58c6f875296a382b4377577727ccdb45a8d07e79e491','admin','',NULL,'admin','active',NULL,NULL,'2025-06-11 16:58:23','2025-06-11 16:53:55'),(5,'EMP250611185656','frank','frank@me.1','pbkdf2:sha256:1000000$TdRpINXlux5cVoBq$baaf41889806a4d4a3c1ff56dfbfbef36f94db69331115a6ecb9a975d3d71b7e','frank','',NULL,'user','active',NULL,NULL,NULL,'2025-06-11 16:56:58');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `hospital_internship`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `hospital_internship` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `hospital_internship`;

--
-- Table structure for table `application_documents`
--

DROP TABLE IF EXISTS `application_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `application_documents` (
  `document_id` int(11) NOT NULL AUTO_INCREMENT,
  `application_id` int(11) NOT NULL,
  `document_type` enum('CV','Cover Letter','Other') NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `file_size` int(11) DEFAULT NULL,
  `upload_datetime` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`document_id`),
  KEY `application_id` (`application_id`),
  KEY `idx_document_type` (`document_type`),
  CONSTRAINT `application_documents_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `internship_applications` (`application_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_documents`
--

LOCK TABLES `application_documents` WRITE;
/*!40000 ALTER TABLE `application_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `total_available_slots` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `idx_department_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (2,'Surgery',8,'2025-06-12 09:10:20','2025-06-12 09:10:20'),(3,'Pediatrics',6,'2025-06-12 09:10:20','2025-06-12 09:10:20'),(4,'Obstetrics & Gynecology',5,'2025-06-12 09:10:20','2025-06-12 09:10:20'),(6,'Radiology',6,'2025-06-12 09:10:20','2025-06-13 10:15:44'),(7,'Pathology',4,'2025-06-12 09:10:20','2025-06-12 09:10:20');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `internship_applications`
--

DROP TABLE IF EXISTS `internship_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `internship_applications` (
  `application_id` int(11) NOT NULL AUTO_INCREMENT,
  `unique_tracking_id` varchar(20) NOT NULL,
  `student_id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `requested_start_date` date NOT NULL,
  `requested_end_date` date NOT NULL,
  `duration_days` int(11) NOT NULL,
  `cv_filepath` varchar(255) NOT NULL,
  `cover_letter_filepath` varchar(255) NOT NULL,
  `submission_datetime` datetime DEFAULT current_timestamp(),
  `status` enum('Pending HOD Review','HOD Reviewed','Accepted','Rejected') DEFAULT 'Pending HOD Review',
  `hod_decision` enum('Yes','No') DEFAULT NULL,
  `hod_comments` text DEFAULT NULL,
  `hod_decision_datetime` datetime DEFAULT NULL,
  `daf_decision` enum('Accept','Reject') DEFAULT NULL,
  `daf_comments` text DEFAULT NULL,
  `daf_decision_datetime` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `hod_review` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`application_id`),
  UNIQUE KEY `idx_tracking_id` (`unique_tracking_id`),
  KEY `student_id` (`student_id`),
  KEY `department_id` (`department_id`),
  KEY `idx_status` (`status`),
  KEY `idx_submission_date` (`submission_datetime`),
  CONSTRAINT `internship_applications_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON UPDATE CASCADE,
  CONSTRAINT `internship_applications_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `internship_applications`
--

LOCK TABLES `internship_applications` WRITE;
/*!40000 ALTER TABLE `internship_applications` DISABLE KEYS */;
INSERT INTO `internship_applications` VALUES (1,'INT17497227108919',1,7,'2025-06-20','2025-06-25',5,'src/684aa6564f8cc.pdf','src/684aa6564fdac.pdf','2025-06-12 12:05:10','Pending HOD Review',NULL,NULL,NULL,NULL,NULL,NULL,'2025-06-12 10:05:10','2025-06-12 11:37:38',NULL),(2,'INT17497314078100',2,7,'2025-06-12','2025-07-10',29,'src/uploads/cv/684ac84fea94b.pdf','src/uploads/cover_letters/684ac84feaeec.pdf','2025-06-12 14:30:07','Rejected',NULL,NULL,NULL,'Reject',NULL,'2025-06-17 10:01:21','2025-06-12 12:30:07','2025-06-17 08:01:21',NULL),(3,'INT17498055944479',3,6,'2025-06-25','2025-07-12',18,'src/uploads/cv/684bea1ac4526.pdf','src/uploads/cover_letters/684bea1ac9a02.pdf','2025-06-13 11:06:34','Rejected',NULL,NULL,'2025-06-13 12:22:07','Reject','','2025-06-13 12:43:56','2025-06-13 09:06:34','2025-06-13 10:43:56',1),(4,'INT17501453965897',4,7,'2025-07-04','2025-07-12',9,'src/uploads/cv/685119741642b.pdf','src/uploads/cover_letters/685119741ca99.pdf','2025-06-17 09:29:56','Accepted',NULL,NULL,NULL,'Accept',NULL,'2025-06-17 10:01:17','2025-06-17 07:29:56','2025-06-17 08:01:17',NULL),(5,'INT17501481802043',5,6,'2025-06-17','2025-07-30',44,'src/uploads/cv/6851245494881.pdf','src/uploads/cover_letters/6851245494d8a.pdf','2025-06-17 10:16:20','Rejected','No',NULL,'2025-06-17 12:25:11',NULL,NULL,NULL,'2025-06-17 08:16:20','2025-06-17 10:25:11',NULL),(6,'INT17501575275809',6,2,'2025-06-18','2025-07-10',23,'src/uploads/cv/685148d7e84db.pdf','src/uploads/cover_letters/685148d7e897a.pdf','2025-06-17 12:52:07','Accepted','Yes',NULL,'2025-06-17 12:55:57',NULL,NULL,NULL,'2025-06-17 10:52:07','2025-06-17 10:55:57',NULL);
/*!40000 ALTER TABLE `internship_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `students` (
  `student_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `duration_days` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `idx_student_email` (`email`),
  KEY `idx_dates` (`start_date`,`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'MWIZERWA','Frank','mwizerwa@test.1','0789876543','2025-06-20','2025-06-25',5,'2025-06-12 10:05:10','2025-06-12 11:00:39'),(2,'Beni','Beni','beni@beni.1','12345467890',NULL,NULL,NULL,'2025-06-12 12:30:07','2025-06-12 12:30:07'),(3,'test','test','test@jj.cc','123454',NULL,NULL,NULL,'2025-06-13 09:06:34','2025-06-13 09:06:34'),(4,'diane','UWINEZA','uwineza@gmail.com','0788887654',NULL,NULL,NULL,'2025-06-17 07:29:56','2025-06-17 07:29:56'),(5,'Ernestine','UWINEZA','ernestine@gmail.com','085628736',NULL,NULL,NULL,'2025-06-17 08:16:20','2025-06-17 08:16:20'),(6,'Ishimwe','Diane','dianishimwe21@gmail.com','0782498994',NULL,NULL,NULL,'2025-06-17 10:52:07','2025-06-17 10:52:07');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Admin','HOD','DAF') NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` enum('pending','approved','denied') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `idx_username` (`username`),
  KEY `department_id` (`department_id`),
  KEY `idx_role` (`role`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','Admin',NULL,'admin@hospital.com',1,'2025-06-12 09:10:20','2025-06-12 09:10:20','pending'),(2,'mwizerwa','$2y$10$J2yaLG2QulkFZUkiKVnEgOdRW7pgHZnC3yYNoPJJIJ0OSWck6pvNG','Admin',NULL,NULL,1,'2025-06-12 09:48:05','2025-06-12 09:48:05','pending'),(4,'test','$2y$10$7m9/9ofr92fXlzF7r9HO/u3Qiqnk1MXhTPpMqz7NgUNh0kC/MwubK','DAF',NULL,NULL,1,'2025-06-12 12:03:12','2025-06-12 12:03:12','pending'),(5,'Eunique','$2y$10$I3XM8PpF6MZRiorM4.CjWeUu05v4t3ZaUo2zdJr1/RYxm5nGxhPsO','HOD',6,NULL,1,'2025-06-12 12:23:46','2025-06-12 12:23:46','pending'),(6,'diane','$2y$10$A5ME4qXkSb64/99xj0bkAuKRWCPjTk7wFbLZSTwIREjrIWHPurtYS','HOD',2,NULL,1,'2025-06-17 10:53:05','2025-06-17 10:53:05','pending');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `huuza_system`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `huuza_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `huuza_system`;

--
-- Temporary table structure for view `client_details`
--

DROP TABLE IF EXISTS `client_details`;
/*!50001 DROP VIEW IF EXISTS `client_details`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `client_details` AS SELECT
 1 AS `entry_id`,
  1 AS `entry_date`,
  1 AS `shift`,
  1 AS `client_full_name`,
  1 AS `client_phone`,
  1 AS `client_email`,
  1 AS `client_age`,
  1 AS `client_gender`,
  1 AS `follow_up_date`,
  1 AS `is_locked`,
  1 AS `registrar_name`,
  1 AS `district_name`,
  1 AS `education_name`,
  1 AS `referral_source`,
  1 AS `job_title`,
  1 AS `total_due`,
  1 AS `payment_settled`,
  1 AS `total_paid` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `client_job_titles`
--

DROP TABLE IF EXISTS `client_job_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `client_job_titles` (
  `client_job_title_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_id` int(11) NOT NULL,
  `job_title_id` int(11) NOT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`client_job_title_id`),
  UNIQUE KEY `unique_entry_job_title` (`entry_id`,`job_title_id`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_job_title` (`job_title_id`),
  KEY `idx_primary` (`is_primary`),
  CONSTRAINT `client_job_titles_ibfk_1` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `client_job_titles_ibfk_2` FOREIGN KEY (`job_title_id`) REFERENCES `job_titles` (`job_title_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_job_titles`
--

LOCK TABLES `client_job_titles` WRITE;
/*!40000 ALTER TABLE `client_job_titles` DISABLE KEYS */;
INSERT INTO `client_job_titles` VALUES (2,8,1,1,'2025-07-06 14:04:20'),(3,9,3,1,'2025-07-06 14:04:20'),(4,4,4,1,'2025-07-06 14:04:20'),(6,6,5,1,'2025-07-06 14:04:20'),(8,1,9,1,'2025-07-06 14:04:20'),(9,2,41,1,'2025-07-06 14:04:20'),(16,5,1,1,'2025-07-06 14:17:54'),(18,11,2,1,'2025-07-06 16:54:08'),(19,11,12,0,'2025-07-06 16:54:08'),(21,3,5,1,'2025-07-06 17:14:56'),(22,7,5,1,'2025-07-07 13:39:57'),(25,12,9,1,'2025-07-07 14:44:17'),(26,12,10,0,'2025-07-07 14:44:17'),(27,24,5,1,'2025-07-07 15:30:36'),(28,25,93,1,'2025-07-07 15:40:59'),(30,26,31,1,'2025-07-07 15:51:42'),(33,27,11,1,'2025-07-07 15:55:45'),(34,27,86,0,'2025-07-07 15:55:45'),(35,27,8,0,'2025-07-07 15:55:46');
/*!40000 ALTER TABLE `client_job_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client_skills`
--

DROP TABLE IF EXISTS `client_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `client_skills` (
  `client_skill_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `experience_years` int(11) DEFAULT 0,
  `experience_months` int(11) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`client_skill_id`),
  UNIQUE KEY `unique_entry_skill` (`entry_id`,`skill_id`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_skill` (`skill_id`),
  CONSTRAINT `client_skills_ibfk_1` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `client_skills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_skills`
--

LOCK TABLES `client_skills` WRITE;
/*!40000 ALTER TABLE `client_skills` DISABLE KEYS */;
INSERT INTO `client_skills` VALUES (1,1,86,0,0,'2025-07-05 14:22:51'),(2,1,1,2,6,'2025-07-06 15:07:46'),(3,1,2,2,6,'2025-07-06 15:07:46'),(5,2,4,1,0,'2025-07-06 15:07:46'),(6,2,9,1,0,'2025-07-06 15:07:46'),(9,4,10,5,6,'2025-07-06 15:07:47'),(10,5,8,2,0,'2025-07-06 15:07:47'),(16,11,2,0,0,'2025-07-06 16:54:08'),(17,11,1,0,0,'2025-07-06 16:54:08'),(18,3,12,0,0,'2025-07-06 17:14:56'),(21,12,12,0,0,'2025-07-07 14:44:17'),(22,12,13,0,0,'2025-07-07 14:44:17'),(23,24,7,0,0,'2025-07-07 15:30:36'),(24,25,129,0,0,'2025-07-07 15:40:59'),(26,26,1,0,0,'2025-07-07 15:51:42'),(28,27,64,0,0,'2025-07-07 15:55:45'),(29,27,14,0,0,'2025-07-07 15:55:45');
/*!40000 ALTER TABLE `client_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `complaints` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_id` int(11) NOT NULL,
  `complaint_date` date NOT NULL,
  `shift` enum('morning','day','night') NOT NULL,
  `registrar_id` int(11) NOT NULL,
  `user_role` enum('candidate','employer') NOT NULL DEFAULT 'candidate',
  `complaint_text` text NOT NULL,
  `complaint_status` enum('open','in_progress','resolved') DEFAULT 'open',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`complaint_id`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_complaint_date` (`complaint_date`),
  KEY `idx_registrar` (`registrar_id`),
  KEY `idx_status` (`complaint_status`),
  CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `complaints_ibfk_2` FOREIGN KEY (`registrar_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER create_complaint_notification
AFTER INSERT ON complaints
FOR EACH ROW
BEGIN
    INSERT INTO notifications (notification_type, related_id, registrar_id)
    VALUES ('new_complaint', NEW.complaint_id, NEW.registrar_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `dashboard_stats`
--

DROP TABLE IF EXISTS `dashboard_stats`;
/*!50001 DROP VIEW IF EXISTS `dashboard_stats`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `dashboard_stats` AS SELECT
 1 AS `todays_entries`,
  1 AS `todays_followups`,
  1 AS `todays_complaints`,
  1 AS `todays_payments`,
  1 AS `locked_entries`,
  1 AS `unsettled_plans` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `edit_logs`
--

DROP TABLE IF EXISTS `edit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `edit_logs` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `table_name` varchar(50) NOT NULL,
  `record_id` int(11) NOT NULL,
  `field_name` varchar(100) NOT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `edited_by` int(11) NOT NULL,
  `edited_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`),
  KEY `idx_table_record` (`table_name`,`record_id`),
  KEY `idx_edited_by` (`edited_by`),
  KEY `idx_edited_at` (`edited_at`),
  CONSTRAINT `edit_logs_ibfk_1` FOREIGN KEY (`edited_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edit_logs`
--

LOCK TABLES `edit_logs` WRITE;
/*!40000 ALTER TABLE `edit_logs` DISABLE KEYS */;
INSERT INTO `edit_logs` VALUES (1,'entries',2,'is_locked','0','1',1,'2025-07-06 02:20:52'),(2,'entries',2,'is_locked','1','0',1,'2025-07-06 02:23:22'),(3,'entries',2,'job_title_id','1','41',1,'2025-07-06 02:29:59'),(4,'entries',5,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Alice Brown\",\"location_id\":1,\"client_phone\":\"+250788456789\",\"client_email\":\"alice@example.com\",\"education_level_id\":5,\"referral_source_id\":2,\"client_age\":24,\"client_gender\":\"female\",\"job_title_id\":\"1\"}',2,'2025-07-06 14:17:55'),(5,'entries',7,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Diana Davis\",\"location_id\":5,\"client_phone\":\"+250788678901\",\"client_email\":\"diana@example.com\",\"education_level_id\":3,\"referral_source_id\":4,\"client_age\":26,\"client_gender\":\"female\",\"job_title_id\":\"5\"}',2,'2025-07-06 17:10:33'),(6,'entries',3,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Jane Smith\",\"location_id\":2,\"client_phone\":\"+250788234567\",\"client_email\":\"jane@example.com\",\"education_level_id\":2,\"referral_source_id\":4,\"client_age\":28,\"client_gender\":\"female\",\"job_title_id\":\"5\"}',2,'2025-07-06 17:14:56'),(7,'entries',7,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Diana Davis\",\"location_id\":5,\"client_phone\":\"+250788678901\",\"client_email\":\"diana@example.com\",\"education_level_id\":3,\"referral_source_id\":3,\"client_age\":26,\"client_gender\":\"female\",\"job_title_id\":\"5\"}',2,'2025-07-07 13:39:57'),(8,'entries',12,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Mutuyimana Dany\",\"location_id\":23,\"client_phone\":\"+250793121838\",\"client_email\":\"\",\"education_level_id\":2,\"referral_source_id\":32,\"client_age\":18,\"client_gender\":\"male\",\"job_title_id\":\"9\"}',6,'2025-07-07 14:44:17'),(9,'entries',26,'full_update','Entry and payment plan updated','{\"client_full_name\":\"mugiraneza protaigene\",\"location_id\":23,\"client_phone\":\"+250781111111\",\"client_email\":\"\",\"education_level_id\":17,\"referral_source_id\":3,\"client_age\":24,\"client_gender\":\"male\",\"job_title_id\":\"31\"}',6,'2025-07-07 15:51:42'),(10,'entries',27,'full_update','Entry and payment plan updated','{\"client_full_name\":\"Nishimwe Franciine\",\"location_id\":23,\"client_phone\":\"+250788333333\",\"client_email\":\"\",\"education_level_id\":17,\"referral_source_id\":3,\"client_age\":26,\"client_gender\":\"female\",\"job_title_id\":\"11\"}',6,'2025-07-07 15:55:46');
/*!40000 ALTER TABLE `edit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `education_levels`
--

DROP TABLE IF EXISTS `education_levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `education_levels` (
  `education_level_id` int(11) NOT NULL AUTO_INCREMENT,
  `education_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`education_level_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `education_levels`
--

LOCK TABLES `education_levels` WRITE;
/*!40000 ALTER TABLE `education_levels` DISABLE KEYS */;
INSERT INTO `education_levels` VALUES (1,'None',1,'2025-07-05 09:18:31'),(2,'Primary',1,'2025-07-05 09:18:31'),(3,'Secondary (O-Level)',1,'2025-07-05 09:18:31'),(4,'Secondary (A-Level)',1,'2025-07-05 09:18:31'),(5,'TVET Certificate',1,'2025-07-05 09:18:31'),(6,'TVET Diploma',1,'2025-07-05 09:18:31'),(7,'Bachelor Degree',1,'2025-07-05 09:18:31'),(8,'Master Degree',1,'2025-07-05 09:18:31'),(9,'PhD',1,'2025-07-05 09:18:31'),(10,'Postgraduate Diploma',1,'2025-07-05 10:29:45'),(11,'Professional Certificate',1,'2025-07-05 10:29:45'),(12,'Trade Certificate',1,'2025-07-05 10:29:45'),(13,'Apprenticeship',1,'2025-07-05 10:29:45'),(14,'Short Course Certificate',1,'2025-07-05 10:29:45'),(15,'Online Certification',1,'2025-07-05 10:29:45'),(16,'Others',1,'2025-07-05 10:29:45'),(17,'Secondary',1,'2025-07-05 22:42:45'),(18,'Advanced Diploma',1,'2025-07-07 14:28:06');
/*!40000 ALTER TABLE `education_levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entries`
--

DROP TABLE IF EXISTS `entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `entries` (
  `entry_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_date` date NOT NULL,
  `shift` enum('morning','day','night') NOT NULL,
  `registrar_id` int(11) NOT NULL,
  `client_full_name` varchar(150) NOT NULL,
  `location_id` int(11) NOT NULL,
  `client_phone` varchar(20) NOT NULL,
  `client_email` varchar(255) DEFAULT NULL,
  `education_level_id` int(11) NOT NULL,
  `referral_source_id` int(11) NOT NULL,
  `client_age` int(11) NOT NULL,
  `client_gender` enum('male','female','other') NOT NULL,
  `job_title_id` int(11) NOT NULL,
  `follow_up_date` date NOT NULL,
  `is_locked` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`entry_id`),
  UNIQUE KEY `unique_phone` (`client_phone`),
  KEY `education_level_id` (`education_level_id`),
  KEY `referral_source_id` (`referral_source_id`),
  KEY `job_title_id` (`job_title_id`),
  KEY `idx_entry_date` (`entry_date`),
  KEY `idx_registrar` (`registrar_id`),
  KEY `idx_follow_up_date` (`follow_up_date`),
  KEY `idx_locked` (`is_locked`),
  KEY `idx_phone` (`client_phone`),
  KEY `idx_location` (`location_id`),
  CONSTRAINT `entries_ibfk_1` FOREIGN KEY (`registrar_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `entries_ibfk_2` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`),
  CONSTRAINT `entries_ibfk_3` FOREIGN KEY (`education_level_id`) REFERENCES `education_levels` (`education_level_id`),
  CONSTRAINT `entries_ibfk_4` FOREIGN KEY (`referral_source_id`) REFERENCES `referral_sources` (`referral_source_id`),
  CONSTRAINT `entries_ibfk_5` FOREIGN KEY (`job_title_id`) REFERENCES `job_titles` (`job_title_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='job_title_id now represents primary job title, see client_job_titles for all job titles';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entries`
--

LOCK TABLES `entries` WRITE;
/*!40000 ALTER TABLE `entries` DISABLE KEYS */;
INSERT INTO `entries` VALUES (1,'2025-07-05','day',2,'TEST test1',23,'+25078876543','cccc@gg.com',14,11,23,'male',9,'2025-07-08',0,'2025-07-05 14:22:51','2025-07-06 18:35:16'),(2,'2025-07-05','morning',1,'Test Client',1,'+250788123456','test@example.com',1,1,25,'male',41,'2025-07-12',0,'2025-07-05 14:50:37','2025-07-06 02:29:59'),(3,'2025-06-13','day',2,'Jane Smith',2,'+250788234567','jane@example.com',2,4,28,'female',5,'2025-06-18',0,'2025-07-05 22:42:46','2025-07-06 17:14:55'),(4,'2025-06-18','day',2,'Bob Johnson',4,'+250788345678','bob@example.com',4,3,32,'male',4,'2025-06-23',0,'2025-07-05 22:42:46','2025-07-05 22:42:46'),(5,'2025-06-21','day',2,'Alice Brown',1,'+250788456789','alice@example.com',5,2,24,'female',1,'2025-06-26',0,'2025-07-05 22:42:47','2025-07-06 14:17:54'),(6,'2025-06-21','day',3,'Charlie Wilson',1,'+250788567890','charlie@example.com',3,2,29,'male',5,'2025-06-26',0,'2025-07-05 22:42:47','2025-07-05 22:42:47'),(7,'2025-06-26','day',2,'Diana Davis',5,'+250788678901','diana@example.com',3,3,26,'female',5,'2025-07-01',0,'2025-07-05 22:42:47','2025-07-07 13:39:57'),(8,'2025-06-09','day',3,'Frank Miller',5,'+250788789012','frank@example.com',1,2,35,'male',1,'2025-06-14',0,'2025-07-05 22:42:47','2025-07-05 22:42:47'),(9,'2025-06-20','day',3,'Grace Taylor',5,'+250788890123','grace@example.com',2,4,23,'female',3,'2025-06-25',0,'2025-07-05 22:42:47','2025-07-05 22:42:47'),(11,'2025-07-06','day',2,'test again',13,'+250788123400','again@hh.dsv',7,32,22,'male',2,'2025-07-11',0,'2025-07-06 16:54:08','2025-07-06 16:54:08'),(12,'2025-05-08','day',6,'Mutuyimana Dany',23,'+250793121838','',2,32,18,'male',9,'2025-05-13',0,'2025-07-07 14:19:01','2025-07-07 14:44:17'),(24,'2025-03-01','day',6,'Gasana Elisa',4,'+250788851540','',18,32,24,'male',5,'2025-03-06',0,'2025-07-07 15:30:36','2025-07-07 15:30:36'),(25,'2025-03-17','day',6,'turatimana j de paix',20,'+250780000011','',17,3,23,'male',93,'2025-03-22',0,'2025-07-07 15:40:59','2025-07-07 15:40:59'),(26,'2025-03-17','day',6,'mugiraneza protaigene',23,'+250781111111','',17,3,24,'male',31,'2025-03-22',0,'2025-07-07 15:45:12','2025-07-07 15:51:42'),(27,'2025-03-17','day',6,'Nishimwe Franciine',23,'+250788333333','',17,3,26,'female',11,'2025-03-22',0,'2025-07-07 15:54:48','2025-07-07 15:55:45');
/*!40000 ALTER TABLE `entries` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER create_entry_notification
AFTER INSERT ON entries
FOR EACH ROW
BEGIN
    INSERT INTO notifications (notification_type, related_id, registrar_id)
    VALUES ('new_entry', NEW.entry_id, NEW.registrar_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `followups`
--

DROP TABLE IF EXISTS `followups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `followups` (
  `followup_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_id` int(11) NOT NULL,
  `followup_date` date NOT NULL,
  `shift` enum('morning','day','night') NOT NULL,
  `registrar_id` int(11) NOT NULL,
  `registration_status` varchar(100) DEFAULT 'pending',
  `user_role` enum('candidate','employer') NOT NULL DEFAULT 'candidate',
  `followup_payment` decimal(10,2) DEFAULT 0.00,
  `payment_status` enum('paid','half','unpaid') DEFAULT 'unpaid',
  `followup_comment` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`followup_id`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_followup_date` (`followup_date`),
  KEY `idx_registrar` (`registrar_id`),
  KEY `idx_status` (`registration_status`),
  CONSTRAINT `followups_ibfk_1` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `followups_ibfk_2` FOREIGN KEY (`registrar_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `followups`
--

LOCK TABLES `followups` WRITE;
/*!40000 ALTER TABLE `followups` DISABLE KEYS */;
INSERT INTO `followups` VALUES (1,2,'2025-07-05','morning',1,'pending','candidate',0.00,'unpaid','Initial registration - payment pending','2025-07-05 14:50:37'),(2,2,'2025-06-29','day',2,'pending','',32543.00,'paid','Sample followup comment for testing','2025-07-05 22:43:52'),(3,2,'2025-06-17','day',2,'pending','',2883.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:52'),(4,2,'2025-06-17','day',3,'not_registered','',38789.00,'paid','Sample followup comment for testing','2025-07-05 22:43:52'),(5,3,'2025-06-17','day',2,'registered','',82194.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(6,3,'2025-06-28','day',3,'pending','',35461.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(7,3,'2025-06-15','day',2,'pending','',66961.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(8,4,'2025-07-02','day',2,'registered','',71839.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(9,5,'2025-06-15','day',2,'pending','',78012.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(10,5,'2025-06-18','day',3,'pending','',85303.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(11,6,'2025-06-30','day',3,'registered','',23378.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(12,6,'2025-06-28','day',2,'pending','',64907.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(13,7,'2025-06-20','day',3,'registered','',10664.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(14,7,'2025-06-29','day',2,'pending','',15905.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(15,7,'2025-07-01','day',2,'registered','',48318.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(16,8,'2025-06-15','day',2,'not_registered','',82771.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(17,9,'2025-06-16','day',3,'not_registered','',7991.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(18,9,'2025-06-21','day',2,'registered','',49903.00,'unpaid','Sample followup comment for testing','2025-07-05 22:43:53'),(19,9,'2025-06-20','day',3,'registered','',11735.00,'paid','Sample followup comment for testing','2025-07-05 22:43:53'),(20,1,'2025-07-06','morning',2,'interested','candidate',0.00,'unpaid','testing','2025-07-06 18:35:16');
/*!40000 ALTER TABLE `followups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_posts`
--

DROP TABLE IF EXISTS `job_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_posts` (
  `job_post_id` int(11) NOT NULL AUTO_INCREMENT,
  `post_date` date NOT NULL,
  `employer_name` varchar(150) NOT NULL,
  `job_title` varchar(150) NOT NULL,
  `job_category` enum('skilled','unskilled','professional') NOT NULL,
  `contract_type` enum('full_time','part_time','both') NOT NULL,
  `job_location` varchar(150) NOT NULL,
  `preferred_gender` enum('male','female','both') DEFAULT 'both',
  `offered_salary` varchar(100) DEFAULT NULL,
  `required_education` enum('none','primary','secondary','tvet','university') DEFAULT 'none',
  `employer_contact` varchar(20) NOT NULL,
  `application_deadline` date NOT NULL,
  `job_status` enum('open','closed') DEFAULT 'open',
  `number_of_positions` int(11) DEFAULT 1,
  `job_description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`job_post_id`),
  KEY `idx_post_date` (`post_date`),
  KEY `idx_status` (`job_status`),
  KEY `idx_deadline` (`application_deadline`),
  KEY `idx_category` (`job_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_posts`
--

LOCK TABLES `job_posts` WRITE;
/*!40000 ALTER TABLE `job_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_titles`
--

DROP TABLE IF EXISTS `job_titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_titles` (
  `job_title_id` int(11) NOT NULL AUTO_INCREMENT,
  `title_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`job_title_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=124 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_titles`
--

LOCK TABLES `job_titles` WRITE;
/*!40000 ALTER TABLE `job_titles` DISABLE KEYS */;
INSERT INTO `job_titles` VALUES (1,'Office Assistant',1,'2025-07-05 09:18:31'),(2,'Data Entry Clerk',1,'2025-07-05 09:18:31'),(3,'Customer Service Representative',1,'2025-07-05 09:18:31'),(4,'Sales Representative',1,'2025-07-05 09:18:31'),(5,'Accountant',1,'2025-07-05 09:18:31'),(6,'Teacher',1,'2025-07-05 09:18:31'),(7,'Driver',1,'2025-07-05 09:18:31'),(8,'Security Guard',1,'2025-07-05 09:18:31'),(9,'Cleaner',1,'2025-07-05 09:18:31'),(10,'Cook',1,'2025-07-05 09:18:31'),(11,'Waiter/Waitress',1,'2025-07-05 09:18:31'),(12,'Receptionist',1,'2025-07-05 09:18:31'),(13,'Mechanic',1,'2025-07-05 09:18:31'),(14,'Electrician',1,'2025-07-05 09:18:31'),(15,'Plumber',1,'2025-07-05 09:18:31'),(16,'Tailor',1,'2025-07-05 09:18:31'),(17,'Hair Dresser',1,'2025-07-05 09:18:31'),(18,'Photographer',1,'2025-07-05 09:18:31'),(19,'Construction Worker',1,'2025-07-05 09:18:31'),(20,'Farm Worker',1,'2025-07-05 09:18:31'),(21,'Shop Attendant',1,'2025-07-05 09:18:31'),(22,'Cashier',1,'2025-07-05 09:18:31'),(23,'IT Support',1,'2025-07-05 09:18:31'),(24,'Marketing Assistant',1,'2025-07-05 09:18:31'),(25,'Administrative Assistant',1,'2025-07-05 09:18:31'),(26,'Software Developer',1,'2025-07-05 10:29:45'),(27,'Web Developer',1,'2025-07-05 10:29:45'),(28,'Mobile App Developer',1,'2025-07-05 10:29:45'),(29,'Database Administrator',1,'2025-07-05 10:29:45'),(30,'Network Engineer',1,'2025-07-05 10:29:45'),(31,'IT Support Specialist',1,'2025-07-05 10:29:45'),(32,'Cybersecurity Specialist',1,'2025-07-05 10:29:45'),(33,'Data Analyst',1,'2025-07-05 10:29:45'),(34,'Digital Marketing Specialist',1,'2025-07-05 10:29:45'),(35,'Graphic Designer',1,'2025-07-05 10:29:45'),(36,'UI/UX Designer',1,'2025-07-05 10:29:45'),(37,'Video Editor',1,'2025-07-05 10:29:45'),(38,'Content Creator',1,'2025-07-05 10:29:45'),(39,'Social Media Manager',1,'2025-07-05 10:29:45'),(40,'SEO Specialist',1,'2025-07-05 10:29:45'),(41,'Nurse',1,'2025-07-05 10:29:45'),(42,'Medical Assistant',1,'2025-07-05 10:29:45'),(43,'Pharmacy Technician',1,'2025-07-05 10:29:45'),(44,'Laboratory Technician',1,'2025-07-05 10:29:45'),(45,'Radiologic Technician',1,'2025-07-05 10:29:45'),(46,'Physical Therapist',1,'2025-07-05 10:29:45'),(47,'Occupational Therapist',1,'2025-07-05 10:29:45'),(48,'Dental Assistant',1,'2025-07-05 10:29:45'),(49,'Medical Secretary',1,'2025-07-05 10:29:45'),(50,'Health Educator',1,'2025-07-05 10:29:45'),(51,'Primary School Teacher',1,'2025-07-05 10:29:45'),(52,'Secondary School Teacher',1,'2025-07-05 10:29:45'),(53,'University Lecturer',1,'2025-07-05 10:29:45'),(54,'Vocational Trainer',1,'2025-07-05 10:29:45'),(55,'Language Instructor',1,'2025-07-05 10:29:45'),(56,'Computer Instructor',1,'2025-07-05 10:29:45'),(57,'Skills Trainer',1,'2025-07-05 10:29:45'),(58,'Education Coordinator',1,'2025-07-05 10:29:45'),(59,'School Administrator',1,'2025-07-05 10:29:45'),(60,'Librarian',1,'2025-07-05 10:29:45'),(61,'Business Analyst',1,'2025-07-05 10:29:45'),(62,'Financial Analyst',1,'2025-07-05 10:29:45'),(63,'Loan Officer',1,'2025-07-05 10:29:45'),(64,'Insurance Agent',1,'2025-07-05 10:29:45'),(65,'Real Estate Agent',1,'2025-07-05 10:29:45'),(66,'Investment Advisor',1,'2025-07-05 10:29:45'),(67,'Tax Consultant',1,'2025-07-05 10:29:45'),(68,'Audit Assistant',1,'2025-07-05 10:29:45'),(69,'Procurement Officer',1,'2025-07-05 10:29:45'),(70,'Supply Chain Coordinator',1,'2025-07-05 10:29:45'),(71,'Hotel Manager',1,'2025-07-05 10:29:45'),(72,'Restaurant Manager',1,'2025-07-05 10:29:45'),(73,'Chef',1,'2025-07-05 10:29:45'),(74,'Sous Chef',1,'2025-07-05 10:29:45'),(75,'Bartender',1,'2025-07-05 10:29:45'),(76,'Tour Guide',1,'2025-07-05 10:29:45'),(77,'Travel Agent',1,'2025-07-05 10:29:45'),(78,'Event Coordinator',1,'2025-07-05 10:29:45'),(79,'Catering Manager',1,'2025-07-05 10:29:45'),(80,'Front Desk Agent',1,'2025-07-05 10:29:45'),(81,'Truck Driver',1,'2025-07-05 10:29:45'),(82,'Taxi Driver',1,'2025-07-05 10:29:45'),(83,'Bus Driver',1,'2025-07-05 10:29:45'),(84,'Delivery Driver',1,'2025-07-05 10:29:45'),(85,'Logistics Coordinator',1,'2025-07-05 10:29:45'),(86,'Warehouse Manager',1,'2025-07-05 10:29:45'),(87,'Shipping Clerk',1,'2025-07-05 10:29:45'),(88,'Fleet Manager',1,'2025-07-05 10:29:45'),(89,'Transportation Coordinator',1,'2025-07-05 10:29:45'),(90,'Courier',1,'2025-07-05 10:29:45'),(91,'Farm Manager',1,'2025-07-05 10:29:45'),(92,'Agricultural Extension Officer',1,'2025-07-05 10:29:45'),(93,'Veterinarian',1,'2025-07-05 10:29:45'),(94,'Animal Husbandry Specialist',1,'2025-07-05 10:29:45'),(95,'Crop Specialist',1,'2025-07-05 10:29:45'),(96,'Irrigation Technician',1,'2025-07-05 10:29:45'),(97,'Environmental Officer',1,'2025-07-05 10:29:45'),(98,'Conservation Officer',1,'2025-07-05 10:29:45'),(99,'Forestry Technician',1,'2025-07-05 10:29:45'),(100,'Fisheries Officer',1,'2025-07-05 10:29:45'),(101,'Production Supervisor',1,'2025-07-05 10:29:45'),(102,'Quality Control Inspector',1,'2025-07-05 10:29:45'),(103,'Machine Operator',1,'2025-07-05 10:29:45'),(104,'Assembly Line Worker',1,'2025-07-05 10:29:45'),(105,'Maintenance Technician',1,'2025-07-05 10:29:45'),(106,'Production Planner',1,'2025-07-05 10:29:45'),(107,'Inventory Clerk',1,'2025-07-05 10:29:45'),(108,'Packaging Specialist',1,'2025-07-05 10:29:45'),(109,'Safety Officer',1,'2025-07-05 10:29:45'),(110,'Equipment Operator',1,'2025-07-05 10:29:45'),(111,'Others',1,'2025-07-05 10:29:45'),(112,'others',1,'2025-07-05 10:34:59'),(113,'others',1,'0000-00-00 00:00:00'),(114,'Project Manager',1,'2025-07-05 22:42:45'),(115,'Marketing Specialist',1,'2025-07-05 22:42:45'),(116,'Customer Service',1,'2025-07-05 22:42:45'),(117,'HR Officer',1,'2025-07-05 22:42:46'),(118,'ikiyede',1,'2025-07-07 14:34:36'),(119,'chef',1,'2025-07-07 14:35:09'),(120,'igifundi',1,'2025-07-07 14:35:23'),(121,'barister',1,'2025-07-07 14:35:49'),(122,'hospitarity',1,'2025-07-07 15:55:01'),(123,'hospitarity',1,'2025-07-07 15:55:31');
/*!40000 ALTER TABLE `job_titles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `locations` (
  `location_id` int(11) NOT NULL AUTO_INCREMENT,
  `district_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`location_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,'Kigali',1,'2025-07-05 09:18:31'),(2,'Nyarugenge',1,'2025-07-05 09:18:31'),(3,'Gasabo',1,'2025-07-05 09:18:31'),(4,'Kicukiro',1,'2025-07-05 09:18:31'),(5,'Nyanza',1,'2025-07-05 09:18:31'),(6,'Gisagara',1,'2025-07-05 09:18:31'),(7,'Nyamagabe',1,'2025-07-05 09:18:31'),(8,'Nyaruguru',1,'2025-07-05 09:18:31'),(9,'Huye',1,'2025-07-05 09:18:31'),(10,'Kamonyi',1,'2025-07-05 09:18:31'),(11,'Muhanga',1,'2025-07-05 09:18:31'),(12,'Ruhango',1,'2025-07-05 09:18:31'),(13,'Bugesera',1,'2025-07-05 09:18:31'),(14,'Ngoma',1,'2025-07-05 09:18:31'),(15,'Kirehe',1,'2025-07-05 09:18:31'),(16,'Rwamagana',1,'2025-07-05 09:18:31'),(17,'Kayonza',1,'2025-07-05 09:18:31'),(18,'Gatsibo',1,'2025-07-05 09:18:31'),(19,'Nyagatare',1,'2025-07-05 09:18:31'),(20,'Gicumbi',1,'2025-07-05 09:18:31'),(21,'Rulindo',1,'2025-07-05 09:18:31'),(22,'Gakenke',1,'2025-07-05 09:18:31'),(23,'Musanze',1,'2025-07-05 09:18:31'),(24,'Burera',1,'2025-07-05 09:18:31'),(25,'Rubavu',1,'2025-07-05 09:18:31'),(26,'Nyabihu',1,'2025-07-05 09:18:31'),(27,'Ngororero',1,'2025-07-05 09:18:31'),(28,'Rusizi',1,'2025-07-05 09:18:31'),(29,'Nyamasheke',1,'2025-07-05 09:18:31'),(30,'Karongi',1,'2025-07-05 09:18:31');
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_type` enum('new_entry','followup_due','new_complaint','payment_received') NOT NULL,
  `related_id` int(11) NOT NULL,
  `registrar_id` int(11) DEFAULT NULL,
  `seen_by_admin` tinyint(1) DEFAULT 0,
  `notified_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`notification_id`),
  KEY `registrar_id` (`registrar_id`),
  KEY `idx_type` (`notification_type`),
  KEY `idx_seen` (`seen_by_admin`),
  KEY `idx_notified_at` (`notified_at`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`registrar_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'new_entry',1,2,0,'2025-07-05 14:22:51'),(2,'new_entry',2,1,0,'2025-07-05 14:50:37'),(3,'new_entry',3,2,0,'2025-07-05 22:42:46'),(4,'new_entry',4,2,0,'2025-07-05 22:42:46'),(5,'new_entry',5,2,0,'2025-07-05 22:42:47'),(6,'new_entry',6,3,0,'2025-07-05 22:42:47'),(7,'new_entry',7,2,0,'2025-07-05 22:42:47'),(8,'new_entry',8,3,0,'2025-07-05 22:42:47'),(9,'new_entry',9,3,0,'2025-07-05 22:42:47'),(10,'payment_received',2,1,0,'2025-07-06 09:15:00'),(11,'payment_received',1,1,0,'2025-07-06 11:33:56'),(12,'payment_received',3,2,0,'2025-07-06 13:33:54'),(13,'new_entry',11,2,0,'2025-07-06 16:54:08'),(14,'payment_received',4,2,0,'2025-07-06 16:54:29'),(15,'payment_received',5,2,0,'2025-07-06 16:55:31'),(16,'payment_received',6,2,0,'2025-07-06 17:04:46'),(17,'payment_received',7,2,0,'2025-07-06 17:49:46'),(18,'payment_received',8,2,0,'2025-07-06 17:51:02'),(19,'payment_received',9,2,0,'2025-07-07 13:39:33'),(20,'new_entry',12,6,0,'2025-07-07 14:19:01'),(21,'payment_received',10,6,0,'2025-07-07 14:19:28'),(22,'new_entry',24,6,0,'2025-07-07 15:30:36'),(23,'new_entry',25,6,0,'2025-07-07 15:40:59'),(24,'new_entry',26,6,0,'2025-07-07 15:45:12'),(25,'new_entry',27,6,0,'2025-07-07 15:54:48');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payment_methods` (
  `method_id` int(11) NOT NULL AUTO_INCREMENT,
  `method_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`method_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

LOCK TABLES `payment_methods` WRITE;
/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
INSERT INTO `payment_methods` VALUES (1,'Cash',1,'2025-07-05 09:18:31'),(2,'MTN Mobile Money',1,'2025-07-05 09:18:31'),(3,'Airtel Money',1,'2025-07-05 09:18:31'),(4,'Bank Transfer',1,'2025-07-05 09:18:31'),(5,'Tigo Cash',1,'2025-07-05 09:18:31'),(6,'Credit Card',1,'2025-07-05 09:18:31'),(7,'Cheque',1,'2025-07-05 09:18:31'),(8,'Bank Card',1,'2025-07-05 10:29:45'),(9,'Mobile Banking',1,'2025-07-05 10:29:45'),(10,'Online Transfer',1,'2025-07-05 10:29:45'),(11,'Western Union',1,'2025-07-05 10:29:45'),(12,'MoneyGram',1,'2025-07-05 10:29:45'),(13,'Inyama',1,'2025-07-05 10:29:45'),(14,'Others',1,'2025-07-05 10:29:45'),(15,'Mobile Money',1,'2025-07-05 22:42:46');
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_plans`
--

DROP TABLE IF EXISTS `payment_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payment_plans` (
  `plan_id` int(11) NOT NULL AUTO_INCREMENT,
  `entry_id` int(11) NOT NULL,
  `payment_type` enum('one_time','installment') NOT NULL DEFAULT 'one_time',
  `total_due` decimal(10,2) NOT NULL,
  `due_date` date NOT NULL,
  `created_by` int(11) NOT NULL,
  `is_settled` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`plan_id`),
  KEY `created_by` (`created_by`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_due_date` (`due_date`),
  KEY `idx_settled` (`is_settled`),
  CONSTRAINT `payment_plans_ibfk_1` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `payment_plans_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_plans`
--

LOCK TABLES `payment_plans` WRITE;
/*!40000 ALTER TABLE `payment_plans` DISABLE KEYS */;
INSERT INTO `payment_plans` VALUES (1,2,'one_time',50000.00,'2025-08-04',1,0,'2025-07-05 14:50:38','2025-07-05 14:50:38'),(2,1,'one_time',20000.00,'2025-08-05',1,0,'2025-07-06 11:33:29','2025-07-06 11:33:29'),(3,5,'one_time',50000.00,'2025-08-05',1,1,'2025-07-06 13:29:44','2025-07-06 17:04:46'),(4,11,'one_time',20000.00,'2025-08-05',2,1,'2025-07-06 16:54:08','2025-07-06 16:55:31'),(5,7,'one_time',20000.00,'2025-08-05',2,0,'2025-07-06 17:10:33','2025-07-07 13:39:57'),(6,3,'one_time',20000.00,'2025-08-05',2,0,'2025-07-06 17:14:56','2025-07-06 17:14:56'),(7,12,'one_time',1000.00,'2025-08-06',6,1,'2025-07-07 14:19:01','2025-07-07 14:44:17'),(8,24,'installment',0.00,'2025-07-07',6,0,'2025-07-07 15:30:36','2025-07-07 15:30:36'),(9,25,'one_time',1000.00,'2025-08-06',6,0,'2025-07-07 15:40:59','2025-07-07 15:40:59'),(10,26,'one_time',0.00,'2025-08-07',6,0,'2025-07-07 15:45:12','2025-07-07 15:51:42'),(11,27,'one_time',0.00,'2025-08-06',6,0,'2025-07-07 15:54:48','2025-07-07 15:55:46');
/*!40000 ALTER TABLE `payment_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_transactions`
--

DROP TABLE IF EXISTS `payment_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payment_transactions` (
  `transaction_id` int(11) NOT NULL AUTO_INCREMENT,
  `plan_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `method_id` int(11) NOT NULL,
  `received_by` int(11) NOT NULL,
  `receipt_number` varchar(100) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`transaction_id`),
  KEY `method_id` (`method_id`),
  KEY `idx_plan` (`plan_id`),
  KEY `idx_entry` (`entry_id`),
  KEY `idx_payment_date` (`payment_date`),
  KEY `idx_received_by` (`received_by`),
  CONSTRAINT `payment_transactions_ibfk_1` FOREIGN KEY (`plan_id`) REFERENCES `payment_plans` (`plan_id`) ON DELETE CASCADE,
  CONSTRAINT `payment_transactions_ibfk_2` FOREIGN KEY (`entry_id`) REFERENCES `entries` (`entry_id`) ON DELETE CASCADE,
  CONSTRAINT `payment_transactions_ibfk_3` FOREIGN KEY (`method_id`) REFERENCES `payment_methods` (`method_id`),
  CONSTRAINT `payment_transactions_ibfk_4` FOREIGN KEY (`received_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_transactions`
--

LOCK TABLES `payment_transactions` WRITE;
/*!40000 ALTER TABLE `payment_transactions` DISABLE KEYS */;
INSERT INTO `payment_transactions` VALUES (1,1,2,'2025-07-06',20000.00,3,1,NULL,NULL,'2025-07-06 09:15:00'),(2,2,1,'2025-07-06',12000.00,8,1,NULL,NULL,'2025-07-06 11:33:56'),(3,3,5,'2025-07-06',12000.00,2,2,'HUUZA-20250706-0005-1751801634','','2025-07-06 13:33:54'),(4,4,11,'2025-07-06',10000.00,15,2,'HUUZA-20250706-0011-1751813669','','2025-07-06 16:54:29'),(5,4,11,'2025-07-06',10000.00,15,2,'HUUZA-20250706-0011-1751813731','','2025-07-06 16:55:31'),(6,3,5,'2025-07-06',38000.00,15,2,'HUUZA-20250706-0005-1751814286','','2025-07-06 17:04:46'),(7,5,7,'2025-07-06',2000.00,15,2,'HUUZA-20250706-0007-1751816986','','2025-07-06 17:49:46'),(8,2,1,'2025-07-06',5000.00,9,2,'HUUZA-20250706-0001-1751817062','','2025-07-06 17:51:02'),(9,5,7,'2025-07-07',5000.00,5,2,'HUUZA-20250707-0007-1751888373','','2025-07-07 13:39:33'),(10,7,12,'2025-07-07',1000.00,14,6,'HUUZA-20250707-0012-1751890768','','2025-07-07 14:19:28');
/*!40000 ALTER TABLE `payment_transactions` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER update_payment_plan_settlement
AFTER INSERT ON payment_transactions
FOR EACH ROW
BEGIN
    DECLARE total_paid DECIMAL(10,2);
    DECLARE total_due DECIMAL(10,2);

    SELECT SUM(amount_paid) INTO total_paid
    FROM payment_transactions
    WHERE plan_id = NEW.plan_id;

    SELECT total_due INTO total_due
    FROM payment_plans
    WHERE plan_id = NEW.plan_id;

    IF total_paid >= total_due THEN
        UPDATE payment_plans
        SET is_settled = TRUE
        WHERE plan_id = NEW.plan_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `referral_sources`
--

DROP TABLE IF EXISTS `referral_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `referral_sources` (
  `referral_source_id` int(11) NOT NULL AUTO_INCREMENT,
  `source_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`referral_source_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referral_sources`
--

LOCK TABLES `referral_sources` WRITE;
/*!40000 ALTER TABLE `referral_sources` DISABLE KEYS */;
INSERT INTO `referral_sources` VALUES (1,'Social Media',1,'2025-07-05 09:18:31'),(2,'Friend/Family',1,'2025-07-05 09:18:31'),(3,'Radio Advertisement',1,'2025-07-05 09:18:31'),(4,'TV Advertisement',1,'2025-07-05 09:18:31'),(5,'Newspaper',1,'2025-07-05 09:18:31'),(6,'Website',1,'2025-07-05 09:18:31'),(7,'Walk-in',1,'2025-07-05 09:18:31'),(8,'Community Leader',1,'2025-07-05 09:18:31'),(9,'Government Office',1,'2025-07-05 09:18:31'),(10,'NGO/Organization',1,'2025-07-05 09:18:31'),(11,'Others',1,'2025-07-05 10:29:44'),(12,'WhatsApp',1,'2025-07-05 10:29:44'),(13,'Facebook',1,'2025-07-05 10:29:44'),(14,'Instagram',1,'2025-07-05 10:29:44'),(15,'Twitter',1,'2025-07-05 10:29:44'),(16,'LinkedIn',1,'2025-07-05 10:29:44'),(17,'YouTube',1,'2025-07-05 10:29:44'),(18,'TikTok',1,'2025-07-05 10:29:44'),(19,'Google Search',1,'2025-07-05 10:29:44'),(20,'Job Fair',1,'2025-07-05 10:29:44'),(21,'Employment Agency',1,'2025-07-05 10:29:44'),(22,'School/University',1,'2025-07-05 10:29:44'),(23,'Church/Religious Organization',1,'2025-07-05 10:29:44'),(24,'Cooperative/Association',1,'2025-07-05 10:29:44'),(25,'Previous Client Referral',1,'2025-07-05 10:29:44'),(26,'Employer Referral',1,'2025-07-05 10:29:44'),(27,'Flyer/Poster',1,'2025-07-05 10:29:44'),(28,'SMS/Text Message',1,'2025-07-05 10:29:44'),(29,'Email',1,'2025-07-05 10:29:44'),(30,'Phone Call',1,'2025-07-05 10:29:44'),(31,'Direct Visit',1,'2025-07-05 10:29:44'),(32,'Radio',1,'2025-07-05 22:42:46'),(33,'TV',1,'2025-07-05 22:42:46'),(34,'Other',1,'2025-07-05 22:42:46');
/*!40000 ALTER TABLE `referral_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skills`
--

DROP TABLE IF EXISTS `skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `skills` (
  `skill_id` int(11) NOT NULL AUTO_INCREMENT,
  `skill_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`skill_id`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skills`
--

LOCK TABLES `skills` WRITE;
/*!40000 ALTER TABLE `skills` DISABLE KEYS */;
INSERT INTO `skills` VALUES (1,'Computer Skills',1,'2025-07-05 09:18:31'),(2,'Microsoft Office',1,'2025-07-05 09:18:31'),(3,'Data Entry',1,'2025-07-05 09:18:31'),(4,'Customer Service',1,'2025-07-05 09:18:31'),(5,'Sales',1,'2025-07-05 09:18:31'),(6,'Marketing',1,'2025-07-05 09:18:31'),(7,'Accounting',1,'2025-07-05 09:18:31'),(8,'Teaching',1,'2025-07-05 09:18:31'),(9,'Driving',1,'2025-07-05 09:18:31'),(10,'Construction',1,'2025-07-05 09:18:31'),(11,'Tailoring',1,'2025-07-05 09:18:31'),(12,'Cooking',1,'2025-07-05 09:18:31'),(13,'Cleaning',1,'2025-07-05 09:18:31'),(14,'Security',1,'2025-07-05 09:18:31'),(15,'Agriculture',1,'2025-07-05 09:18:31'),(16,'Mechanic',1,'2025-07-05 09:18:31'),(17,'Electrical Work',1,'2025-07-05 09:18:31'),(18,'Plumbing',1,'2025-07-05 09:18:31'),(19,'Hair Dressing',1,'2025-07-05 09:18:31'),(20,'Photography',1,'2025-07-05 09:18:31'),(21,'Others',1,'2025-07-05 10:29:44'),(22,'Web Development',1,'2025-07-05 10:29:45'),(23,'Mobile App Development',1,'2025-07-05 10:29:45'),(24,'Database Management',1,'2025-07-05 10:29:45'),(25,'Network Administration',1,'2025-07-05 10:29:45'),(26,'Graphic Design',1,'2025-07-05 10:29:45'),(27,'Video Editing',1,'2025-07-05 10:29:45'),(28,'Social Media Management',1,'2025-07-05 10:29:45'),(29,'Digital Marketing',1,'2025-07-05 10:29:45'),(30,'SEO/SEM',1,'2025-07-05 10:29:45'),(31,'Content Writing',1,'2025-07-05 10:29:45'),(32,'Translation Services',1,'2025-07-05 10:29:45'),(33,'Data Analysis',1,'2025-07-05 10:29:45'),(34,'Project Management',1,'2025-07-05 10:29:45'),(35,'Quality Assurance',1,'2025-07-05 10:29:45'),(36,'Technical Support',1,'2025-07-05 10:29:45'),(37,'Welding',1,'2025-07-05 10:29:45'),(38,'Carpentry',1,'2025-07-05 10:29:45'),(39,'Masonry',1,'2025-07-05 10:29:45'),(40,'Painting',1,'2025-07-05 10:29:45'),(41,'Roofing',1,'2025-07-05 10:29:45'),(42,'Tiling',1,'2025-07-05 10:29:45'),(43,'Landscaping',1,'2025-07-05 10:29:45'),(44,'Gardening',1,'2025-07-05 10:29:45'),(45,'Auto Repair',1,'2025-07-05 10:29:45'),(46,'Motorcycle Repair',1,'2025-07-05 10:29:45'),(47,'Bicycle Repair',1,'2025-07-05 10:29:45'),(48,'Electronics Repair',1,'2025-07-05 10:29:45'),(49,'Phone Repair',1,'2025-07-05 10:29:45'),(50,'Computer Repair',1,'2025-07-05 10:29:45'),(51,'Appliance Repair',1,'2025-07-05 10:29:45'),(52,'Housekeeping',1,'2025-07-05 10:29:45'),(53,'Childcare',1,'2025-07-05 10:29:45'),(54,'Elderly Care',1,'2025-07-05 10:29:45'),(55,'Pet Care',1,'2025-07-05 10:29:45'),(56,'Laundry Services',1,'2025-07-05 10:29:45'),(57,'Ironing',1,'2025-07-05 10:29:45'),(58,'Event Planning',1,'2025-07-05 10:29:45'),(59,'Catering',1,'2025-07-05 10:29:45'),(60,'Baking',1,'2025-07-05 10:29:45'),(61,'Food Preparation',1,'2025-07-05 10:29:45'),(62,'Restaurant Service',1,'2025-07-05 10:29:45'),(63,'Bar Service',1,'2025-07-05 10:29:45'),(64,'Hotel Management',1,'2025-07-05 10:29:45'),(65,'Tour Guide',1,'2025-07-05 10:29:45'),(66,'Transportation',1,'2025-07-05 10:29:45'),(67,'Bookkeeping',1,'2025-07-05 10:29:45'),(68,'Inventory Management',1,'2025-07-05 10:29:45'),(69,'Retail Sales',1,'2025-07-05 10:29:45'),(70,'Wholesale Trading',1,'2025-07-05 10:29:45'),(71,'Import/Export',1,'2025-07-05 10:29:45'),(72,'Supply Chain',1,'2025-07-05 10:29:45'),(73,'Procurement',1,'2025-07-05 10:29:45'),(74,'Human Resources',1,'2025-07-05 10:29:45'),(75,'Training & Development',1,'2025-07-05 10:29:45'),(76,'Public Relations',1,'2025-07-05 10:29:45'),(77,'Event Management',1,'2025-07-05 10:29:45'),(78,'Business Development',1,'2025-07-05 10:29:45'),(79,'Consulting',1,'2025-07-05 10:29:45'),(80,'Legal Services',1,'2025-07-05 10:29:45'),(81,'Financial Services',1,'2025-07-05 10:29:45'),(82,'Music Performance',1,'2025-07-05 10:29:45'),(83,'Music Production',1,'2025-07-05 10:29:45'),(84,'Dance',1,'2025-07-05 10:29:45'),(85,'Acting',1,'2025-07-05 10:29:45'),(86,'Writing',1,'2025-07-05 10:29:45'),(87,'Journalism',1,'2025-07-05 10:29:45'),(88,'Broadcasting',1,'2025-07-05 10:29:45'),(89,'Art & Crafts',1,'2025-07-05 10:29:45'),(90,'Fashion Design',1,'2025-07-05 10:29:45'),(91,'Interior Design',1,'2025-07-05 10:29:45'),(92,'Architecture',1,'2025-07-05 10:29:45'),(93,'Film Making',1,'2025-07-05 10:29:45'),(94,'Animation',1,'2025-07-05 10:29:45'),(95,'Voice Over',1,'2025-07-05 10:29:45'),(96,'Public Speaking',1,'2025-07-05 10:29:45'),(97,'Nursing',1,'2025-07-05 10:29:45'),(98,'Medical Assistant',1,'2025-07-05 10:29:45'),(99,'Pharmacy Assistant',1,'2025-07-05 10:29:45'),(100,'Laboratory Technician',1,'2025-07-05 10:29:45'),(101,'Physiotherapy',1,'2025-07-05 10:29:45'),(102,'Massage Therapy',1,'2025-07-05 10:29:45'),(103,'Fitness Training',1,'2025-07-05 10:29:45'),(104,'Nutrition Counseling',1,'2025-07-05 10:29:45'),(105,'Mental Health Support',1,'2025-07-05 10:29:45'),(106,'First Aid',1,'2025-07-05 10:29:45'),(107,'Emergency Response',1,'2025-07-05 10:29:45'),(108,'Primary Education',1,'2025-07-05 10:29:45'),(109,'Secondary Education',1,'2025-07-05 10:29:45'),(110,'Vocational Training',1,'2025-07-05 10:29:45'),(111,'Language Teaching',1,'2025-07-05 10:29:45'),(112,'Computer Training',1,'2025-07-05 10:29:45'),(113,'Skills Training',1,'2025-07-05 10:29:45'),(114,'Adult Education',1,'2025-07-05 10:29:45'),(115,'Special Needs Education',1,'2025-07-05 10:29:45'),(116,'Early Childhood Education',1,'2025-07-05 10:29:45'),(117,'Tutoring',1,'2025-07-05 10:29:45'),(118,'Crop Farming',1,'2025-07-05 10:29:45'),(119,'Livestock Management',1,'2025-07-05 10:29:45'),(120,'Poultry Farming',1,'2025-07-05 10:29:45'),(121,'Fish Farming',1,'2025-07-05 10:29:45'),(122,'Beekeeping',1,'2025-07-05 10:29:45'),(123,'Dairy Farming',1,'2025-07-05 10:29:45'),(124,'Organic Farming',1,'2025-07-05 10:29:45'),(125,'Greenhouse Management',1,'2025-07-05 10:29:45'),(126,'Irrigation Systems',1,'2025-07-05 10:29:45'),(127,'Soil Management',1,'2025-07-05 10:29:45'),(128,'Pest Control',1,'2025-07-05 10:29:45'),(129,'Veterinary Services',1,'2025-07-05 10:29:45'),(130,'Environmental Conservation',1,'2025-07-05 10:29:45'),(131,'Waste Management',1,'2025-07-05 10:29:45'),(132,'Renewable Energy',1,'2025-07-05 10:29:45'),(133,'barister',1,'2025-07-07 14:29:32'),(134,'cheff',1,'2025-07-07 14:29:51'),(135,'abafundi',1,'2025-07-07 14:30:16'),(136,'ikiyede',1,'2025-07-07 14:30:32');
/*!40000 ALTER TABLE `skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','registrar') NOT NULL,
  `can_edit_entries` tinyint(1) DEFAULT 1,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `idx_username` (`username`),
  KEY `idx_role` (`role`),
  KEY `idx_active` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin@huuza.com','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin',1,1,'2025-07-05 09:18:31','2025-07-05 09:18:31'),(2,'registrar1','registrar1@huuza.com','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','registrar',1,1,'2025-07-05 09:37:59','2025-07-05 09:37:59'),(3,'registrar2','reg2@huuza.com','$2y$10$p1Dk2m/CN3Ar3qgwDwnUgOBEogpltB45uqROtN.KAZX0QJAwU49sG','registrar',1,1,'2025-07-05 22:42:45','2025-07-06 12:59:24'),(4,'yves','hh@a.baaa','$2y$10$fqpE22t4ehCpRW81Udy28u635E1fBij03HHTU2zrIXPPo6K2GPZC6','registrar',1,1,'2025-07-06 13:08:23','2025-07-06 13:08:23'),(5,'fideline','ishimwefides@gmail.com','$2y$10$23/VmybG9Nzyj5KJYwpqwu2QJf44IWyd9HnRZ9aK1WHSHRE/Nl/iS','admin',1,1,'2025-07-07 14:03:11','2025-07-07 14:03:11'),(6,'mpundu','ishimwefidel@gmail.com','$2y$10$ftUfOdeeODA4eflOiy.42OVi4XZOwexlzbIvwsnDgp9X8nN3N1DDa','registrar',1,1,'2025-07-07 14:15:23','2025-07-07 14:15:23');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `ikibatsi_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ikibatsi_db` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `ikibatsi_db`;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `password` varchar(200) NOT NULL,
  `profile` varchar(300) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='admins';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `tel` varchar(12) NOT NULL,
  `whatsapp` varchar(12) DEFAULT NULL,
  `service` int(10) NOT NULL,
  `notes` text DEFAULT NULL,
  `reply` int(10) NOT NULL,
  PRIMARY KEY (`no`),
  KEY `service` (`service`,`reply`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='requesting';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES (1,'MUHIRE','Jean Claude','muhire@gmail.com','+25073333333','+25078888888',0,'ASAP',3);
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faq`
--

DROP TABLE IF EXISTS `faq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faq` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `question` varchar(1024) NOT NULL,
  `answer` text NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='FAQs';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faq`
--

LOCK TABLES `faq` WRITE;
/*!40000 ALTER TABLE `faq` DISABLE KEYS */;
/*!40000 ALTER TABLE `faq` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hero`
--

DROP TABLE IF EXISTS `hero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hero` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `service` varchar(30) NOT NULL,
  `details` text NOT NULL,
  `blog` varchar(50) NOT NULL,
  PRIMARY KEY (`no`),
  UNIQUE KEY `service` (`service`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='home hero slides ';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hero`
--

LOCK TABLES `hero` WRITE;
/*!40000 ALTER TABLE `hero` DISABLE KEYS */;
/*!40000 ALTER TABLE `hero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partners`
--

DROP TABLE IF EXISTS `partners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `partners` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `logo` varchar(50) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='partnership';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partners`
--

LOCK TABLES `partners` WRITE;
/*!40000 ALTER TABLE `partners` DISABLE KEYS */;
/*!40000 ALTER TABLE `partners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requests`
--

DROP TABLE IF EXISTS `requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `requests` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `tel` int(12) NOT NULL,
  `whatsapp` int(12) DEFAULT NULL,
  `service` int(10) NOT NULL,
  `notes` text DEFAULT NULL,
  `reply` int(10) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='customer requests';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requests`
--

LOCK TABLES `requests` WRITE;
/*!40000 ALTER TABLE `requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `service` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `image` varchar(50) NOT NULL,
  `title` varchar(30) NOT NULL,
  `details` text NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='services card';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stat_count`
--

DROP TABLE IF EXISTS `stat_count`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stat_count` (
  `no` int(11) NOT NULL,
  `projects` int(11) NOT NULL,
  `clients` int(11) NOT NULL,
  `services` int(11) NOT NULL,
  `answers` int(11) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='statistic counts';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stat_count`
--

LOCK TABLES `stat_count` WRITE;
/*!40000 ALTER TABLE `stat_count` DISABLE KEYS */;
/*!40000 ALTER TABLE `stat_count` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonial`
--

DROP TABLE IF EXISTS `testimonial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `testimonial` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `title` varchar(30) NOT NULL,
  `image` varchar(50) NOT NULL,
  `subject` varchar(120) NOT NULL,
  `message` text NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci COMMENT='testimony ';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonial`
--

LOCK TABLES `testimonial` WRITE;
/*!40000 ALTER TABLE `testimonial` DISABLE KEYS */;
/*!40000 ALTER TABLE `testimonial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `ikigugu`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ikigugu` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `ikigugu`;

--
-- Table structure for table `jeanne`
--

DROP TABLE IF EXISTS `jeanne`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jeanne` (
  `pid` int(11) NOT NULL AUTO_INCREMENT,
  `pname` varchar(50) NOT NULL,
  `pprice` int(11) NOT NULL,
  `pquantity` int(11) NOT NULL,
  PRIMARY KEY (`pid`),
  UNIQUE KEY `pname` (`pname`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jeanne`
--

LOCK TABLES `jeanne` WRITE;
/*!40000 ALTER TABLE `jeanne` DISABLE KEYS */;
INSERT INTO `jeanne` VALUES (1,'Apple',600,1400),(2,'Banana',200,1400),(3,'Rice',1200,100),(4,'Avocado',900,10),(5,'Sugarcane',1000,40),(6,'Cucumber',1200,50),(7,'Potatoes',200,14),(8,'Maize',1400,190),(9,'Strawberry',2200,80),(10,'Mango',1600,66),(21,'Tomatoes',200,67),(23,'Oranges',500,200);
/*!40000 ALTER TABLE `jeanne` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `im_app`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `im_app` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `im_app`;

--
-- Table structure for table `game_20_questions`
--

DROP TABLE IF EXISTS `game_20_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `game_20_questions` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(6) unsigned NOT NULL,
  `partner_id` int(6) unsigned NOT NULL,
  `secret_word` varchar(255) NOT NULL,
  `questions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`questions`)),
  `guesses` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`guesses`)),
  `status` varchar(255) NOT NULL DEFAULT 'in_progress',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `partner_id` (`partner_id`),
  CONSTRAINT `game_20_questions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `game_20_questions_ibfk_2` FOREIGN KEY (`partner_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game_20_questions`
--

LOCK TABLES `game_20_questions` WRITE;
/*!40000 ALTER TABLE `game_20_questions` DISABLE KEYS */;
INSERT INTO `game_20_questions` VALUES (1,1,2,'cow',NULL,NULL,'revealed','2025-09-17 10:47:06','2025-09-17 11:04:48'),(2,1,2,'tree',NULL,NULL,'in_progress','2025-09-17 11:04:52','2025-09-17 11:04:52');
/*!40000 ALTER TABLE `game_20_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `game_would_you_rather`
--

DROP TABLE IF EXISTS `game_would_you_rather`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `game_would_you_rather` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user1_id` int(6) unsigned NOT NULL,
  `user2_id` int(6) unsigned NOT NULL,
  `current_question_index` int(6) DEFAULT 0,
  `user1_answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`user1_answers`)),
  `user2_answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`user2_answers`)),
  `status` varchar(255) NOT NULL DEFAULT 'in_progress',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user1_id` (`user1_id`),
  KEY `user2_id` (`user2_id`),
  CONSTRAINT `game_would_you_rather_ibfk_1` FOREIGN KEY (`user1_id`) REFERENCES `users` (`id`),
  CONSTRAINT `game_would_you_rather_ibfk_2` FOREIGN KEY (`user2_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game_would_you_rather`
--

LOCK TABLES `game_would_you_rather` WRITE;
/*!40000 ALTER TABLE `game_would_you_rather` DISABLE KEYS */;
INSERT INTO `game_would_you_rather` VALUES (1,2,1,1,'[\"option1\"]','[\"option1\",\"option2\"]','in_progress','2025-09-16 14:52:37','2025-09-17 10:25:34');
/*!40000 ALTER TABLE `game_would_you_rather` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `games`
--

DROP TABLE IF EXISTS `games`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `games` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `games`
--

LOCK TABLES `games` WRITE;
/*!40000 ALTER TABLE `games` DISABLE KEYS */;
INSERT INTO `games` VALUES (1,'20 Questions','One of you thinks of a person, place, or object. The other has up to 20 yes/no questions to figure it out.'),(2,'Would You Rather','Take turns asking â€œWould you ratherâ€¦?â€ questions.'),(3,'This or That','Throw quick options at her, she has to pick instantly.'),(4,'Two Truths and a Lie','Each person says three statements about themselves (two true, one false). The other guesses which is the lie.');
/*!40000 ALTER TABLE `games` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `links`
--

DROP TABLE IF EXISTS `links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `links` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(6) unsigned DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `links_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `links`
--

LOCK TABLES `links` WRITE;
/*!40000 ALTER TABLE `links` DISABLE KEYS */;
INSERT INTO `links` VALUES (1,5,'www.facebook.com','FB','2025-09-17 09:46:19');
/*!40000 ALTER TABLE `links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notes`
--

DROP TABLE IF EXISTS `notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notes` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(6) unsigned DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `notes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes`
--

LOCK TABLES `notes` WRITE;
/*!40000 ALTER TABLE `notes` DISABLE KEYS */;
INSERT INTO `notes` VALUES (2,5,'<p>hi</p>','2025-09-17 08:51:12'),(3,5,'<p>hello</p>','2025-09-17 09:45:12');
/*!40000 ALTER TABLE `notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pictures`
--

DROP TABLE IF EXISTS `pictures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pictures` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(6) unsigned DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `pictures_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pictures`
--

LOCK TABLES `pictures` WRITE;
/*!40000 ALTER TABLE `pictures` DISABLE KEYS */;
INSERT INTO `pictures` VALUES (1,5,'uploads/images/68ca8c4c76705.jpg','2025-09-17 10:24:12');
/*!40000 ALTER TABLE `pictures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `partner_id` int(6) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','$2y$10$aOuTDBw93eg/CP93YYOlj.tN5UgB8DfA6F0MUFU84oonvVKp9A0Mi','2025-09-16 14:49:11',2),(2,'user','$2y$10$z9rDSfh0fgMQiKxdV8wZ0OU13N57MgfviNUWx5r.luP8LUOE8kLSS','2025-09-16 14:49:11',1),(3,'blandine','$2y$10$Q6KqZFjYK9TdP7f4p89GAuAyu.Mj48WE1Yct5Rb3pZ2gchqrS6EKS','2025-09-17 08:51:01',5),(4,'frank','$2y$10$m6vd4C6CMNiQ2jt99dxAheDvYzJq4YIdjI4MKHcImutHPqSehWQ6G','2025-09-17 08:44:03',NULL),(5,'honore','$2y$10$hb75L3lAhsYUUJM6QLNQQ.9tAfKJWymsNW4Ygr3R8gtHt6gGbkhN.','2025-09-17 08:51:01',3);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `voice_notes`
--

DROP TABLE IF EXISTS `voice_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `voice_notes` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(6) unsigned DEFAULT NULL,
  `audio_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `voice_notes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `voice_notes`
--

LOCK TABLES `voice_notes` WRITE;
/*!40000 ALTER TABLE `voice_notes` DISABLE KEYS */;
INSERT INTO `voice_notes` VALUES (1,5,'uploads/audios/68ca83561e031.webm','2025-09-17 09:45:58');
/*!40000 ALTER TABLE `voice_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `would_you_rather_questions`
--

DROP TABLE IF EXISTS `would_you_rather_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `would_you_rather_questions` (
  `id` int(6) unsigned NOT NULL AUTO_INCREMENT,
  `question_text` text NOT NULL,
  `created_by` int(6) unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `would_you_rather_questions_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `would_you_rather_questions`
--

LOCK TABLES `would_you_rather_questions` WRITE;
/*!40000 ALTER TABLE `would_you_rather_questions` DISABLE KEYS */;
INSERT INTO `would_you_rather_questions` VALUES (1,'Would you rather always be honest, even if it hurts, or always be kind, even if itâ€™s a lie?',NULL,'2025-09-16 14:42:25'),(2,'Would you rather people respect you or love you?',NULL,'2025-09-16 14:42:25'),(3,'Would you rather be liked by everyone but feel fake, or be disliked by many but feel authentic?',NULL,'2025-09-16 14:42:25'),(4,'Would you rather never feel fear or never feel guilt?',NULL,'2025-09-16 14:42:26'),(5,'Would you rather know exactly who you are or always be discovering yourself?',NULL,'2025-09-16 14:42:26'),(6,'Would you rather be more logical or more emotional?',NULL,'2025-09-16 14:42:26'),(7,'Would you rather be judged for your worst mistake or never truly be known?',NULL,'2025-09-16 14:42:26'),(8,'Would you rather forgive easily or never be hurt deeply?',NULL,'2025-09-16 14:42:26'),(9,'Would you rather keep your emotions private or always express them openly?',NULL,'2025-09-16 14:42:26'),(10,'Would you rather always feel in control or always feel at peace?',NULL,'2025-09-16 14:42:26'),(11,'Would you rather be loved deeply but misunderstood, or understood fully but not loved deeply?',NULL,'2025-09-16 14:42:26'),(12,'Would you rather your partner never lies to you or always makes you feel safe?',NULL,'2025-09-16 14:42:26'),(13,'Would you rather fight often but grow stronger, or never fight but stay shallow?',NULL,'2025-09-16 14:42:26'),(14,'Would you rather be with someone who makes you laugh or someone who makes you feel secure?',NULL,'2025-09-16 14:42:26'),(15,'Would you rather fall in love fast or fall in love slowly?',NULL,'2025-09-16 14:42:26'),(16,'Would you rather know your partnerâ€™s every secret or have them know all of yours?',NULL,'2025-09-16 14:42:26'),(17,'Would you rather be someoneâ€™s first love or their last love?',NULL,'2025-09-16 14:42:26'),(18,'Would you rather be admired from afar or cherished closely?',NULL,'2025-09-16 14:42:26'),(19,'Would you rather be loved more than you love, or love more than youâ€™re loved?',NULL,'2025-09-16 14:42:26'),(20,'Would you rather spend a lifetime with one person or love many but never stay?',NULL,'2025-09-16 14:42:26'),(21,'Would you rather forget your worst memory or remember it but not feel pain from it?',NULL,'2025-09-16 14:42:26'),(22,'Would you rather control your thoughts or control your feelings?',NULL,'2025-09-16 14:42:26'),(23,'Would you rather always know what people think of you or never care?',NULL,'2025-09-16 14:42:26'),(24,'Would you rather live with constant anxiety or constant boredom?',NULL,'2025-09-16 14:42:26'),(25,'Would you rather overthink everything or feel nothing deeply?',NULL,'2025-09-16 14:42:26'),(26,'Would you rather be emotionally intelligent or intellectually brilliant?',NULL,'2025-09-16 14:42:26'),(27,'Would you rather relive your happiest memory or erase your saddest?',NULL,'2025-09-16 14:42:27'),(28,'Would you rather heal quickly from pain or never be hurt in the first place?',NULL,'2025-09-16 14:42:27'),(29,'Would you rather be vulnerable and risk heartbreak or guarded and never connect deeply?',NULL,'2025-09-16 14:42:27'),(30,'Would you rather never feel jealousy or never feel loneliness?',NULL,'2025-09-16 14:42:27'),(31,'Would you rather live a life of passion or a life of stability?',NULL,'2025-09-16 14:42:27'),(32,'Would you rather always chase dreams or always settle for comfort?',NULL,'2025-09-16 14:42:27'),(33,'Would you rather know your purpose but never achieve it, or achieve success without purpose?',NULL,'2025-09-16 14:42:27'),(34,'Would you rather make a big impact but be forgotten quickly, or a small impact but remembered forever?',NULL,'2025-09-16 14:42:27'),(35,'Would you rather die peacefully but young, or live long with struggles?',NULL,'2025-09-16 14:42:27'),(36,'Would you rather live a life of constant adventure or constant peace?',NULL,'2025-09-16 14:42:27'),(37,'Would you rather always give to others or always receive from others?',NULL,'2025-09-16 14:42:27'),(38,'Would you rather live in the past or live in the future?',NULL,'2025-09-16 14:42:27'),(39,'Would you rather be remembered as kind or as strong?',NULL,'2025-09-16 14:42:27'),(40,'Would you rather live one amazing day or 10,000 average ones?',NULL,'2025-09-16 14:42:27'),(41,'Would you rather always talk or always listen in a relationship?',NULL,'2025-09-16 14:42:27'),(42,'Would you rather know your partnerâ€™s deepest fear or deepest desire?',NULL,'2025-09-16 14:42:27'),(43,'Would you rather have a partner who surprises you or one whoâ€™s always predictable?',NULL,'2025-09-16 14:42:27'),(44,'Would you rather share silence comfortably or share endless conversations?',NULL,'2025-09-16 14:42:27'),(45,'Would you rather be physically close or emotionally close?',NULL,'2025-09-16 14:42:27'),(46,'Would you rather always support your partner or always be supported by them?',NULL,'2025-09-16 14:42:27'),(47,'Would you rather grow together through hardship or always live in comfort but never grow?',NULL,'2025-09-16 14:42:27'),(48,'Would you rather have constant butterflies or steady warmth in love?',NULL,'2025-09-16 14:42:27'),(49,'Would you rather your partner understands your words or your unspoken feelings?',NULL,'2025-09-16 14:42:27'),(50,'Would you rather always know your partnerâ€™s mood or have them always know yours?',NULL,'2025-09-16 14:42:27'),(51,'Would you rather achieve all your dreams but feel lonely, or never achieve them but feel loved?',NULL,'2025-09-16 14:42:27'),(52,'Would you rather risk failure chasing greatness, or stay safe and small?',NULL,'2025-09-16 14:42:27'),(53,'Would you rather live for yourself or for others?',NULL,'2025-09-16 14:42:27'),(54,'Would you rather succeed alone or struggle together?',NULL,'2025-09-16 14:42:27'),(55,'Would you rather never give up or know exactly when to quit?',NULL,'2025-09-16 14:42:27'),(56,'Would you rather inspire others but feel unfulfilled, or be fulfilled but never inspire?',NULL,'2025-09-16 14:42:27'),(57,'Would you rather be famous but insecure, or unknown but confident?',NULL,'2025-09-16 14:42:27'),(58,'Would you rather risk heartbreak for love, or risk regret for safety?',NULL,'2025-09-16 14:42:28'),(59,'Would you rather chase passion with no money or money with no passion?',NULL,'2025-09-16 14:42:28'),(60,'Would you rather always strive or always be content?',NULL,'2025-09-16 14:42:28'),(61,'Would you rather be feared or forgotten?',NULL,'2025-09-16 14:42:28'),(62,'Would you rather face rejection or never take risks?',NULL,'2025-09-16 14:42:28'),(63,'Would you rather lose trust or lose love?',NULL,'2025-09-16 14:42:28'),(64,'Would you rather always fear abandonment or always fear betrayal?',NULL,'2025-09-16 14:42:28'),(65,'Would you rather be too sensitive or completely numb?',NULL,'2025-09-16 14:42:28'),(66,'Would you rather cry openly or never cry at all?',NULL,'2025-09-16 14:42:28'),(67,'Would you rather fail publicly or suffer silently?',NULL,'2025-09-16 14:42:28'),(68,'Would you rather be emotionally dependent or emotionally isolated?',NULL,'2025-09-16 14:42:28'),(69,'Would you rather always forgive but never forget, or forget but never forgive?',NULL,'2025-09-16 14:42:28'),(70,'Would you rather face heartbreak once or small disappointments forever?',NULL,'2025-09-16 14:42:28'),(71,'Would you rather always feel joy but never excitement, or always excitement but never peace?',NULL,'2025-09-16 14:42:28'),(72,'Would you rather laugh daily but never cry, or cry deeply but never laugh?',NULL,'2025-09-16 14:42:28'),(73,'Would you rather always chase happiness or always appreciate what you have?',NULL,'2025-09-16 14:42:28'),(74,'Would you rather be content alone or dependent on love for happiness?',NULL,'2025-09-16 14:42:28'),(75,'Would you rather make yourself happy or make others happy?',NULL,'2025-09-16 14:42:28'),(76,'Would you rather live without stress or live without sadness?',NULL,'2025-09-16 14:42:28'),(77,'Would you rather be emotionally stable or emotionally passionate?',NULL,'2025-09-16 14:42:28'),(78,'Would you rather be happy but unknown, or miserable but famous?',NULL,'2025-09-16 14:42:28'),(79,'Would you rather always feel safe or always feel free?',NULL,'2025-09-16 14:42:28'),(80,'Would you rather have peace of mind or thrill of life?',NULL,'2025-09-16 14:42:28'),(81,'Would you rather keep a painful secret or reveal it and hurt someone?',NULL,'2025-09-16 14:42:28'),(82,'Would you rather know the truth even if it breaks you, or stay ignorant and happy?',NULL,'2025-09-16 14:42:28'),(83,'Would you rather always trust too much or never trust enough?',NULL,'2025-09-16 14:42:28'),(84,'Would you rather your partner be open but blunt, or gentle but secretive?',NULL,'2025-09-16 14:42:28'),(85,'Would you rather hide your feelings or confess them and risk rejection?',NULL,'2025-09-16 14:42:28'),(86,'Would you rather have your secrets revealed or your lies discovered?',NULL,'2025-09-16 14:42:28'),(87,'Would you rather always be vulnerable or always be guarded?',NULL,'2025-09-16 14:42:28'),(88,'Would you rather know everything about others or nothing at all?',NULL,'2025-09-16 14:42:29'),(89,'Would you rather trust one person fully or trust many halfway?',NULL,'2025-09-16 14:42:29'),(90,'Would you rather betray someone or be betrayed?',NULL,'2025-09-16 14:42:29'),(91,'Would you rather find out your biggest strength or your biggest weakness?',NULL,'2025-09-16 14:42:29'),(92,'Would you rather face your past or your future?',NULL,'2025-09-16 14:42:29'),(93,'Would you rather live knowing all your choices or never knowing what couldâ€™ve been?',NULL,'2025-09-16 14:42:29'),(94,'Would you rather be feared for your power or loved for your kindness?',NULL,'2025-09-16 14:42:29'),(95,'Would you rather feel too much or feel nothing at all?',NULL,'2025-09-16 14:42:29'),(96,'Would you rather never be wrong or never doubt yourself?',NULL,'2025-09-16 14:42:29'),(97,'Would you rather know the meaning of life or create your own meaning?',NULL,'2025-09-16 14:42:29'),(98,'Would you rather sacrifice yourself for love or sacrifice love for yourself?',NULL,'2025-09-16 14:42:29'),(99,'Would you rather face the truth of who you are or live happily in denial?',NULL,'2025-09-16 14:42:29'),(100,'Would you rather live a long life without passion or a short life full of it?',NULL,'2025-09-16 14:42:29');
/*!40000 ALTER TABLE `would_you_rather_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `internship_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `internship_db` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `internship_db`;

--
-- Table structure for table `hero_images`
--

DROP TABLE IF EXISTS `hero_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hero_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `image_name` varchar(255) NOT NULL,
  `is_active` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hero_images`
--

LOCK TABLES `hero_images` WRITE;
/*!40000 ALTER TABLE `hero_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `hero_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `students` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `picture` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `lanfileshare`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `lanfileshare` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `lanfileshare`;

--
-- Table structure for table `analytics_snapshots`
--

DROP TABLE IF EXISTS `analytics_snapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `analytics_snapshots` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `snapshot_date` date NOT NULL,
  `snapshot_hour` int(11) DEFAULT NULL,
  `snapshot_type` enum('hourly','daily','weekly','monthly') NOT NULL,
  `total_users` int(11) DEFAULT NULL,
  `active_users` int(11) DEFAULT NULL,
  `new_users` int(11) DEFAULT NULL,
  `pending_users` int(11) DEFAULT NULL,
  `suspended_users` int(11) DEFAULT NULL,
  `total_files` int(11) DEFAULT NULL,
  `new_files` int(11) DEFAULT NULL,
  `total_file_size_bytes` bigint(20) DEFAULT NULL,
  `files_shared` int(11) DEFAULT NULL,
  `total_logins` int(11) DEFAULT NULL,
  `total_file_views` int(11) DEFAULT NULL,
  `total_file_downloads` int(11) DEFAULT NULL,
  `total_searches` int(11) DEFAULT NULL,
  `avg_response_time_ms` float DEFAULT NULL,
  `error_count` int(11) DEFAULT NULL,
  `department_stats` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`department_stats`)),
  `file_type_stats` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`file_type_stats`)),
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_snapshot` (`snapshot_date`,`snapshot_hour`,`snapshot_type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analytics_snapshots`
--

LOCK TABLES `analytics_snapshots` WRITE;
/*!40000 ALTER TABLE `analytics_snapshots` DISABLE KEYS */;
/*!40000 ALTER TABLE `analytics_snapshots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department_analytics`
--

DROP TABLE IF EXISTS `department_analytics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `department_analytics` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `department` enum('cs','ce','law','bio') NOT NULL,
  `analytics_date` date NOT NULL,
  `total_users` int(11) DEFAULT NULL,
  `active_users` int(11) DEFAULT NULL,
  `new_users` int(11) DEFAULT NULL,
  `files_uploaded` int(11) DEFAULT NULL,
  `files_shared_internal` int(11) DEFAULT NULL,
  `files_shared_external` int(11) DEFAULT NULL,
  `total_storage_bytes` bigint(20) DEFAULT NULL,
  `total_logins` int(11) DEFAULT NULL,
  `total_file_views` int(11) DEFAULT NULL,
  `avg_session_duration` float DEFAULT NULL,
  `cross_department_shares` int(11) DEFAULT NULL,
  `most_shared_file_type` varchar(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_dept_analytics` (`department`,`analytics_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department_analytics`
--

LOCK TABLES `department_analytics` WRITE;
/*!40000 ALTER TABLE `department_analytics` DISABLE KEYS */;
/*!40000 ALTER TABLE `department_analytics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_access_logs`
--

DROP TABLE IF EXISTS `file_access_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `file_access_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `access_type` enum('view','download','upload','edit','delete','share','unshare','rename') NOT NULL,
  `access_method` enum('web','api','direct') DEFAULT NULL,
  `file_size_at_access` bigint(20) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `referrer` varchar(255) DEFAULT NULL,
  `success` tinyint(1) DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `duration_ms` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `file_id` (`file_id`),
  KEY `user_id` (`user_id`),
  KEY `username` (`username`),
  CONSTRAINT `file_access_logs_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`),
  CONSTRAINT `file_access_logs_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `file_access_logs_ibfk_3` FOREIGN KEY (`username`) REFERENCES `users` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_access_logs`
--

LOCK TABLES `file_access_logs` WRITE;
/*!40000 ALTER TABLE `file_access_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_access_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_shares`
--

DROP TABLE IF EXISTS `file_shares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `file_shares` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_id` int(11) NOT NULL,
  `target_type` varchar(20) NOT NULL,
  `target_value` varchar(50) NOT NULL,
  `permission_level` varchar(10) NOT NULL DEFAULT 'view',
  `shared_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `shared_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `file_id` (`file_id`),
  KEY `fk_shared_by` (`shared_by`),
  CONSTRAINT `file_shares_ibfk_1` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_shared_by` FOREIGN KEY (`shared_by`) REFERENCES `users` (`username`),
  CONSTRAINT `check_permission_level` CHECK (`permission_level` in ('view','edit','admin')),
  CONSTRAINT `check_target_type` CHECK (`target_type` in ('group','department','role','user'))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_shares`
--

LOCK TABLES `file_shares` WRITE;
/*!40000 ALTER TABLE `file_shares` DISABLE KEYS */;
/*!40000 ALTER TABLE `file_shares` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uploader_username` varchar(50) NOT NULL,
  `file_name` text NOT NULL,
  `file_path` text NOT NULL,
  `description` text DEFAULT NULL,
  `uploaded_at` timestamp NULL DEFAULT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `is_editable` tinyint(1) NOT NULL DEFAULT 1,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `file_type` varchar(50) DEFAULT NULL,
  `last_modified` timestamp NOT NULL DEFAULT current_timestamp(),
  `version` int(11) NOT NULL DEFAULT 1,
  `is_modifiable` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `uploader_username` (`uploader_username`),
  CONSTRAINT `files_ibfk_1` FOREIGN KEY (`uploader_username`) REFERENCES `users` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `performance_metrics`
--

DROP TABLE IF EXISTS `performance_metrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `performance_metrics` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `metric_type` enum('response_time','database_query','file_operation','memory_usage','cpu_usage','disk_usage','network_latency','error_rate') NOT NULL,
  `metric_name` varchar(100) NOT NULL,
  `metric_value` float NOT NULL,
  `metric_unit` varchar(20) DEFAULT NULL,
  `endpoint` varchar(255) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_data`)),
  `recorded_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `performance_metrics`
--

LOCK TABLES `performance_metrics` WRITE;
/*!40000 ALTER TABLE `performance_metrics` DISABLE KEYS */;
/*!40000 ALTER TABLE `performance_metrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_logs`
--

DROP TABLE IF EXISTS `search_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `search_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `search_query` text NOT NULL,
  `search_type` enum('file','user','global') DEFAULT NULL,
  `results_count` int(11) DEFAULT NULL,
  `clicked_result_id` int(11) DEFAULT NULL,
  `clicked_result_position` int(11) DEFAULT NULL,
  `search_duration_ms` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `search_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_logs`
--

LOCK TABLES `search_logs` WRITE;
/*!40000 ALTER TABLE `search_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `search_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `security_events`
--

DROP TABLE IF EXISTS `security_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `security_events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_type` enum('login_success','login_failure','logout','password_change','account_locked','suspicious_activity','unauthorized_access','privilege_escalation','data_breach_attempt','malware_detected') NOT NULL,
  `severity` enum('LOW','MEDIUM','HIGH','CRITICAL') DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `description` text NOT NULL,
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_data`)),
  `resolved` tinyint(1) DEFAULT NULL,
  `resolved_by` varchar(50) DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `security_events_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `security_events`
--

LOCK TABLES `security_events` WRITE;
/*!40000 ALTER TABLE `security_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `security_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `starred_files`
--

DROP TABLE IF EXISTS `starred_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `starred_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_username` varchar(50) NOT NULL,
  `file_id` int(11) NOT NULL,
  `starred_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_file_star` (`user_username`,`file_id`),
  KEY `file_id` (`file_id`),
  CONSTRAINT `starred_files_ibfk_1` FOREIGN KEY (`user_username`) REFERENCES `users` (`username`) ON DELETE CASCADE,
  CONSTRAINT `starred_files_ibfk_2` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `starred_files`
--

LOCK TABLES `starred_files` WRITE;
/*!40000 ALTER TABLE `starred_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `starred_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_logs`
--

DROP TABLE IF EXISTS `system_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `system_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `log_level` enum('DEBUG','INFO','WARNING','ERROR','CRITICAL') NOT NULL,
  `log_category` enum('authentication','authorization','file_operation','database','security','performance','system','api','error') NOT NULL,
  `message` text NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `endpoint` varchar(255) DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  `status_code` int(11) DEFAULT NULL,
  `response_time_ms` float DEFAULT NULL,
  `error_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`error_details`)),
  `stack_trace` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `system_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_logs`
--

LOCK TABLES `system_logs` WRITE;
/*!40000 ALTER TABLE `system_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `system_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_activities`
--

DROP TABLE IF EXISTS `user_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_activities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `activity_type` enum('login','logout','file_upload','file_view','file_download','file_share','file_delete','profile_update','password_change','admin_action','search','navigation','error') NOT NULL,
  `activity_description` text DEFAULT NULL,
  `target_resource_type` varchar(50) DEFAULT NULL,
  `target_resource_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_data`)),
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `username` (`username`),
  CONSTRAINT `user_activities_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `user_activities_ibfk_2` FOREIGN KEY (`username`) REFERENCES `users` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_activities`
--

LOCK TABLES `user_activities` WRITE;
/*!40000 ALTER TABLE `user_activities` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT NULL,
  `logout_time` timestamp NULL DEFAULT NULL,
  `last_activity` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `pages_visited` int(11) DEFAULT NULL,
  `files_accessed` int(11) DEFAULT NULL,
  `session_duration_seconds` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_id` (`session_id`),
  KEY `user_id` (`user_id`),
  KEY `username` (`username`),
  CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `user_sessions_ibfk_2` FOREIGN KEY (`username`) REFERENCES `users` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sessions`
--

LOCK TABLES `user_sessions` WRITE;
/*!40000 ALTER TABLE `user_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `intake_year` enum('2024-2025','2025-2026','2026-2027') NOT NULL,
  `password` text NOT NULL,
  `group` enum('assistant lecturer','lecturer','hod','leadership','student') NOT NULL,
  `role` enum('user','admin') NOT NULL,
  `department` enum('cs','ce','law','bio') NOT NULL,
  `status` enum('active','pending','suspended') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (8,'admin','System','Administrator','admin@ines.ac.rw','2024-2025','$2b$12$YvyV1QhUfvelWWeyR1PJLuU9srhxj5dhBdbC3V8wrFPOtIaPj2kQm','leadership','admin','cs','active','2025-06-22 10:22:22','8_689e98a0.jpg'),(9,'dr_smith','Dr. Sarah','Smith','sarah.smith@ines.ac.rw','2024-2025','$2b$12$/r4p0I0OYxdUOXtY4/IIM.zEloDACBMR957o68WqFgrrwPDHqaSCS','hod','user','cs','suspended','2025-06-22 10:22:22',NULL),(10,'prof_johnson','Prof. Michael','Johnson','michael.johnson@ines.ac.rw','2024-2025','$2b$12$Gi9KRpeGW0htKgR6z5HgEuT0BiTIh/hRhkv7634LVeWwKH9UX1VTW','lecturer','user','cs','suspended','2025-06-22 10:22:22',NULL),(11,'dr_williams','Dr. Emily','Williams','emily.williams@ines.ac.rw','2024-2025','$2b$12$GXT2.v7svzYBLzovznSOFekIGgU/iE2cBsU96ODyg5epd2NMvLHqS','assistant lecturer','user','ce','active','2025-06-22 10:22:22',NULL),(12,'prof_brown','Prof. David','Brown','david.brown@ines.ac.rw','2024-2025','$2b$12$4CC8tpjz0Wkx/YTcz7P8leKnglegQXDCAyxU3RGz36t4FN5KxrPZi','lecturer','user','law','active','2025-06-22 10:22:22',NULL),(13,'alice_cs','Alice','Johnson','alice.johnson@student.ines.ac.rw','2024-2025','$2b$12$/8dOk8d8FLcV5dTEUg7ca.KWo7jYLmZN.ejQMtLEn8D.q3tx3Nw.i','student','user','cs','active','2025-06-22 10:22:22',NULL),(14,'bob_cs','Bob','Wilson','bob.wilson@student.ines.ac.rw','2024-2025','$2b$12$8VTWGh1T.ErEmQ0mD6VQg.bmjELsR9MoHyoQHq.jl8bttX0wm2aCu','student','user','cs','active','2025-06-22 10:22:22',NULL),(15,'charlie_cs','Charlie','Davis','charlie.davis@student.ines.ac.rw','2025-2026','$2b$12$BFYDhymZYljnpdDfumIVou36mqeSJQL4S/tw6eR4pAY89PfYqWKxy','student','user','cs','active','2025-06-22 10:22:22',NULL),(16,'diana_cs','Diana','Miller','diana.miller@student.ines.ac.rw','2024-2025','$2b$12$Wghhiu.6EBsAeCpGIoHIbOhNSpPjFSxZ6RaJxQfrzmpUMZK0X.Cd2','student','user','cs','active','2025-06-22 10:22:22',NULL),(17,'eve_ce','Eve','Anderson','eve.anderson@student.ines.ac.rw','2024-2025','$2b$12$l2AhoSS4xkecln/YWX8PAuvPdEbYoyz1K42SxukkSPxirTgQt2k2.','student','user','ce','active','2025-06-22 10:22:22',NULL),(18,'frank_ce','Frank','Taylor','frank.taylor@student.ines.ac.rw','2025-2026','$2b$12$o2gNDu.Rqj6tnoP9rS1b0OulfKY0uPF5/sdZkK9RCVDX8dR/kvrla','student','user','ce','active','2025-06-22 10:22:22',NULL),(19,'grace_law','Grace','Thompson','grace.thompson@student.ines.ac.rw','2024-2025','$2b$12$yCgSNILVCv9eaYFyt/Ex.OnZhiUc2ktTW5h0JOG.Akry4OltSzoBG','student','user','law','active','2025-06-22 10:22:22',NULL),(20,'henry_law','Henry','Garcia','henry.garcia@student.ines.ac.rw','2025-2026','$2b$12$U7F8cteZ.ILdk7T63kVZOulriWNBrVKOeiHh5iVvGuTB0Q8Ma4shS','student','user','law','suspended','2025-06-22 10:22:22',NULL),(21,'ivy_bio','Ivy','Martinez','ivy.martinez@student.ines.ac.rw','2024-2025','$2b$12$ZTW1WnfpAp9IGEgV6RP5IeQ7JuKOous2.2xPCAJdE7Tt35H9sHEqe','student','user','bio','active','2025-06-22 10:22:22',NULL),(22,'jack_bio','Jack','Rodriguez','jack.rodriguez@student.ines.ac.rw','2026-2027','$2b$12$VxWOZJD/dCoNJODxyf3mJegEF4iP/66SF9lYDOviNDox888GXyS9u','student','user','bio','pending','2025-06-22 10:22:22',NULL),(23,'testuser','Test','User','test@test.com','2024-2025','$2b$12$SUvK2CeUQ0myS3mdf6wL.O7zxfLeJM52PttWFj/UC9fR2lKFcHKYW','student','user','cs','active','2025-06-22 10:27:29',NULL),(24,'user','tetstst','sdrjf','sdgb@esrg.adf','2026-2027','$2b$12$aQnNMcJmT5iLiYrLz/2wRe4Eu3k9KYo7y9LaXCiWwDUgo2.ziF7Pa','student','user','cs','active','2025-06-22 11:37:30','24_93634e1f.png'),(25,'23/22281','Angelique','Nyiransengiyumva','ug2322281@ines.ac.rw','2026-2027','$2b$12$DDISC/5KT9c512j6IF4SyuznnM3jFZmKZW82ebGRiNM8h72YXJVZe','student','user','cs','active','2025-06-23 14:14:59',NULL),(28,'12/12121','MWIZERWA','Frank','ug1234567@ines.ac.rw','2024-2025','$2b$12$bc48wS9zE4EYtdJ3BrFvzuS2ICZqPucGbfcKkOsDvnNlTALrkmSFi','student','user','ce','pending','2025-07-14 08:09:55',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `login-form-with-database-connection-main`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `login-form-with-database-connection-main` /*!40100 DEFAULT CHARACTER SET utf8 COLLATE utf8_bin */;

USE `login-form-with-database-connection-main`;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `Id` int(10) NOT NULL AUTO_INCREMENT,
  `firstName` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'MWIZERWA','Honore','admin@me.me','827ccb0eea8a706c4c34a16891f84e7b'),(2,'new','test md5','admin@me.m','827ccb0eea8a706c4c34a16891f84e7b'),(3,'test','2','admin@me.mem','827ccb0eea8a706c4c34a16891f84e7b'),(4,'NIT','Test','nit@nit.nit','827ccb0eea8a706c4c34a16891f84e7b'),(5,'fabien','manishimwe','nickimanzi283@gmail.com','827ccb0eea8a706c4c34a16891f84e7b'),(6,'Mwizerwa','Frank','mwizerwa@fr.c','d8578edf8458ce06fbc5bb76a58c5ca4');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Current Database: `login_system`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `login_system` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `login_system`;

--
-- Current Database: `mysql`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mysql` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `mysql`;

--
-- Table structure for table `general_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE IF NOT EXISTS `general_log` (
  `event_time` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `user_host` mediumtext NOT NULL,
  `thread_id` bigint(21) unsigned NOT NULL,
  `server_id` int(10) unsigned NOT NULL,
  `command_type` varchar(64) NOT NULL,
  `argument` mediumtext NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='General log';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `slow_log`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE IF NOT EXISTS `slow_log` (
  `start_time` timestamp(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `user_host` mediumtext NOT NULL,
  `query_time` time(6) NOT NULL,
  `lock_time` time(6) NOT NULL,
  `rows_sent` int(11) NOT NULL,
  `rows_examined` int(11) NOT NULL,
  `db` varchar(512) NOT NULL,
  `last_insert_id` int(11) NOT NULL,
  `insert_id` int(11) NOT NULL,
  `server_id` int(10) unsigned NOT NULL,
  `sql_text` mediumtext NOT NULL,
  `thread_id` bigint(21) unsigned NOT NULL,
  `rows_affected` int(11) NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Slow log';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `column_stats`
--

DROP TABLE IF EXISTS `column_stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `column_stats` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `column_name` varchar(64) NOT NULL,
  `min_value` varbinary(255) DEFAULT NULL,
  `max_value` varbinary(255) DEFAULT NULL,
  `nulls_ratio` decimal(12,4) DEFAULT NULL,
  `avg_length` decimal(12,4) DEFAULT NULL,
  `avg_frequency` decimal(12,4) DEFAULT NULL,
  `hist_size` tinyint(3) unsigned DEFAULT NULL,
  `hist_type` enum('SINGLE_PREC_HB','DOUBLE_PREC_HB') DEFAULT NULL,
  `histogram` varbinary(255) DEFAULT NULL,
  PRIMARY KEY (`db_name`,`table_name`,`column_name`)
) ENGINE=Aria DEFAULT CHARSET=utf8 COLLATE=utf8_bin PAGE_CHECKSUM=1 TRANSACTIONAL=0 COMMENT='Statistics on Columns';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `column_stats`
--

LOCK TABLES `column_stats` WRITE;
/*!40000 ALTER TABLE `column_stats` DISABLE KEYS */;
/*!40000 ALTER TABLE `column_stats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `columns_priv`
--

DROP TABLE IF EXISTS `columns_priv`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `columns_priv` (
  `Host` char(60) NOT NULL DEFAULT '',
  `Db` char(64) NOT NULL DEFAULT '',
  `User` char(80) NOT NULL DEFAULT '',
  `Table_name` char(64) NOT NULL DEFAULT '',
  `Column_name` char(64) NOT NULL DEFAULT '',
  `Timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `Column_priv` set('Select','Insert','Update','References') CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`Host`,`Db`,`User`,`Table_name`,`Column_name`)
) ENGINE=Aria DEFAULT CHARSET=utf8 COLLATE=utf8_bin PAGE_CHECKSUM=1 TRANSACTIONAL=1 COMMENT='Column privileges';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `columns_priv`
--

