-- MySQL dump 10.13  Distrib 8.0.35, for Win64 (x86_64)
--
-- Host: ::1    Database: local
-- ------------------------------------------------------
-- Server version	8.0.35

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
-- Table structure for table `wp_actionscheduler_actions`
--

DROP TABLE IF EXISTS `wp_actionscheduler_actions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `hook` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint unsigned NOT NULL DEFAULT '10',
  `args` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `schedule` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `group_id` bigint unsigned NOT NULL DEFAULT '0',
  `attempts` int NOT NULL DEFAULT '0',
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint unsigned NOT NULL DEFAULT '0',
  `extended_args` varchar(8000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  PRIMARY KEY (`action_id`),
  KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  KEY `args` (`args`),
  KEY `group_id` (`group_id`),
  KEY `last_attempt_gmt` (`last_attempt_gmt`),
  KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  KEY `status_claim_id` (`status`,`claim_id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_actions`
--

LOCK TABLES `wp_actionscheduler_actions` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_actions` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_actions` VALUES (22,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-04 10:42:08','2026-02-04 11:42:08',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770201728;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770201728;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-04 10:42:08','2026-02-04 11:42:08',1,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (23,'action_scheduler/migration_hook','complete','2026-02-04 10:43:08','2026-02-04 11:43:08',10,'[]','O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1770201788;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1770201788;}',2,1,'2026-02-04 10:43:13','2026-02-04 11:43:13',3,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (24,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-05 10:42:08','2026-02-05 11:42:08',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770288128;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770288128;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-06 09:28:48','2026-02-06 10:28:48',55,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (25,'wpforms_process_forms_locator_scan','complete','2026-02-04 10:43:15','2026-02-04 11:43:15',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770201795;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770201795;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-04 10:43:15','2026-02-04 11:43:15',5,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (26,'wpforms_process_purge_spam','complete','2026-02-04 10:43:15','2026-02-04 11:43:15',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770201795;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770201795;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-04 10:43:15','2026-02-04 11:43:15',5,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (27,'wpforms_email_summaries_fetch_info_blocks','complete','2026-02-06 15:50:42','2026-02-06 16:50:42',10,'{\"tasks_meta_id\":null}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770393042;s:18:\"\0*\0first_timestamp\";i:1770393042;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770393042;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-06 15:55:43','2026-02-06 16:55:43',269,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (28,'wpforms_process_forms_locator_scan','complete','2026-02-05 10:43:15','2026-02-05 11:43:15',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770288195;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770288195;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-06 09:28:48','2026-02-06 10:28:48',55,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (29,'wpforms_process_purge_spam','complete','2026-02-05 10:43:15','2026-02-05 11:43:15',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770288195;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770288195;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-06 09:28:48','2026-02-06 10:28:48',55,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (30,'wpforms_admin_addons_cache_update','complete','2026-02-11 10:43:19','2026-02-11 11:43:19',10,'{\"tasks_meta_id\":3}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770806599;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770806599;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-12 09:31:26','2026-02-12 10:31:26',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (31,'wpforms_admin_builder_templates_cache_update','complete','2026-02-11 10:43:19','2026-02-11 11:43:19',10,'{\"tasks_meta_id\":4}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770806599;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770806599;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-12 09:31:27','2026-02-12 10:31:27',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (32,'wpforms_builder_help_cache_update','complete','2026-02-11 10:43:37','2026-02-11 11:43:37',10,'{\"tasks_meta_id\":5}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770806617;s:18:\"\0*\0first_timestamp\";i:1770806617;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770806617;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-12 09:31:28','2026-02-12 10:31:28',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (33,'wpforms_admin_notifications_update','complete','2026-02-04 10:43:38','2026-02-04 10:43:38',10,'{\"tasks_meta_id\":6}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-04 10:44:23','2026-02-04 11:44:23',7,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (34,'wpforms_process_forms_locator_save','complete','2026-02-06 09:28:48','2026-02-06 09:28:48',10,'{\"tasks_meta_id\":7}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-06 09:28:48','2026-02-06 10:28:48',56,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (35,'wpforms_process_forms_locator_scan','complete','2026-02-07 09:28:48','2026-02-07 10:28:48',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770456528;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770456528;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-10 08:33:54','2026-02-10 09:33:54',271,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (36,'wpforms_process_purge_spam','complete','2026-02-07 09:28:48','2026-02-07 10:28:48',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770456528;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770456528;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-10 08:33:54','2026-02-10 09:33:54',271,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (37,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-07 09:28:48','2026-02-07 10:28:48',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770456528;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770456528;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-10 08:33:54','2026-02-10 09:33:54',271,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (38,'wpforms_admin_notifications_update','complete','2026-02-06 09:29:08','2026-02-06 09:29:08',10,'{\"tasks_meta_id\":8}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-06 09:30:10','2026-02-06 10:30:10',58,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (39,'wpforms_email_summaries_fetch_info_blocks','complete','2026-02-13 15:55:43','2026-02-13 16:55:43',10,'{\"tasks_meta_id\":null}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770998143;s:18:\"\0*\0first_timestamp\";i:1770393042;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770998143;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-24 08:33:24','2026-02-24 09:33:24',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (40,'wpforms_process_forms_locator_save','complete','2026-02-10 08:33:54','2026-02-10 08:33:54',10,'{\"tasks_meta_id\":9}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-10 08:33:54','2026-02-10 09:33:54',272,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (41,'wpforms_process_forms_locator_scan','complete','2026-02-11 08:33:54','2026-02-11 09:33:54',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770798834;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770798834;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-12 09:31:26','2026-02-12 10:31:26',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (42,'wpforms_process_purge_spam','complete','2026-02-11 08:33:54','2026-02-11 09:33:54',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770798834;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770798834;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-12 09:31:26','2026-02-12 10:31:26',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (43,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-11 08:33:54','2026-02-11 09:33:54',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770798834;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770798834;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-12 09:31:28','2026-02-12 10:31:28',478,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (44,'wpforms_admin_notifications_update','complete','2026-02-10 08:33:57','2026-02-10 08:33:57',10,'{\"tasks_meta_id\":10}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-10 08:34:00','2026-02-10 09:34:00',274,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (45,'wpforms_process_forms_locator_save','complete','2026-02-12 09:31:26','2026-02-12 09:31:26',10,'{\"tasks_meta_id\":11}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-12 09:31:28','2026-02-12 10:31:28',479,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (46,'wpforms_process_forms_locator_scan','complete','2026-02-13 09:31:26','2026-02-13 10:31:26',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770975086;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770975086;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-13 14:45:39','2026-02-13 15:45:39',659,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (47,'wpforms_process_purge_spam','complete','2026-02-13 09:31:26','2026-02-13 10:31:26',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770975086;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770975086;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-13 14:45:39','2026-02-13 15:45:39',659,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (48,'wpforms_admin_addons_cache_update','complete','2026-02-19 09:31:26','2026-02-19 10:31:26',10,'{\"tasks_meta_id\":3}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771493486;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771493486;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-24 08:33:24','2026-02-24 09:33:24',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (49,'wpforms_admin_builder_templates_cache_update','complete','2026-02-19 09:31:27','2026-02-19 10:31:27',10,'{\"tasks_meta_id\":4}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771493487;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771493487;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-24 08:33:25','2026-02-24 09:33:25',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (50,'wpforms_builder_help_cache_update','complete','2026-02-19 09:31:28','2026-02-19 10:31:28',10,'{\"tasks_meta_id\":5}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771493488;s:18:\"\0*\0first_timestamp\";i:1770806617;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771493488;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,1,'2026-02-24 08:33:25','2026-02-24 09:33:25',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (51,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-13 09:31:28','2026-02-13 10:31:28',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1770975088;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1770975088;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-13 14:45:39','2026-02-13 15:45:39',659,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (52,'wpforms_admin_notifications_update','complete','2026-02-12 09:31:29','2026-02-12 09:31:29',10,'{\"tasks_meta_id\":12}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-12 09:31:34','2026-02-12 10:31:34',481,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (53,'wpforms_admin_notifications_update','complete','2026-02-13 14:45:37','2026-02-13 14:45:37',10,'{\"tasks_meta_id\":13}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-13 14:45:39','2026-02-13 15:45:39',659,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (54,'wpforms_process_forms_locator_save','complete','2026-02-13 14:45:39','2026-02-13 14:45:39',10,'{\"tasks_meta_id\":14}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-13 14:45:39','2026-02-13 15:45:39',660,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (55,'wpforms_process_forms_locator_scan','complete','2026-02-14 14:45:39','2026-02-14 15:45:39',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771080339;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771080339;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-24 08:33:24','2026-02-24 09:33:24',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (56,'wpforms_process_purge_spam','complete','2026-02-14 14:45:39','2026-02-14 15:45:39',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771080339;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771080339;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-24 08:33:24','2026-02-24 09:33:24',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (57,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-14 14:45:39','2026-02-14 15:45:39',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1771080339;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1771080339;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-24 08:33:25','2026-02-24 09:33:25',704,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (58,'wpforms_email_summaries_fetch_info_blocks','pending','2026-03-03 08:33:24','2026-03-03 09:33:24',10,'{\"tasks_meta_id\":null}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772526804;s:18:\"\0*\0first_timestamp\";i:1770393042;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772526804;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (59,'wpforms_process_forms_locator_save','complete','2026-02-24 08:33:24','2026-02-24 08:33:24',10,'{\"tasks_meta_id\":15}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-24 08:33:25','2026-02-24 09:33:25',705,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (60,'wpforms_process_forms_locator_scan','complete','2026-02-25 08:33:24','2026-02-25 09:33:24',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772008404;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772008404;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-25 17:47:01','2026-02-25 18:47:01',712,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (61,'wpforms_process_purge_spam','complete','2026-02-25 08:33:24','2026-02-25 09:33:24',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772008404;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772008404;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-25 17:47:01','2026-02-25 18:47:01',712,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (62,'wpforms_admin_addons_cache_update','pending','2026-03-03 08:33:24','2026-03-03 09:33:24',10,'{\"tasks_meta_id\":3}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772526804;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772526804;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (63,'wpforms_admin_builder_templates_cache_update','pending','2026-03-03 08:33:25','2026-03-03 09:33:25',10,'{\"tasks_meta_id\":4}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772526805;s:18:\"\0*\0first_timestamp\";i:1770806599;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772526805;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (64,'wpforms_builder_help_cache_update','pending','2026-03-03 08:33:25','2026-03-03 09:33:25',10,'{\"tasks_meta_id\":5}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772526805;s:18:\"\0*\0first_timestamp\";i:1770806617;s:13:\"\0*\0recurrence\";i:604800;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772526805;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:604800;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (65,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-25 08:33:25','2026-02-25 09:33:25',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772008405;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772008405;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-25 17:47:01','2026-02-25 18:47:01',712,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (66,'wpforms_admin_notifications_update','complete','2026-02-24 09:48:47','2026-02-24 09:48:47',10,'{\"tasks_meta_id\":16}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-24 09:49:23','2026-02-24 10:49:23',709,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (67,'wpforms_process_forms_locator_save','complete','2026-02-25 17:47:01','2026-02-25 17:47:01',10,'{\"tasks_meta_id\":17}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-25 17:47:01','2026-02-25 18:47:01',713,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (68,'wpforms_process_forms_locator_scan','complete','2026-02-26 17:47:01','2026-02-26 18:47:01',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772128021;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772128021;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-28 10:12:27','2026-02-28 11:12:27',760,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (69,'wpforms_process_purge_spam','complete','2026-02-26 17:47:01','2026-02-26 18:47:01',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772128021;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772128021;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,1,'2026-02-28 10:12:27','2026-02-28 11:12:27',760,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (70,'action_scheduler_run_recurring_actions_schedule_hook','complete','2026-02-26 17:47:01','2026-02-26 18:47:01',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772128021;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772128021;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,1,'2026-02-28 10:12:27','2026-02-28 11:12:27',760,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (71,'wpforms_admin_notifications_update','complete','2026-02-25 17:47:07','2026-02-25 17:47:07',10,'{\"tasks_meta_id\":18}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-25 17:51:05','2026-02-25 18:51:05',715,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (72,'wpforms_admin_notifications_update','complete','2026-02-28 10:08:34','2026-02-28 10:08:34',10,'{\"tasks_meta_id\":19}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-28 10:12:27','2026-02-28 11:12:27',760,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (73,'wpforms_process_forms_locator_save','complete','2026-02-28 10:12:27','2026-02-28 10:12:27',10,'{\"tasks_meta_id\":20}','O:28:\"ActionScheduler_NullSchedule\":0:{}',3,1,'2026-02-28 10:12:27','2026-02-28 11:12:27',761,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (74,'wpforms_process_forms_locator_scan','pending','2026-03-01 10:12:27','2026-03-01 11:12:27',10,'{\"tasks_meta_id\":1}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772359947;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772359947;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (75,'wpforms_process_purge_spam','pending','2026-03-01 10:12:27','2026-03-01 11:12:27',10,'{\"tasks_meta_id\":2}','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772359947;s:18:\"\0*\0first_timestamp\";i:1770201795;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772359947;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',3,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
INSERT INTO `wp_actionscheduler_actions` VALUES (76,'action_scheduler_run_recurring_actions_schedule_hook','pending','2026-03-01 10:12:27','2026-03-01 11:12:27',20,'[]','O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1772359947;s:18:\"\0*\0first_timestamp\";i:1770201728;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1772359947;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}',1,0,'0000-00-00 00:00:00','0000-00-00 00:00:00',0,NULL);
/*!40000 ALTER TABLE `wp_actionscheduler_actions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_actionscheduler_claims`
--

DROP TABLE IF EXISTS `wp_actionscheduler_claims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`claim_id`),
  KEY `date_created_gmt` (`date_created_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=785 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_claims`
--

LOCK TABLES `wp_actionscheduler_claims` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_actionscheduler_claims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_actionscheduler_groups`
--

DROP TABLE IF EXISTS `wp_actionscheduler_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`group_id`),
  KEY `slug` (`slug`(191))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_groups`
--

LOCK TABLES `wp_actionscheduler_groups` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_groups` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_groups` VALUES (1,'ActionScheduler');
INSERT INTO `wp_actionscheduler_groups` VALUES (2,'action-scheduler-migration');
INSERT INTO `wp_actionscheduler_groups` VALUES (3,'wpforms');
/*!40000 ALTER TABLE `wp_actionscheduler_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_actionscheduler_logs`
--

DROP TABLE IF EXISTS `wp_actionscheduler_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `action_id` bigint unsigned NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`log_id`),
  KEY `action_id` (`action_id`),
  KEY `log_date_gmt` (`log_date_gmt`)
) ENGINE=InnoDB AUTO_INCREMENT=152 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_actionscheduler_logs`
--

LOCK TABLES `wp_actionscheduler_logs` WRITE;
/*!40000 ALTER TABLE `wp_actionscheduler_logs` DISABLE KEYS */;
INSERT INTO `wp_actionscheduler_logs` VALUES (1,22,'action created','2026-02-04 10:42:08','2026-02-04 11:42:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (2,23,'action created','2026-02-04 10:42:08','2026-02-04 11:42:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (3,22,'action started via WP Cron','2026-02-04 10:42:08','2026-02-04 11:42:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (4,22,'action complete via WP Cron','2026-02-04 10:42:08','2026-02-04 11:42:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (5,24,'action created','2026-02-04 10:42:08','2026-02-04 11:42:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (6,23,'action started via Async Request','2026-02-04 10:43:13','2026-02-04 11:43:13');
INSERT INTO `wp_actionscheduler_logs` VALUES (7,23,'action complete via Async Request','2026-02-04 10:43:13','2026-02-04 11:43:13');
INSERT INTO `wp_actionscheduler_logs` VALUES (8,25,'action created','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (9,26,'action created','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (10,27,'action created','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (11,25,'action started via WP Cron','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (12,25,'action complete via WP Cron','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (13,28,'action created','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (14,26,'action started via WP Cron','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (15,26,'action complete via WP Cron','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (16,29,'action created','2026-02-04 10:43:15','2026-02-04 11:43:15');
INSERT INTO `wp_actionscheduler_logs` VALUES (17,30,'action created','2026-02-04 10:43:19','2026-02-04 11:43:19');
INSERT INTO `wp_actionscheduler_logs` VALUES (18,31,'action created','2026-02-04 10:43:19','2026-02-04 11:43:19');
INSERT INTO `wp_actionscheduler_logs` VALUES (19,32,'action created','2026-02-04 10:43:37','2026-02-04 11:43:37');
INSERT INTO `wp_actionscheduler_logs` VALUES (20,33,'action created','2026-02-04 10:43:38','2026-02-04 11:43:38');
INSERT INTO `wp_actionscheduler_logs` VALUES (21,33,'action started via WP Cron','2026-02-04 10:44:22','2026-02-04 11:44:22');
INSERT INTO `wp_actionscheduler_logs` VALUES (22,33,'action complete via WP Cron','2026-02-04 10:44:23','2026-02-04 11:44:23');
INSERT INTO `wp_actionscheduler_logs` VALUES (23,28,'action started via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (24,34,'action created','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (25,28,'action complete via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (26,35,'action created','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (27,29,'action started via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (28,29,'action complete via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (29,36,'action created','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (30,24,'action started via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (31,24,'action complete via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (32,37,'action created','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (33,34,'action started via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (34,34,'action complete via Async Request','2026-02-06 09:28:48','2026-02-06 10:28:48');
INSERT INTO `wp_actionscheduler_logs` VALUES (35,38,'action created','2026-02-06 09:29:08','2026-02-06 10:29:08');
INSERT INTO `wp_actionscheduler_logs` VALUES (36,38,'action started via WP Cron','2026-02-06 09:30:10','2026-02-06 10:30:10');
INSERT INTO `wp_actionscheduler_logs` VALUES (37,38,'action complete via WP Cron','2026-02-06 09:30:10','2026-02-06 10:30:10');
INSERT INTO `wp_actionscheduler_logs` VALUES (38,27,'action started via WP Cron','2026-02-06 15:55:42','2026-02-06 16:55:42');
INSERT INTO `wp_actionscheduler_logs` VALUES (39,27,'action complete via WP Cron','2026-02-06 15:55:43','2026-02-06 16:55:43');
INSERT INTO `wp_actionscheduler_logs` VALUES (40,39,'action created','2026-02-06 15:55:43','2026-02-06 16:55:43');
INSERT INTO `wp_actionscheduler_logs` VALUES (41,35,'action started via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (42,40,'action created','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (43,35,'action complete via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (44,41,'action created','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (45,36,'action started via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (46,36,'action complete via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (47,42,'action created','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (48,37,'action started via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (49,37,'action complete via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (50,43,'action created','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (51,40,'action started via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (52,40,'action complete via WP Cron','2026-02-10 08:33:54','2026-02-10 09:33:54');
INSERT INTO `wp_actionscheduler_logs` VALUES (53,44,'action created','2026-02-10 08:33:57','2026-02-10 09:33:57');
INSERT INTO `wp_actionscheduler_logs` VALUES (54,44,'action started via Async Request','2026-02-10 08:33:59','2026-02-10 09:33:59');
INSERT INTO `wp_actionscheduler_logs` VALUES (55,44,'action complete via Async Request','2026-02-10 08:34:00','2026-02-10 09:34:00');
INSERT INTO `wp_actionscheduler_logs` VALUES (56,41,'action started via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (57,45,'action created','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (58,41,'action complete via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (59,46,'action created','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (60,42,'action started via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (61,42,'action complete via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (62,47,'action created','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (63,30,'action started via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (64,30,'action complete via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (65,48,'action created','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (66,31,'action started via WP Cron','2026-02-12 09:31:26','2026-02-12 10:31:26');
INSERT INTO `wp_actionscheduler_logs` VALUES (67,31,'action complete via WP Cron','2026-02-12 09:31:27','2026-02-12 10:31:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (68,49,'action created','2026-02-12 09:31:27','2026-02-12 10:31:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (69,32,'action started via WP Cron','2026-02-12 09:31:27','2026-02-12 10:31:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (70,32,'action complete via WP Cron','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (71,50,'action created','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (72,43,'action started via WP Cron','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (73,43,'action complete via WP Cron','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (74,51,'action created','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (75,45,'action started via WP Cron','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (76,45,'action complete via WP Cron','2026-02-12 09:31:28','2026-02-12 10:31:28');
INSERT INTO `wp_actionscheduler_logs` VALUES (77,52,'action created','2026-02-12 09:31:30','2026-02-12 10:31:30');
INSERT INTO `wp_actionscheduler_logs` VALUES (78,52,'action started via Async Request','2026-02-12 09:31:33','2026-02-12 10:31:33');
INSERT INTO `wp_actionscheduler_logs` VALUES (79,52,'action complete via Async Request','2026-02-12 09:31:34','2026-02-12 10:31:34');
INSERT INTO `wp_actionscheduler_logs` VALUES (80,53,'action created','2026-02-13 14:45:37','2026-02-13 15:45:37');
INSERT INTO `wp_actionscheduler_logs` VALUES (81,46,'action started via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (82,54,'action created','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (83,46,'action complete via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (84,55,'action created','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (85,47,'action started via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (86,47,'action complete via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (87,56,'action created','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (88,53,'action started via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (89,53,'action complete via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (90,51,'action started via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (91,51,'action complete via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (92,57,'action created','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (93,54,'action started via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (94,54,'action complete via Async Request','2026-02-13 14:45:39','2026-02-13 15:45:39');
INSERT INTO `wp_actionscheduler_logs` VALUES (95,39,'action started via WP Cron','2026-02-24 08:33:23','2026-02-24 09:33:23');
INSERT INTO `wp_actionscheduler_logs` VALUES (96,39,'action complete via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (97,58,'action created','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (98,55,'action started via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (99,59,'action created','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (100,55,'action complete via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (101,60,'action created','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (102,56,'action started via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (103,56,'action complete via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (104,61,'action created','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (105,48,'action started via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (106,48,'action complete via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (107,62,'action created','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (108,49,'action started via WP Cron','2026-02-24 08:33:24','2026-02-24 09:33:24');
INSERT INTO `wp_actionscheduler_logs` VALUES (109,49,'action complete via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (110,63,'action created','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (111,50,'action started via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (112,50,'action complete via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (113,64,'action created','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (114,57,'action started via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (115,57,'action complete via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (116,65,'action created','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (117,59,'action started via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (118,59,'action complete via WP Cron','2026-02-24 08:33:25','2026-02-24 09:33:25');
INSERT INTO `wp_actionscheduler_logs` VALUES (119,66,'action created','2026-02-24 09:48:47','2026-02-24 10:48:47');
INSERT INTO `wp_actionscheduler_logs` VALUES (120,66,'action started via WP Cron','2026-02-24 09:49:23','2026-02-24 10:49:23');
INSERT INTO `wp_actionscheduler_logs` VALUES (121,66,'action complete via WP Cron','2026-02-24 09:49:23','2026-02-24 10:49:23');
INSERT INTO `wp_actionscheduler_logs` VALUES (122,60,'action started via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (123,67,'action created','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (124,60,'action complete via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (125,68,'action created','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (126,61,'action started via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (127,61,'action complete via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (128,69,'action created','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (129,65,'action started via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (130,65,'action complete via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (131,70,'action created','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (132,67,'action started via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (133,67,'action complete via WP Cron','2026-02-25 17:47:01','2026-02-25 18:47:01');
INSERT INTO `wp_actionscheduler_logs` VALUES (134,71,'action created','2026-02-25 17:47:07','2026-02-25 18:47:07');
INSERT INTO `wp_actionscheduler_logs` VALUES (135,71,'action started via WP Cron','2026-02-25 17:51:05','2026-02-25 18:51:05');
INSERT INTO `wp_actionscheduler_logs` VALUES (136,71,'action complete via WP Cron','2026-02-25 17:51:05','2026-02-25 18:51:05');
INSERT INTO `wp_actionscheduler_logs` VALUES (137,72,'action created','2026-02-28 10:08:34','2026-02-28 11:08:34');
INSERT INTO `wp_actionscheduler_logs` VALUES (138,68,'action started via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (139,73,'action created','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (140,68,'action complete via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (141,74,'action created','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (142,69,'action started via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (143,69,'action complete via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (144,75,'action created','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (145,72,'action started via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (146,72,'action complete via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (147,70,'action started via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (148,70,'action complete via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (149,76,'action created','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (150,73,'action started via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
INSERT INTO `wp_actionscheduler_logs` VALUES (151,73,'action complete via WP Cron','2026-02-28 10:12:27','2026-02-28 11:12:27');
/*!40000 ALTER TABLE `wp_actionscheduler_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint unsigned NOT NULL DEFAULT '0',
  `comment_author` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint unsigned NOT NULL DEFAULT '0',
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`comment_ID`),
  KEY `comment_post_ID` (`comment_post_ID`),
  KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  KEY `comment_date_gmt` (`comment_date_gmt`),
  KEY `comment_parent` (`comment_parent`),
  KEY `comment_author_email` (`comment_author_email`(10))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_comments`
--

LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES (1,1,'Un commentateur ou commentatrice WordPress','wapuu@wordpress.example','https://fr.wordpress.org/','','2026-02-04 10:14:46','2026-02-04 09:14:46','Bonjour, ceci est un commentaire.\nPour débuter avec la modération, la modification et la suppression de commentaires, veuillez visiter l’écran des Commentaires dans le Tableau de bord.\nLes avatars des personnes qui commentent arrivent depuis <a href=\"https://fr.gravatar.com/\">Gravatar</a>.',0,'post-trashed','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_e_events`
--

DROP TABLE IF EXISTS `wp_e_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_e_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `created_at_index` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_e_events`
--

LOCK TABLES `wp_e_events` WRITE;
/*!40000 ALTER TABLE `wp_e_events` DISABLE KEYS */;
INSERT INTO `wp_e_events` VALUES (1,'{\"event\":\"modal load\",\"version\":\"\",\"details\":\"{\\\"placement\\\":\\\"Onboarding wizard\\\",\\\"step\\\":\\\"account\\\",\\\"user_state\\\":\\\"anon\\\"}\",\"ts\":\"2026-02-04T11:23:10.577-01:00\"}','2026-02-04 11:23:11');
INSERT INTO `wp_e_events` VALUES (2,'{\"event\":\"modal load\",\"version\":\"\",\"details\":\"{\\\"placement\\\":\\\"Onboarding wizard\\\",\\\"step\\\":\\\"account\\\",\\\"user_state\\\":\\\"anon\\\"}\",\"ts\":\"2026-02-04T11:23:10.603-01:00\"}','2026-02-04 11:23:11');
INSERT INTO `wp_e_events` VALUES (3,'{\"event\":\"close modal\",\"version\":\"\",\"details\":\"{\\\"placement\\\":\\\"Onboarding wizard\\\",\\\"step\\\":\\\"account\\\"}\",\"ts\":\"2026-02-04T11:24:16.831-01:00\"}','2026-02-04 11:24:17');
/*!40000 ALTER TABLE `wp_e_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint unsigned NOT NULL DEFAULT '1',
  `link_rating` int NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=1614 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES (1,'cron','a:21:{i:1772275868;a:1:{s:26:\"action_scheduler_run_queue\";a:1:{s:32:\"0d04ed39571b55704c122d726248bbac\";a:3:{s:8:\"schedule\";s:12:\"every_minute\";s:4:\"args\";a:1:{i:0;s:7:\"WP Cron\";}s:8:\"interval\";i:60;}}}i:1772277286;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1772277287;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1772279204;a:1:{s:21:\"wordfence_ls_ntp_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1772279210;a:1:{s:21:\"wordfence_hourly_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1772282810;a:1:{s:20:\"wordfence_daily_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772313722;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1772316886;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1772318686;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1772356487;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772356922;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772356926;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772360588;a:1:{s:28:\"elementor/tracker/send_event\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772362103;a:2:{s:13:\"wpseo-reindex\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:31:\"wpseo_permalink_structure_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772362104;a:1:{s:29:\"wpseo_detect_default_seo_data\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1772406000;a:2:{s:28:\"wpforms_email_summaries_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}s:33:\"wpforms_weekly_entries_count_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}i:1772463600;a:1:{s:31:\"wordfence_email_activity_report\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}i:1772616185;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1772627692;a:1:{s:27:\"acf_update_site_health_data\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1772702087;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}','on');
INSERT INTO `wp_options` VALUES (2,'siteurl','http://porfolio.local','on');
INSERT INTO `wp_options` VALUES (3,'home','http://porfolio.local','on');
INSERT INTO `wp_options` VALUES (4,'blogname','Mon porfolio','on');
INSERT INTO `wp_options` VALUES (5,'blogdescription','youpi','on');
INSERT INTO `wp_options` VALUES (6,'users_can_register','0','on');
INSERT INTO `wp_options` VALUES (7,'admin_email','marco.mathilde@orange.fr','on');
INSERT INTO `wp_options` VALUES (8,'start_of_week','1','on');
INSERT INTO `wp_options` VALUES (9,'use_balanceTags','0','on');
INSERT INTO `wp_options` VALUES (10,'use_smilies','1','on');
INSERT INTO `wp_options` VALUES (11,'require_name_email','1','on');
INSERT INTO `wp_options` VALUES (12,'comments_notify','1','on');
INSERT INTO `wp_options` VALUES (13,'posts_per_rss','10','on');
INSERT INTO `wp_options` VALUES (14,'rss_use_excerpt','0','on');
INSERT INTO `wp_options` VALUES (15,'mailserver_url','mail.example.com','on');
INSERT INTO `wp_options` VALUES (16,'mailserver_login','login@example.com','on');
INSERT INTO `wp_options` VALUES (17,'mailserver_pass','','on');
INSERT INTO `wp_options` VALUES (18,'mailserver_port','110','on');
INSERT INTO `wp_options` VALUES (19,'default_category','1','on');
INSERT INTO `wp_options` VALUES (20,'default_comment_status','open','on');
INSERT INTO `wp_options` VALUES (21,'default_ping_status','open','on');
INSERT INTO `wp_options` VALUES (22,'default_pingback_flag','1','on');
INSERT INTO `wp_options` VALUES (23,'posts_per_page','10','on');
INSERT INTO `wp_options` VALUES (24,'date_format','j F Y','on');
INSERT INTO `wp_options` VALUES (25,'time_format','G\\hi','on');
INSERT INTO `wp_options` VALUES (26,'links_updated_date_format','d F Y G\\hi','on');
INSERT INTO `wp_options` VALUES (27,'comment_moderation','0','on');
INSERT INTO `wp_options` VALUES (28,'moderation_notify','1','on');
INSERT INTO `wp_options` VALUES (29,'permalink_structure','/%postname%/','on');
INSERT INTO `wp_options` VALUES (30,'rewrite_rules','a:162:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:10:\"projets/?$\";s:27:\"index.php?post_type=projets\";s:40:\"projets/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=projets&feed=$matches[1]\";s:35:\"projets/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?post_type=projets&feed=$matches[1]\";s:27:\"projets/page/([0-9]{1,})/?$\";s:45:\"index.php?post_type=projets&paged=$matches[1]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:46:\"e-floating-buttons/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:56:\"e-floating-buttons/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:76:\"e-floating-buttons/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"e-floating-buttons/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:71:\"e-floating-buttons/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:52:\"e-floating-buttons/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"e-floating-buttons/([^/]+)/embed/?$\";s:51:\"index.php?e-floating-buttons=$matches[1]&embed=true\";s:39:\"e-floating-buttons/([^/]+)/trackback/?$\";s:45:\"index.php?e-floating-buttons=$matches[1]&tb=1\";s:47:\"e-floating-buttons/([^/]+)/page/?([0-9]{1,})/?$\";s:58:\"index.php?e-floating-buttons=$matches[1]&paged=$matches[2]\";s:54:\"e-floating-buttons/([^/]+)/comment-page-([0-9]{1,})/?$\";s:58:\"index.php?e-floating-buttons=$matches[1]&cpage=$matches[2]\";s:43:\"e-floating-buttons/([^/]+)(?:/([0-9]+))?/?$\";s:57:\"index.php?e-floating-buttons=$matches[1]&page=$matches[2]\";s:35:\"e-floating-buttons/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"e-floating-buttons/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"e-floating-buttons/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"e-floating-buttons/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"e-floating-buttons/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"e-floating-buttons/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:47:\"elementor_component/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:57:\"elementor_component/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:77:\"elementor_component/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"elementor_component/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:72:\"elementor_component/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:53:\"elementor_component/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:36:\"elementor_component/([^/]+)/embed/?$\";s:52:\"index.php?elementor_component=$matches[1]&embed=true\";s:40:\"elementor_component/([^/]+)/trackback/?$\";s:46:\"index.php?elementor_component=$matches[1]&tb=1\";s:48:\"elementor_component/([^/]+)/page/?([0-9]{1,})/?$\";s:59:\"index.php?elementor_component=$matches[1]&paged=$matches[2]\";s:55:\"elementor_component/([^/]+)/comment-page-([0-9]{1,})/?$\";s:59:\"index.php?elementor_component=$matches[1]&cpage=$matches[2]\";s:44:\"elementor_component/([^/]+)(?:/([0-9]+))?/?$\";s:58:\"index.php?elementor_component=$matches[1]&page=$matches[2]\";s:36:\"elementor_component/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:46:\"elementor_component/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:66:\"elementor_component/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"elementor_component/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:61:\"elementor_component/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:42:\"elementor_component/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:35:\"projets/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:45:\"projets/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:65:\"projets/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"projets/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:60:\"projets/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:41:\"projets/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:24:\"projets/([^/]+)/embed/?$\";s:40:\"index.php?projets=$matches[1]&embed=true\";s:28:\"projets/([^/]+)/trackback/?$\";s:34:\"index.php?projets=$matches[1]&tb=1\";s:48:\"projets/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?projets=$matches[1]&feed=$matches[2]\";s:43:\"projets/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:46:\"index.php?projets=$matches[1]&feed=$matches[2]\";s:36:\"projets/([^/]+)/page/?([0-9]{1,})/?$\";s:47:\"index.php?projets=$matches[1]&paged=$matches[2]\";s:43:\"projets/([^/]+)/comment-page-([0-9]{1,})/?$\";s:47:\"index.php?projets=$matches[1]&cpage=$matches[2]\";s:32:\"projets/([^/]+)(?:/([0-9]+))?/?$\";s:46:\"index.php?projets=$matches[1]&page=$matches[2]\";s:24:\"projets/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:34:\"projets/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:54:\"projets/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"projets/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:49:\"projets/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:30:\"projets/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:51:\"competence/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?competence=$matches[1]&feed=$matches[2]\";s:46:\"competence/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?competence=$matches[1]&feed=$matches[2]\";s:27:\"competence/([^/]+)/embed/?$\";s:43:\"index.php?competence=$matches[1]&embed=true\";s:39:\"competence/([^/]+)/page/?([0-9]{1,})/?$\";s:50:\"index.php?competence=$matches[1]&paged=$matches[2]\";s:21:\"competence/([^/]+)/?$\";s:32:\"index.php?competence=$matches[1]\";s:49:\"objectif/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?objectif=$matches[1]&feed=$matches[2]\";s:44:\"objectif/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?objectif=$matches[1]&feed=$matches[2]\";s:25:\"objectif/([^/]+)/embed/?$\";s:41:\"index.php?objectif=$matches[1]&embed=true\";s:37:\"objectif/([^/]+)/page/?([0-9]{1,})/?$\";s:48:\"index.php?objectif=$matches[1]&paged=$matches[2]\";s:19:\"objectif/([^/]+)/?$\";s:30:\"index.php?objectif=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=87&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','on');
INSERT INTO `wp_options` VALUES (31,'hack_file','0','on');
INSERT INTO `wp_options` VALUES (32,'blog_charset','UTF-8','on');
INSERT INTO `wp_options` VALUES (33,'moderation_keys','','off');
INSERT INTO `wp_options` VALUES (34,'active_plugins','a:5:{i:0;s:30:\"advanced-custom-fields/acf.php\";i:1;s:23:\"elementor/elementor.php\";i:2;s:23:\"wordfence/wordfence.php\";i:3;s:24:\"wordpress-seo/wp-seo.php\";i:4;s:24:\"wpforms-lite/wpforms.php\";}','on');
INSERT INTO `wp_options` VALUES (35,'category_base','','on');
INSERT INTO `wp_options` VALUES (36,'ping_sites','https://rpc.pingomatic.com/','on');
INSERT INTO `wp_options` VALUES (37,'comment_max_links','2','on');
INSERT INTO `wp_options` VALUES (38,'gmt_offset','','on');
INSERT INTO `wp_options` VALUES (39,'default_email_category','1','on');
INSERT INTO `wp_options` VALUES (40,'recently_edited','a:2:{i:0;s:97:\"C:\\Users\\marco\\Local Sites\\cequevousvoulez\\app\\public/wp-content/themes/hello-elementor/style.css\";i:1;s:0:\"\";}','off');
INSERT INTO `wp_options` VALUES (41,'template','monTheme','on');
INSERT INTO `wp_options` VALUES (42,'stylesheet','monTheme','on');
INSERT INTO `wp_options` VALUES (43,'comment_registration','0','on');
INSERT INTO `wp_options` VALUES (44,'html_type','text/html','on');
INSERT INTO `wp_options` VALUES (45,'use_trackback','0','on');
INSERT INTO `wp_options` VALUES (46,'default_role','subscriber','on');
INSERT INTO `wp_options` VALUES (47,'db_version','60717','on');
INSERT INTO `wp_options` VALUES (48,'uploads_use_yearmonth_folders','1','on');
INSERT INTO `wp_options` VALUES (49,'upload_path','','on');
INSERT INTO `wp_options` VALUES (50,'blog_public','1','on');
INSERT INTO `wp_options` VALUES (51,'default_link_category','2','on');
INSERT INTO `wp_options` VALUES (52,'show_on_front','page','on');
INSERT INTO `wp_options` VALUES (53,'tag_base','','on');
INSERT INTO `wp_options` VALUES (54,'show_avatars','1','on');
INSERT INTO `wp_options` VALUES (55,'avatar_rating','G','on');
INSERT INTO `wp_options` VALUES (56,'upload_url_path','','on');
INSERT INTO `wp_options` VALUES (57,'thumbnail_size_w','150','on');
INSERT INTO `wp_options` VALUES (58,'thumbnail_size_h','150','on');
INSERT INTO `wp_options` VALUES (59,'thumbnail_crop','1','on');
INSERT INTO `wp_options` VALUES (60,'medium_size_w','300','on');
INSERT INTO `wp_options` VALUES (61,'medium_size_h','300','on');
INSERT INTO `wp_options` VALUES (62,'avatar_default','mystery','on');
INSERT INTO `wp_options` VALUES (63,'large_size_w','1024','on');
INSERT INTO `wp_options` VALUES (64,'large_size_h','1024','on');
INSERT INTO `wp_options` VALUES (65,'image_default_link_type','none','on');
INSERT INTO `wp_options` VALUES (66,'image_default_size','','on');
INSERT INTO `wp_options` VALUES (67,'image_default_align','','on');
INSERT INTO `wp_options` VALUES (68,'close_comments_for_old_posts','0','on');
INSERT INTO `wp_options` VALUES (69,'close_comments_days_old','14','on');
INSERT INTO `wp_options` VALUES (70,'thread_comments','1','on');
INSERT INTO `wp_options` VALUES (71,'thread_comments_depth','5','on');
INSERT INTO `wp_options` VALUES (72,'page_comments','0','on');
INSERT INTO `wp_options` VALUES (73,'comments_per_page','50','on');
INSERT INTO `wp_options` VALUES (74,'default_comments_page','newest','on');
INSERT INTO `wp_options` VALUES (75,'comment_order','asc','on');
INSERT INTO `wp_options` VALUES (76,'sticky_posts','a:0:{}','on');
INSERT INTO `wp_options` VALUES (77,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (78,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (79,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (80,'uninstall_plugins','a:2:{s:23:\"elementor/elementor.php\";a:2:{i:0;s:21:\"Elementor\\Maintenance\";i:1;s:9:\"uninstall\";}s:24:\"wordpress-seo/wp-seo.php\";s:14:\"__return_false\";}','off');
INSERT INTO `wp_options` VALUES (81,'timezone_string','Europe/Paris','on');
INSERT INTO `wp_options` VALUES (82,'page_for_posts','0','on');
INSERT INTO `wp_options` VALUES (83,'page_on_front','87','on');
INSERT INTO `wp_options` VALUES (84,'default_post_format','0','on');
INSERT INTO `wp_options` VALUES (85,'link_manager_enabled','0','on');
INSERT INTO `wp_options` VALUES (86,'finished_splitting_shared_terms','1','on');
INSERT INTO `wp_options` VALUES (87,'site_icon','0','on');
INSERT INTO `wp_options` VALUES (88,'medium_large_size_w','768','on');
INSERT INTO `wp_options` VALUES (89,'medium_large_size_h','0','on');
INSERT INTO `wp_options` VALUES (90,'wp_page_for_privacy_policy','3','on');
INSERT INTO `wp_options` VALUES (91,'show_comments_cookies_opt_in','1','on');
INSERT INTO `wp_options` VALUES (92,'admin_email_lifespan','1785748486','on');
INSERT INTO `wp_options` VALUES (93,'disallowed_keys','','off');
INSERT INTO `wp_options` VALUES (94,'comment_previously_approved','1','on');
INSERT INTO `wp_options` VALUES (95,'auto_plugin_theme_update_emails','a:0:{}','off');
INSERT INTO `wp_options` VALUES (96,'auto_update_core_dev','enabled','on');
INSERT INTO `wp_options` VALUES (97,'auto_update_core_minor','enabled','on');
INSERT INTO `wp_options` VALUES (98,'auto_update_core_major','enabled','on');
INSERT INTO `wp_options` VALUES (99,'wp_force_deactivated_plugins','a:0:{}','on');
INSERT INTO `wp_options` VALUES (100,'wp_attachment_pages_enabled','0','on');
INSERT INTO `wp_options` VALUES (101,'wp_notes_notify','1','on');
INSERT INTO `wp_options` VALUES (102,'initial_db_version','60717','on');
INSERT INTO `wp_options` VALUES (103,'wp_user_roles','a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:65:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:20:\"wpseo_manage_options\";b:1;s:23:\"wf2fa_activate_2fa_self\";b:1;s:25:\"wf2fa_activate_2fa_others\";b:1;s:21:\"wf2fa_manage_settings\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:36:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:15:\"wpseo_bulk_edit\";b:1;s:28:\"wpseo_edit_advanced_metadata\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:13:\"wpseo_manager\";a:2:{s:4:\"name\";s:11:\"SEO Manager\";s:12:\"capabilities\";a:38:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:15:\"wpseo_bulk_edit\";b:1;s:28:\"wpseo_edit_advanced_metadata\";b:1;s:20:\"wpseo_manage_options\";b:1;s:23:\"view_site_health_checks\";b:1;}}s:12:\"wpseo_editor\";a:2:{s:4:\"name\";s:10:\"SEO Editor\";s:12:\"capabilities\";a:36:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:15:\"wpseo_bulk_edit\";b:1;s:28:\"wpseo_edit_advanced_metadata\";b:1;}}}','on');
INSERT INTO `wp_options` VALUES (104,'fresh_site','0','off');
INSERT INTO `wp_options` VALUES (105,'user_count','1','off');
INSERT INTO `wp_options` VALUES (106,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:159:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Articles récents</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:233:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Commentaires récents</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:151:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Catégories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (107,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','auto');
INSERT INTO `wp_options` VALUES (108,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (109,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (110,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (111,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (112,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (113,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (114,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (115,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (116,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (117,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (118,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (119,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (120,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (121,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (122,'_transient_wp_core_block_css_files','a:2:{s:7:\"version\";s:5:\"6.9.1\";s:5:\"files\";a:584:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:23:\"archives/editor-rtl.css\";i:17;s:27:\"archives/editor-rtl.min.css\";i:18;s:19:\"archives/editor.css\";i:19;s:23:\"archives/editor.min.css\";i:20;s:22:\"archives/style-rtl.css\";i:21;s:26:\"archives/style-rtl.min.css\";i:22;s:18:\"archives/style.css\";i:23;s:22:\"archives/style.min.css\";i:24;s:20:\"audio/editor-rtl.css\";i:25;s:24:\"audio/editor-rtl.min.css\";i:26;s:16:\"audio/editor.css\";i:27;s:20:\"audio/editor.min.css\";i:28;s:19:\"audio/style-rtl.css\";i:29;s:23:\"audio/style-rtl.min.css\";i:30;s:15:\"audio/style.css\";i:31;s:19:\"audio/style.min.css\";i:32;s:19:\"audio/theme-rtl.css\";i:33;s:23:\"audio/theme-rtl.min.css\";i:34;s:15:\"audio/theme.css\";i:35;s:19:\"audio/theme.min.css\";i:36;s:21:\"avatar/editor-rtl.css\";i:37;s:25:\"avatar/editor-rtl.min.css\";i:38;s:17:\"avatar/editor.css\";i:39;s:21:\"avatar/editor.min.css\";i:40;s:20:\"avatar/style-rtl.css\";i:41;s:24:\"avatar/style-rtl.min.css\";i:42;s:16:\"avatar/style.css\";i:43;s:20:\"avatar/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:20:\"image/editor-rtl.css\";i:217;s:24:\"image/editor-rtl.min.css\";i:218;s:16:\"image/editor.css\";i:219;s:20:\"image/editor.min.css\";i:220;s:19:\"image/style-rtl.css\";i:221;s:23:\"image/style-rtl.min.css\";i:222;s:15:\"image/style.css\";i:223;s:19:\"image/style.min.css\";i:224;s:19:\"image/theme-rtl.css\";i:225;s:23:\"image/theme-rtl.min.css\";i:226;s:15:\"image/theme.css\";i:227;s:19:\"image/theme.min.css\";i:228;s:29:\"latest-comments/style-rtl.css\";i:229;s:33:\"latest-comments/style-rtl.min.css\";i:230;s:25:\"latest-comments/style.css\";i:231;s:29:\"latest-comments/style.min.css\";i:232;s:27:\"latest-posts/editor-rtl.css\";i:233;s:31:\"latest-posts/editor-rtl.min.css\";i:234;s:23:\"latest-posts/editor.css\";i:235;s:27:\"latest-posts/editor.min.css\";i:236;s:26:\"latest-posts/style-rtl.css\";i:237;s:30:\"latest-posts/style-rtl.min.css\";i:238;s:22:\"latest-posts/style.css\";i:239;s:26:\"latest-posts/style.min.css\";i:240;s:18:\"list/style-rtl.css\";i:241;s:22:\"list/style-rtl.min.css\";i:242;s:14:\"list/style.css\";i:243;s:18:\"list/style.min.css\";i:244;s:22:\"loginout/style-rtl.css\";i:245;s:26:\"loginout/style-rtl.min.css\";i:246;s:18:\"loginout/style.css\";i:247;s:22:\"loginout/style.min.css\";i:248;s:19:\"math/editor-rtl.css\";i:249;s:23:\"math/editor-rtl.min.css\";i:250;s:15:\"math/editor.css\";i:251;s:19:\"math/editor.min.css\";i:252;s:18:\"math/style-rtl.css\";i:253;s:22:\"math/style-rtl.min.css\";i:254;s:14:\"math/style.css\";i:255;s:18:\"math/style.min.css\";i:256;s:25:\"media-text/editor-rtl.css\";i:257;s:29:\"media-text/editor-rtl.min.css\";i:258;s:21:\"media-text/editor.css\";i:259;s:25:\"media-text/editor.min.css\";i:260;s:24:\"media-text/style-rtl.css\";i:261;s:28:\"media-text/style-rtl.min.css\";i:262;s:20:\"media-text/style.css\";i:263;s:24:\"media-text/style.min.css\";i:264;s:19:\"more/editor-rtl.css\";i:265;s:23:\"more/editor-rtl.min.css\";i:266;s:15:\"more/editor.css\";i:267;s:19:\"more/editor.min.css\";i:268;s:30:\"navigation-link/editor-rtl.css\";i:269;s:34:\"navigation-link/editor-rtl.min.css\";i:270;s:26:\"navigation-link/editor.css\";i:271;s:30:\"navigation-link/editor.min.css\";i:272;s:29:\"navigation-link/style-rtl.css\";i:273;s:33:\"navigation-link/style-rtl.min.css\";i:274;s:25:\"navigation-link/style.css\";i:275;s:29:\"navigation-link/style.min.css\";i:276;s:33:\"navigation-submenu/editor-rtl.css\";i:277;s:37:\"navigation-submenu/editor-rtl.min.css\";i:278;s:29:\"navigation-submenu/editor.css\";i:279;s:33:\"navigation-submenu/editor.min.css\";i:280;s:25:\"navigation/editor-rtl.css\";i:281;s:29:\"navigation/editor-rtl.min.css\";i:282;s:21:\"navigation/editor.css\";i:283;s:25:\"navigation/editor.min.css\";i:284;s:24:\"navigation/style-rtl.css\";i:285;s:28:\"navigation/style-rtl.min.css\";i:286;s:20:\"navigation/style.css\";i:287;s:24:\"navigation/style.min.css\";i:288;s:23:\"nextpage/editor-rtl.css\";i:289;s:27:\"nextpage/editor-rtl.min.css\";i:290;s:19:\"nextpage/editor.css\";i:291;s:23:\"nextpage/editor.min.css\";i:292;s:24:\"page-list/editor-rtl.css\";i:293;s:28:\"page-list/editor-rtl.min.css\";i:294;s:20:\"page-list/editor.css\";i:295;s:24:\"page-list/editor.min.css\";i:296;s:23:\"page-list/style-rtl.css\";i:297;s:27:\"page-list/style-rtl.min.css\";i:298;s:19:\"page-list/style.css\";i:299;s:23:\"page-list/style.min.css\";i:300;s:24:\"paragraph/editor-rtl.css\";i:301;s:28:\"paragraph/editor-rtl.min.css\";i:302;s:20:\"paragraph/editor.css\";i:303;s:24:\"paragraph/editor.min.css\";i:304;s:23:\"paragraph/style-rtl.css\";i:305;s:27:\"paragraph/style-rtl.min.css\";i:306;s:19:\"paragraph/style.css\";i:307;s:23:\"paragraph/style.min.css\";i:308;s:35:\"post-author-biography/style-rtl.css\";i:309;s:39:\"post-author-biography/style-rtl.min.css\";i:310;s:31:\"post-author-biography/style.css\";i:311;s:35:\"post-author-biography/style.min.css\";i:312;s:30:\"post-author-name/style-rtl.css\";i:313;s:34:\"post-author-name/style-rtl.min.css\";i:314;s:26:\"post-author-name/style.css\";i:315;s:30:\"post-author-name/style.min.css\";i:316;s:25:\"post-author/style-rtl.css\";i:317;s:29:\"post-author/style-rtl.min.css\";i:318;s:21:\"post-author/style.css\";i:319;s:25:\"post-author/style.min.css\";i:320;s:33:\"post-comments-count/style-rtl.css\";i:321;s:37:\"post-comments-count/style-rtl.min.css\";i:322;s:29:\"post-comments-count/style.css\";i:323;s:33:\"post-comments-count/style.min.css\";i:324;s:33:\"post-comments-form/editor-rtl.css\";i:325;s:37:\"post-comments-form/editor-rtl.min.css\";i:326;s:29:\"post-comments-form/editor.css\";i:327;s:33:\"post-comments-form/editor.min.css\";i:328;s:32:\"post-comments-form/style-rtl.css\";i:329;s:36:\"post-comments-form/style-rtl.min.css\";i:330;s:28:\"post-comments-form/style.css\";i:331;s:32:\"post-comments-form/style.min.css\";i:332;s:32:\"post-comments-link/style-rtl.css\";i:333;s:36:\"post-comments-link/style-rtl.min.css\";i:334;s:28:\"post-comments-link/style.css\";i:335;s:32:\"post-comments-link/style.min.css\";i:336;s:26:\"post-content/style-rtl.css\";i:337;s:30:\"post-content/style-rtl.min.css\";i:338;s:22:\"post-content/style.css\";i:339;s:26:\"post-content/style.min.css\";i:340;s:23:\"post-date/style-rtl.css\";i:341;s:27:\"post-date/style-rtl.min.css\";i:342;s:19:\"post-date/style.css\";i:343;s:23:\"post-date/style.min.css\";i:344;s:27:\"post-excerpt/editor-rtl.css\";i:345;s:31:\"post-excerpt/editor-rtl.min.css\";i:346;s:23:\"post-excerpt/editor.css\";i:347;s:27:\"post-excerpt/editor.min.css\";i:348;s:26:\"post-excerpt/style-rtl.css\";i:349;s:30:\"post-excerpt/style-rtl.min.css\";i:350;s:22:\"post-excerpt/style.css\";i:351;s:26:\"post-excerpt/style.min.css\";i:352;s:34:\"post-featured-image/editor-rtl.css\";i:353;s:38:\"post-featured-image/editor-rtl.min.css\";i:354;s:30:\"post-featured-image/editor.css\";i:355;s:34:\"post-featured-image/editor.min.css\";i:356;s:33:\"post-featured-image/style-rtl.css\";i:357;s:37:\"post-featured-image/style-rtl.min.css\";i:358;s:29:\"post-featured-image/style.css\";i:359;s:33:\"post-featured-image/style.min.css\";i:360;s:34:\"post-navigation-link/style-rtl.css\";i:361;s:38:\"post-navigation-link/style-rtl.min.css\";i:362;s:30:\"post-navigation-link/style.css\";i:363;s:34:\"post-navigation-link/style.min.css\";i:364;s:27:\"post-template/style-rtl.css\";i:365;s:31:\"post-template/style-rtl.min.css\";i:366;s:23:\"post-template/style.css\";i:367;s:27:\"post-template/style.min.css\";i:368;s:24:\"post-terms/style-rtl.css\";i:369;s:28:\"post-terms/style-rtl.min.css\";i:370;s:20:\"post-terms/style.css\";i:371;s:24:\"post-terms/style.min.css\";i:372;s:31:\"post-time-to-read/style-rtl.css\";i:373;s:35:\"post-time-to-read/style-rtl.min.css\";i:374;s:27:\"post-time-to-read/style.css\";i:375;s:31:\"post-time-to-read/style.min.css\";i:376;s:24:\"post-title/style-rtl.css\";i:377;s:28:\"post-title/style-rtl.min.css\";i:378;s:20:\"post-title/style.css\";i:379;s:24:\"post-title/style.min.css\";i:380;s:26:\"preformatted/style-rtl.css\";i:381;s:30:\"preformatted/style-rtl.min.css\";i:382;s:22:\"preformatted/style.css\";i:383;s:26:\"preformatted/style.min.css\";i:384;s:24:\"pullquote/editor-rtl.css\";i:385;s:28:\"pullquote/editor-rtl.min.css\";i:386;s:20:\"pullquote/editor.css\";i:387;s:24:\"pullquote/editor.min.css\";i:388;s:23:\"pullquote/style-rtl.css\";i:389;s:27:\"pullquote/style-rtl.min.css\";i:390;s:19:\"pullquote/style.css\";i:391;s:23:\"pullquote/style.min.css\";i:392;s:23:\"pullquote/theme-rtl.css\";i:393;s:27:\"pullquote/theme-rtl.min.css\";i:394;s:19:\"pullquote/theme.css\";i:395;s:23:\"pullquote/theme.min.css\";i:396;s:39:\"query-pagination-numbers/editor-rtl.css\";i:397;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:398;s:35:\"query-pagination-numbers/editor.css\";i:399;s:39:\"query-pagination-numbers/editor.min.css\";i:400;s:31:\"query-pagination/editor-rtl.css\";i:401;s:35:\"query-pagination/editor-rtl.min.css\";i:402;s:27:\"query-pagination/editor.css\";i:403;s:31:\"query-pagination/editor.min.css\";i:404;s:30:\"query-pagination/style-rtl.css\";i:405;s:34:\"query-pagination/style-rtl.min.css\";i:406;s:26:\"query-pagination/style.css\";i:407;s:30:\"query-pagination/style.min.css\";i:408;s:25:\"query-title/style-rtl.css\";i:409;s:29:\"query-title/style-rtl.min.css\";i:410;s:21:\"query-title/style.css\";i:411;s:25:\"query-title/style.min.css\";i:412;s:25:\"query-total/style-rtl.css\";i:413;s:29:\"query-total/style-rtl.min.css\";i:414;s:21:\"query-total/style.css\";i:415;s:25:\"query-total/style.min.css\";i:416;s:20:\"query/editor-rtl.css\";i:417;s:24:\"query/editor-rtl.min.css\";i:418;s:16:\"query/editor.css\";i:419;s:20:\"query/editor.min.css\";i:420;s:19:\"quote/style-rtl.css\";i:421;s:23:\"quote/style-rtl.min.css\";i:422;s:15:\"quote/style.css\";i:423;s:19:\"quote/style.min.css\";i:424;s:19:\"quote/theme-rtl.css\";i:425;s:23:\"quote/theme-rtl.min.css\";i:426;s:15:\"quote/theme.css\";i:427;s:19:\"quote/theme.min.css\";i:428;s:23:\"read-more/style-rtl.css\";i:429;s:27:\"read-more/style-rtl.min.css\";i:430;s:19:\"read-more/style.css\";i:431;s:23:\"read-more/style.min.css\";i:432;s:18:\"rss/editor-rtl.css\";i:433;s:22:\"rss/editor-rtl.min.css\";i:434;s:14:\"rss/editor.css\";i:435;s:18:\"rss/editor.min.css\";i:436;s:17:\"rss/style-rtl.css\";i:437;s:21:\"rss/style-rtl.min.css\";i:438;s:13:\"rss/style.css\";i:439;s:17:\"rss/style.min.css\";i:440;s:21:\"search/editor-rtl.css\";i:441;s:25:\"search/editor-rtl.min.css\";i:442;s:17:\"search/editor.css\";i:443;s:21:\"search/editor.min.css\";i:444;s:20:\"search/style-rtl.css\";i:445;s:24:\"search/style-rtl.min.css\";i:446;s:16:\"search/style.css\";i:447;s:20:\"search/style.min.css\";i:448;s:20:\"search/theme-rtl.css\";i:449;s:24:\"search/theme-rtl.min.css\";i:450;s:16:\"search/theme.css\";i:451;s:20:\"search/theme.min.css\";i:452;s:24:\"separator/editor-rtl.css\";i:453;s:28:\"separator/editor-rtl.min.css\";i:454;s:20:\"separator/editor.css\";i:455;s:24:\"separator/editor.min.css\";i:456;s:23:\"separator/style-rtl.css\";i:457;s:27:\"separator/style-rtl.min.css\";i:458;s:19:\"separator/style.css\";i:459;s:23:\"separator/style.min.css\";i:460;s:23:\"separator/theme-rtl.css\";i:461;s:27:\"separator/theme-rtl.min.css\";i:462;s:19:\"separator/theme.css\";i:463;s:23:\"separator/theme.min.css\";i:464;s:24:\"shortcode/editor-rtl.css\";i:465;s:28:\"shortcode/editor-rtl.min.css\";i:466;s:20:\"shortcode/editor.css\";i:467;s:24:\"shortcode/editor.min.css\";i:468;s:24:\"site-logo/editor-rtl.css\";i:469;s:28:\"site-logo/editor-rtl.min.css\";i:470;s:20:\"site-logo/editor.css\";i:471;s:24:\"site-logo/editor.min.css\";i:472;s:23:\"site-logo/style-rtl.css\";i:473;s:27:\"site-logo/style-rtl.min.css\";i:474;s:19:\"site-logo/style.css\";i:475;s:23:\"site-logo/style.min.css\";i:476;s:27:\"site-tagline/editor-rtl.css\";i:477;s:31:\"site-tagline/editor-rtl.min.css\";i:478;s:23:\"site-tagline/editor.css\";i:479;s:27:\"site-tagline/editor.min.css\";i:480;s:26:\"site-tagline/style-rtl.css\";i:481;s:30:\"site-tagline/style-rtl.min.css\";i:482;s:22:\"site-tagline/style.css\";i:483;s:26:\"site-tagline/style.min.css\";i:484;s:25:\"site-title/editor-rtl.css\";i:485;s:29:\"site-title/editor-rtl.min.css\";i:486;s:21:\"site-title/editor.css\";i:487;s:25:\"site-title/editor.min.css\";i:488;s:24:\"site-title/style-rtl.css\";i:489;s:28:\"site-title/style-rtl.min.css\";i:490;s:20:\"site-title/style.css\";i:491;s:24:\"site-title/style.min.css\";i:492;s:26:\"social-link/editor-rtl.css\";i:493;s:30:\"social-link/editor-rtl.min.css\";i:494;s:22:\"social-link/editor.css\";i:495;s:26:\"social-link/editor.min.css\";i:496;s:27:\"social-links/editor-rtl.css\";i:497;s:31:\"social-links/editor-rtl.min.css\";i:498;s:23:\"social-links/editor.css\";i:499;s:27:\"social-links/editor.min.css\";i:500;s:26:\"social-links/style-rtl.css\";i:501;s:30:\"social-links/style-rtl.min.css\";i:502;s:22:\"social-links/style.css\";i:503;s:26:\"social-links/style.min.css\";i:504;s:21:\"spacer/editor-rtl.css\";i:505;s:25:\"spacer/editor-rtl.min.css\";i:506;s:17:\"spacer/editor.css\";i:507;s:21:\"spacer/editor.min.css\";i:508;s:20:\"spacer/style-rtl.css\";i:509;s:24:\"spacer/style-rtl.min.css\";i:510;s:16:\"spacer/style.css\";i:511;s:20:\"spacer/style.min.css\";i:512;s:20:\"table/editor-rtl.css\";i:513;s:24:\"table/editor-rtl.min.css\";i:514;s:16:\"table/editor.css\";i:515;s:20:\"table/editor.min.css\";i:516;s:19:\"table/style-rtl.css\";i:517;s:23:\"table/style-rtl.min.css\";i:518;s:15:\"table/style.css\";i:519;s:19:\"table/style.min.css\";i:520;s:19:\"table/theme-rtl.css\";i:521;s:23:\"table/theme-rtl.min.css\";i:522;s:15:\"table/theme.css\";i:523;s:19:\"table/theme.min.css\";i:524;s:24:\"tag-cloud/editor-rtl.css\";i:525;s:28:\"tag-cloud/editor-rtl.min.css\";i:526;s:20:\"tag-cloud/editor.css\";i:527;s:24:\"tag-cloud/editor.min.css\";i:528;s:23:\"tag-cloud/style-rtl.css\";i:529;s:27:\"tag-cloud/style-rtl.min.css\";i:530;s:19:\"tag-cloud/style.css\";i:531;s:23:\"tag-cloud/style.min.css\";i:532;s:28:\"template-part/editor-rtl.css\";i:533;s:32:\"template-part/editor-rtl.min.css\";i:534;s:24:\"template-part/editor.css\";i:535;s:28:\"template-part/editor.min.css\";i:536;s:27:\"template-part/theme-rtl.css\";i:537;s:31:\"template-part/theme-rtl.min.css\";i:538;s:23:\"template-part/theme.css\";i:539;s:27:\"template-part/theme.min.css\";i:540;s:24:\"term-count/style-rtl.css\";i:541;s:28:\"term-count/style-rtl.min.css\";i:542;s:20:\"term-count/style.css\";i:543;s:24:\"term-count/style.min.css\";i:544;s:30:\"term-description/style-rtl.css\";i:545;s:34:\"term-description/style-rtl.min.css\";i:546;s:26:\"term-description/style.css\";i:547;s:30:\"term-description/style.min.css\";i:548;s:23:\"term-name/style-rtl.css\";i:549;s:27:\"term-name/style-rtl.min.css\";i:550;s:19:\"term-name/style.css\";i:551;s:23:\"term-name/style.min.css\";i:552;s:28:\"term-template/editor-rtl.css\";i:553;s:32:\"term-template/editor-rtl.min.css\";i:554;s:24:\"term-template/editor.css\";i:555;s:28:\"term-template/editor.min.css\";i:556;s:27:\"term-template/style-rtl.css\";i:557;s:31:\"term-template/style-rtl.min.css\";i:558;s:23:\"term-template/style.css\";i:559;s:27:\"term-template/style.min.css\";i:560;s:27:\"text-columns/editor-rtl.css\";i:561;s:31:\"text-columns/editor-rtl.min.css\";i:562;s:23:\"text-columns/editor.css\";i:563;s:27:\"text-columns/editor.min.css\";i:564;s:26:\"text-columns/style-rtl.css\";i:565;s:30:\"text-columns/style-rtl.min.css\";i:566;s:22:\"text-columns/style.css\";i:567;s:26:\"text-columns/style.min.css\";i:568;s:19:\"verse/style-rtl.css\";i:569;s:23:\"verse/style-rtl.min.css\";i:570;s:15:\"verse/style.css\";i:571;s:19:\"verse/style.min.css\";i:572;s:20:\"video/editor-rtl.css\";i:573;s:24:\"video/editor-rtl.min.css\";i:574;s:16:\"video/editor.css\";i:575;s:20:\"video/editor.min.css\";i:576;s:19:\"video/style-rtl.css\";i:577;s:23:\"video/style-rtl.min.css\";i:578;s:15:\"video/style.css\";i:579;s:19:\"video/style.min.css\";i:580;s:19:\"video/theme-rtl.css\";i:581;s:23:\"video/theme-rtl.min.css\";i:582;s:15:\"video/theme.css\";i:583;s:19:\"video/theme.min.css\";}}','on');
INSERT INTO `wp_options` VALUES (126,'recovery_keys','a:0:{}','off');
INSERT INTO `wp_options` VALUES (128,'theme_mods_twentytwentyfive','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1770198766;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (129,'_transient_wp_styles_for_blocks','a:2:{s:4:\"hash\";s:32:\"bb0724c7bd62f3312bedc6ab662b3d3d\";s:6:\"blocks\";a:6:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:18:\"core/term-template\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}','on');
INSERT INTO `wp_options` VALUES (143,'can_compress_scripts','0','on');
INSERT INTO `wp_options` VALUES (156,'finished_updating_comment_type','1','auto');
INSERT INTO `wp_options` VALUES (157,'WPLANG','fr_FR','auto');
INSERT INTO `wp_options` VALUES (158,'new_admin_email','marco.mathilde@orange.fr','auto');
INSERT INTO `wp_options` VALUES (173,'current_theme','Portfolio Mathilde','auto');
INSERT INTO `wp_options` VALUES (174,'theme_mods_hello-elementor','a:4:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:6:\"menu-1\";i:4;}s:18:\"custom_css_post_id\";i:36;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1770382284;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}','off');
INSERT INTO `wp_options` VALUES (175,'theme_switched','','auto');
INSERT INTO `wp_options` VALUES (176,'hello_theme_version','3.4.6','auto');
INSERT INTO `wp_options` VALUES (179,'elementor_connect_site_key','d6c122b8854eb75c2382c649cf2c205f','auto');
INSERT INTO `wp_options` VALUES (180,'_hello-elementor_notifications','a:2:{s:7:\"timeout\";i:1770425484;s:5:\"value\";s:8157:\"[{\"id\":\"hello-theme-3.4.6\",\"title\":\"3.4.6 - 2026-01-21\",\"description\":\"\\n            <ul>\\n                <li>Tweak: Updated Elementor assets<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.4.5\",\"title\":\"3.4.5 - 2025-10-27\",\"description\":\"\\n            <ul>\\n\\t\\t\\t\\t<li>New: Add theme home to Finder<\\/li>\\n\\t\\t\\t\\t<li>Tweak: Improve banner behavior after clicking on action button<\\/li>\\n\\t\\t\\t\\t<li>Fix: Load styles correctly in Gutenberg pages<\\/li>\\n\\t\\t\\t\\t<li>Fix: Do not change menu name after Elementor activation<\\/li>\\n\\t\\t\\t\\t<li>Fix: Ensure quicklinks works correctly from home page<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.4.4\",\"title\":\"3.4.4 - 2025-06-08\",\"description\":\"\\n            <ul>\\n\\t\\t\\t\\t<li>Tweak: Improve Header\\/Footer edit access from theme Home<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.4.3\",\"title\":\"3.4.3 - 2025-05-26\",\"description\":\"\\n            <ul>\\n\\t\\t\\t\\t<li>Fix: Settings page empty after 3.4.0 in translated sites<\\/li>\\n\\t\\t\\t\\t<li>Fix: PHP 8.4 deprecation notice<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.4.2\",\"title\":\"3.4.2 - 2025-05-19\",\"description\":\"\\n            <ul>\\n\\t\\t\\t\\t<li>Tweak: Set Home links font weight to regular<\\/li>\\n  \\t\\t        <li>Tweak: Dart SASS 3.0.0 - resolve scss deprecated warnings<\\/li>\\n    \\t\\t    <li>Fix: Settings page empty after 3.4.0<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.4.0\",\"title\":\"3.4.0 - 2025-05-05\",\"description\":\"\\n            <ul>\\n                <li>New: Added Theme Home<\\/li>\\n\\t\\t\\t\\t<li>Tweak: Update theme settings page style<\\/li>\\n\\t\\t\\t\\t<li>Tweak: Update tested up to version 6.8<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.3.0\",\"title\":\"3.3.0 - 2025-01-21\",\"description\":\"\\n            <ul>\\n                <li>Tweak: Added changelog link in theme settings<\\/li>\\n\\t\\t\\t\\t<li>Tweak: Updated minimum required Safari version to 15.5<\\/li>\\n  \\t\\t        <li>Tweak: Update autoprefixer to latest versions<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.2.1\",\"title\":\"3.2.1 - 2024-12-16\",\"description\":\"\\n            <ul>\\n                <li>\\n                    Fix: Gutenberg editor expanded disproportionately after adding support for <code>theme.json<\\/code>\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/430\\\" target=\\\"_blank\\\">#430<\\/a>)\\n                <\\/li>\\n                <li>Fix: Use CSS logical properties in the theme<\\/li>\\n                <li>Fix: Add ARIA attributes to header nav menu<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.2.0\",\"title\":\"3.2.0 - 2024-12-15\",\"description\":\"\\n            <ul>\\n                <li>Tweak: Convert classic to hybrid theme with block-editor support<\\/li>\\n                <li>Tweak: Added new design options to header\\/footer<\\/li>\\n                <li>Tweak: Update <code>Tested up to 6.7<\\/code><\\/li>\\n                <li>\\n                    Fix: Minify JS files\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/419\\\" target=\\\"_blank\\\">#419<\\/a>)\\n                <\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.1.1\",\"title\":\"3.1.1 - 2024-07-30\",\"description\":\"\\n            <ul>\\n                <li>Fix: Use consistent <code>&lt;h2&gt;<\\/code> for comments title and comment form<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.1.0\",\"title\":\"3.1.0 - 2024-06-19\",\"description\":\"\\n            <ul>\\n                <li>Tweak: Update <code>Requires PHP 7.4<\\/code><\\/li>\\n                <li>Tweak: Update <code>Tested up to 6.5<\\/code><\\/li>\\n                <li>Tweak: Add the ability to style the brand layout<\\/li>\\n                <li>Tweak: Remove deprecated Elementor code<\\/li>\\n                <li>Tweak: Restore default focus styling inside the theme<\\/li>\\n                <li>Tweak: Add <code>aria-label<\\/code> attribute to various <code>&lt;nav&gt;<\\/code> elements<\\/li>\\n                <li>Tweak: Improve mobile menu keyboard accessibility<\\/li>\\n                <li>Tweak: Semantic mobile menu toggle button<\\/li>\\n                <li>Fix: The header renders redundant <code>&lt;p&gt;<\\/code> when tagline is empty<\\/li>\\n                <li>Fix: Single post renders redundant wrapping <code>&lt;div&gt;<\\/code> when it has no tags<\\/li>\\n                <li>Fix: Remove redundant wrapping <code>&lt;div&gt;<\\/code> from <code>wp_nav_menu()<\\/code> output<\\/li>\\n                <li>Fix: Wrap page <code>&lt;h1&gt;<\\/code> with <code>&lt;div&gt;<\\/code>, not <code>&lt;header&gt;<\\/code><\\/li>\\n                <li>Fix: Use consistent <code>&lt;h3&gt;<\\/code> for comments title and comment form<\\/li>\\n                <li>Fix: Remove heading tags from dynamic header\\/footer<\\/li>\\n                <li>\\n                    Fix: Mobile Menu hamburger is not visible for logged-out users in some cases\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/369\\\" target=\\\"_blank\\\">#369<\\/a>)\\n                <\\/li>\\n                <li>Fix: Remove duplicate ID attributes in the header mobile menu<\\/li>\\n                <li>\\n                    Fix: Remove redundant table styles\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/311\\\" target=\\\"_blank\\\">#311<\\/a>)\\n                <\\/li>\\n                <li>Fix: Remove redundant space below Site Logo in the header\\/footer<\\/li>\\n                <li>Fix: Remove redundant CSS from dynamic header\\/footer layout<\\/li>\\n                <li>\\n                    Fix: Separate post tags in single post\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/304\\\" target=\\\"_blank\\\">#304<\\/a>)\\n                <\\/li>\\n                <li>Fix: Display <code>the_tags()<\\/code> after <code>wp_link_pages()<\\/code><\\/li>\\n                <li>Fix: Remove page break navigation from archives when using <code>&lt;!--nextpage--&gt;<\\/code><\\/li>\\n                <li>Fix: Style posts pagination component layout<\\/li>\\n                <li>Fix: Add RTL support to pagination arrows in archive pages<\\/li>\\n                <li>\\n                    Fix: Update pagination prev\\/next labels and positions\\n                    (<a href=\\\"https:\\/\\/github.com\\/elementor\\/hello-theme\\/issues\\/404\\\" target=\\\"_blank\\\">#404<\\/a>)\\n                <\\/li>\\n                <li>Fix: Check if Elementor is loaded when using dynamic header & footer<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.0.2\",\"title\":\"3.0.2 - 2024-05-28\",\"description\":\"\\n            <ul>\\n                <li>Internal: Version bump release to refresh WordPress repository<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.0.1\",\"title\":\"3.0.1 - 2024-01-24\",\"description\":\"\\n            <ul>\\n                <li>Fix: Harden security for admin notice dismiss button<\\/li>\\n                <li>Fix: Add <code>alt<\\/code> attribute to all the images in the dashboard<\\/li>\\n            <\\/ul>\"},{\"id\":\"hello-theme-3.0.0\",\"title\":\"3.0.0 - 2023-12-26\",\"description\":\"\\n            <ul>\\n                <li>New: Option to disable cross-site header & footer<\\/li>\\n                <li>Tweak: Update <code>Requires PHP 7.3<\\/code><\\/li>\\n                <li>Tweak: Update <code>Tested up to 6.4<\\/code><\\/li>\\n                <li>Tweak: Move cross-site header & footer styles to a separate CSS file<\\/li>\\n                <li>Tweak: Don\'t load <code>header-footer.min.css<\\/code> when disabling header & footer<\\/li>\\n                <li>Tweak: Don\'t load <code>hello-frontend.min.js<\\/code> when disabling header & footer<\\/li>\\n                <li>Tweak: Replace jQuery code with vanilla JS in the frontend<\\/li>\\n                <li>Tweak: Replace jQuery code with vanilla JS in WordPress admin<\\/li>\\n                <li>Tweak: Remove unused JS code from the frontend<\\/li>\\n                <li>Tweak: Remove unused CSS code from the editor<\\/li>\\n                <li>Tweak: Remove unnecessary <code>role<\\/code> attributes from HTML landmark elements<\\/li>\\n                <li>Tweak: Link from Elementor Site Settings to Hello Theme Settings<\\/li>\\n                <li>Fix: Dynamic script version for better caching<\\/li>\\n            <\\/ul>\"}]\";}','off');
INSERT INTO `wp_options` VALUES (184,'nav_menu_options','a:1:{s:8:\"auto_add\";a:0:{}}','auto');
INSERT INTO `wp_options` VALUES (185,'_site_transient_wp_plugin_dependencies_plugin_data','a:0:{}','off');
INSERT INTO `wp_options` VALUES (186,'recently_activated','a:0:{}','off');
INSERT INTO `wp_options` VALUES (200,'elementor_active_kit','13','auto');
INSERT INTO `wp_options` VALUES (201,'elementor_font_display','swap','auto');
INSERT INTO `wp_options` VALUES (205,'elementor_landing_pages_activation','0','auto');
INSERT INTO `wp_options` VALUES (206,'elementor_checklist','{\"last_opened_timestamp\":null,\"first_closed_checklist_in_editor\":true,\"is_popup_minimized\":false,\"steps\":{\"add_logo\":{\"is_marked_completed\":false,\"is_immutable_completed\":false},\"set_fonts_and_colors\":{\"is_marked_completed\":false,\"is_immutable_completed\":false},\"create_pages\":{\"is_marked_completed\":false,\"is_immutable_completed\":false},\"setup_header\":{\"is_marked_completed\":false,\"is_immutable_completed\":false},\"assign_homepage\":{\"is_marked_completed\":false,\"is_immutable_completed\":false}},\"should_open_in_editor\":false}','auto');
INSERT INTO `wp_options` VALUES (207,'elementor_version','3.35.5','auto');
INSERT INTO `wp_options` VALUES (208,'elementor_install_history','a:4:{s:6:\"3.35.0\";i:1770200588;s:6:\"3.35.3\";i:1770375287;s:6:\"3.35.4\";i:1770890415;s:6:\"3.35.5\";i:1772118217;}','auto');
INSERT INTO `wp_options` VALUES (209,'elementor_events_db_version','1.0.0','off');
INSERT INTO `wp_options` VALUES (210,'_elementor_ab_testing_data','a:2:{s:7:\"timeout\";i:1770378945;s:5:\"value\";s:273:\"[{\"coreOnboarding\":{\"emphasizeConnectBenefits101\":false,\"embedConnectInOnboarding102\":false,\"onboardingStartsWithLogin103\":false,\"offerThemeChoicesHelloBiz201\":true,\"emphasizeThemeValueAudience202\":false,\"updateCopyVisuals401\":false,\"reduceHierarchyBlankOption402\":false}}]\";}','off');
INSERT INTO `wp_options` VALUES (211,'elementor_onboarded','1','auto');
INSERT INTO `wp_options` VALUES (212,'_elementor_installed_time','1770200657','auto');
INSERT INTO `wp_options` VALUES (213,'elementor_remote_info_feed_data','a:3:{i:0;a:5:{s:5:\"title\";s:59:\"The atomic foundation of version 4 is ready for real sites!\";s:7:\"excerpt\";s:296:\"The alpha phase is complete. Version 4 is now in beta, and the atomic foundation is ready to be used on real sites! This is the final step before the official release of version 4.0, activating the new features automatically on new sites, and becoming the default editing experience in Elementor.\";s:7:\"created\";i:1770651621;s:5:\"badge\";s:3:\"NEW\";s:3:\"url\";s:113:\"https://elementor.com/blog/editor-4-beta/?utm_source=wp-overview-widget&utm_medium=wp-dash&utm_campaign=news-feed\";}i:1;a:5:{s:5:\"title\";s:79:\"Introducing Elementor 3.33: Variables Manager, Custom CSS, Blend Modes, & more!\";s:7:\"excerpt\";s:340:\"Elementor 3.33 builds on the foundation of Editor V4, continuing our mission to create a faster, more scalable, and more intuitive design experience for Web Creators. With the addition of the Variables Manager, element-level Custom CSS, Background Clipping, and Blend Modes, designers have more creative precision and consistency than ever.\";s:7:\"created\";i:1762944115;s:5:\"badge\";s:3:\"NEW\";s:3:\"url\";s:145:\"https://elementor.com/blog/elementor-333-v4-variables-manager-custom-css/?utm_source=wp-overview-widget&utm_medium=wp-dash&utm_campaign=news-feed\";}i:2;a:5:{s:5:\"title\";s:76:\"Introducing Elementor 3.32: Transitions, Transform, Size Variables, and More\";s:7:\"excerpt\";s:250:\"Elementor 3.32 is here, accelerating Editor V4 Alpha with transform controls and layered transitions, system-wide Size Variables and streamlined class management. This release empowers you to build more consistent, dynamic, and professional websites.\";s:7:\"created\";i:1759243152;s:5:\"badge\";s:3:\"NEW\";s:3:\"url\";s:138:\"https://elementor.com/blog/elementor-332-v4-transform-transitions/?utm_source=wp-overview-widget&utm_medium=wp-dash&utm_campaign=news-feed\";}}','off');
INSERT INTO `wp_options` VALUES (220,'e_editor_counter','9','auto');
INSERT INTO `wp_options` VALUES (223,'_elementor_free_to_pro_upsell','a:2:{s:7:\"timeout\";i:1770393861;s:5:\"value\";s:723:\"[{\"id\":\"animated_headline\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/animated_headline.jpg\"},{\"id\":\"video_playlist\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/video_playlist.jpg\"},{\"id\":\"cta\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/cta.jpg\"},{\"id\":\"testimonial_widget\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/testimonial_widget.jpg\"},{\"id\":\"image_carousel\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/image_carousel.jpg\"},{\"id\":\"connect-pro-upgrade\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/free-to-pro-upsell\\/v1\\/images\\/connect-pro-upgrade.jpg\"}]\";}','off');
INSERT INTO `wp_options` VALUES (224,'_elementor_notifications_data','a:2:{s:7:\"timeout\";i:1770393862;s:5:\"value\";s:12018:\"[{\"id\":\"one-launch\",\"title\":\"Introducing Elementor One\",\"description\":\"The complete website building experience. All the tools to create, optimize, and manage websites, unified under one roof.\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/one-launch.png\",\"chipTags\":[\"New Launch\"],\"cta\":\"Explore Elementor One\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/launch-whats-new\"},{\"id\":\"atomic-tabs-3.34\",\"title\":\"Atomic Tabs\",\"description\":\"Nest any type of content inside tab triggers or content panels, unlocking a truly atomic way of design.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/tabs-3.34.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.34-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"interactions-3.34\",\"title\":\"Entrance Interactions\",\"description\":\"Add subtle, performance\\u2011minded Fade, Scale or Slide effects to your elements from the new Interaction panel.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/interactions-3.34.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.34-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"variables-manager-3.33\",\"title\":\"Variables Manager\",\"description\":\"Centralize and control all your color, typography, and size tokens for consistent, scalable design systems.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.33-variables-manager.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.33-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"custom-css-3.33\",\"title\":\"Custom CSS\",\"description\":\"Write isolated, responsive, and state-based CSS directly inside atomic elements for pixel-perfect control.\",\"topic\":\"Elementor Pro 3.33\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.33-custom-css.png\",\"chipPlan\":\"Pro\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.33-blog\\/\",\"readMoreText\":\"Learn More\",\"conditions\":[[{\"type\":\"plugin\",\"plugin\":\"elementor-pro\\/elementor-pro.php\"}]]},{\"id\":\"custom-css-3.33\",\"title\":\"Custom CSS\",\"description\":\"Write isolated, responsive, and state-based CSS directly inside atomic elements for pixel-perfect control.\",\"topic\":\"Elementor Pro 3.33\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.33-custom-css.png\",\"chipTags\":[\"New Feature\"],\"cta\":\"Upgrade now\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.33-custom-css\\/\"},{\"id\":\"blend-mode-3.33\",\"title\":\"Blend Mode\",\"description\":\"Layer and blend visuals to create depth, contrast, and cinematic design effects.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.33-blend.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.33-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"transform-3.32\",\"title\":\"Design with depth using Transform\",\"description\":\"Move, scale, rotate, and skew any element with ease. Transform controls add depth, stacked effects, and seamless States for hover, focus, and active micro-interactions.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.32-transform.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.32-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"size-variable-3.32\",\"title\":\"Consistency with Size Variables\",\"description\":\"Define reusable values for properties like spacing or typography, then update them once to scale changes instantly across your site.\",\"topic\":\"Elementor Pro 3.32\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.32-size-variables.png\",\"chipPlan\":\"Pro\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.32-blog\\/\",\"readMoreText\":\"Learn More\",\"conditions\":[[{\"type\":\"plugin\",\"plugin\":\"elementor-pro\\/elementor-pro.php\"}]]},{\"id\":\"size-variable-3.32\",\"title\":\"Consistency with Size Variables\",\"description\":\"Define reusable values for properties like spacing or typography, then update them once to scale changes instantly across your site.\",\"topic\":\"Elementor Pro 3.32\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.32-size-variables.png\",\"chipTags\":[\"New Feature\"],\"cta\":\"Upgrade now\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.32-size-variable\\/\"},{\"id\":\"transitions-3.32\",\"title\":\"Smooth interactions with Transitions\",\"description\":\"Bring polish to every interaction. Transitions let you animate style changes smoothly between states. In Pro, layer multiple transitions by property for refined, modern micro-animations.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.32-transition.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.32-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"variables-3.31\",\"title\":\"Scalable design with Variables\",\"description\":\"Define once, reuse everywhere. Color & Font Variables help you build consistent, scalable design systems that update globally and are perfect for large sites or teams.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.31-variables.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.31-v4-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"filters-3.31\",\"title\":\"Visual effects with Filters and Backdrop Filters\",\"description\":\"Apply multiple Filters like blur, brightness, and contrast. Stack, reorder, and preview in real time without writing a line of code.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.31-filters.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.31-v4-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"ally-assistant\",\"title\":\"New! Fix accessibility issues with Ally Assistant\",\"description\":\"Scan any page for accessibility issues and fix them in one click. From color contrast to missing alt text, Ally Assistant provides guided steps or AI-powered fixes to make your site more inclusive.\",\"topic\":\"Ally by Elementor\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/ally-assistant.png\",\"chipTags\":[\"New Feature\"],\"cta\":\"Scan for free\",\"ctaLink\":\"http:\\/\\/go.elementor.com\\/acc-assistant-launch-whats-new\",\"conditions\":[[{\"type\":\"plugin\",\"operator\":\"!=\",\"plugin\":\"pojo-accessibility\\/pojo-accessibility.php\"}]]},{\"id\":\"classes-3.31\",\"title\":\"Smarter Class Manager tools\",\"description\":\"Quickly locate and manage Global Classes with usage counts, a new locator panel, and full class search. Perfect for scaling and refactoring complex design systems.\",\"topic\":\"Editor V4\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.31-classes.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.31-v4-blog\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"attributes-3.31\",\"title\":\"Add semantic HTML with Attributes\",\"description\":\"Add custom HTML attributes like aria-*, data-*, and role to any element. Structure your markup for better accessibility, performance, and compliance.\",\"topic\":\"Elementor Pro 3.31\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.31-attributes.png\",\"chipPlan\":\"Pro\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.31-v4-blog\\/\",\"readMoreText\":\"Learn More\",\"conditions\":[[{\"type\":\"plugin\",\"plugin\":\"elementor-pro\\/elementor-pro.php\"}]]},{\"id\":\"attributes-3.31\",\"title\":\"Add semantic HTML with Attributes\",\"description\":\"Add custom HTML attributes like aria-*, data-*, and role to any element. Structure your markup for better accessibility, performance, and compliance.\",\"topic\":\"Elementor Pro 3.31\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/3.31-attributes.png\",\"chipTags\":[\"New Feature\"],\"cta\":\"Upgrade now\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.31-attributes\\/\"},{\"id\":\"cloud-websites-3.30\",\"title\":\"Full Website Templates in the cloud\",\"description\":\"Save and apply entire websites, including multiple pages, styles, site settings, media, and layout configurations - directly from the cloud.\",\"topic\":\"Elementor Pro 3.30\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/cloud-3.30.png\",\"chipPlan\":\"Pro\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.39-v4-blog\\/\",\"readMoreText\":\"Learn More\",\"conditions\":[[{\"type\":\"plugin\",\"plugin\":\"elementor-pro\\/elementor-pro.php\"}]]},{\"id\":\"cloud-websites-3.30\",\"title\":\"Full Website Templates in the cloud\",\"description\":\"Save and apply entire websites, including multiple pages, styles, site settings, media, and layout configurations - directly from the cloud.\",\"topic\":\"Elementor Pro 3.30\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/cloud-3.30.png\",\"chipTags\":[\"New Feature\"],\"cta\":\"Upgrade now\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/go-pro-notification-3.30-cloud-websites\\/\"},{\"id\":\"ally-notification\",\"title\":\"Just released! Ally - a new plugin for web accessibility & usability\",\"description\":\"Ally simplifies the complexities of making your website more accessible. With new regulations here and coming, making your website more usable and inclusive is no longer just an option, but a must.\",\"topic\":\"Ally by Elementor\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/ally-notification.png\",\"chipTags\":[\"New plugin\"],\"cta\":\"Get it free\",\"ctaLink\":\"https:\\/\\/wordpress.org\\/plugins\\/pojo-accessibility\\/\",\"conditions\":[[{\"type\":\"plugin\",\"operator\":\"!=\",\"plugin\":\"pojo-accessibility\\/pojo-accessibility.php\"}]]},{\"id\":\"ai-site-planner\",\"title\":\"Instant Sitemaps & Wireframes\",\"description\":\"Get your website plan in minutes with AI Site Planner. Describe your desired site and AI will generate a sitemap, brief and wireframe populated with initial content, ready for you to customize.\",\"topic\":\"Elementor AI\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/aI-site-planner.png\",\"chipTags\":[\"New Feature\"],\"link\":\"https:\\/\\/go.elementor.com\\/ai-notification-site-planner\\/\",\"readMoreText\":\"Learn More\"},{\"id\":\"image-optimizer-3.19\",\"title\":\"Effortlessly optimize images for a stunning, high-speed website with the Image Optimizer plugin.\",\"description\":\"Image Optimizer perfectly balances between image quality and performance to boost your website.  Resize, compress, and convert images to WebP, for faster loading times and and better user experience.\",\"topic\":\"Image Optimizer Plugin by Elementor\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/image-optimizer-3.19.png\",\"chipTags\":[\"New plugin\"],\"cta\":\"Get the Image Optimizer\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/io-notification-wp-dash-learn-more\\/\",\"conditions\":[[{\"type\":\"plugin\",\"operator\":\"!=\",\"plugin\":\"image-optimization\\/image-optimization.php\"}]]},{\"id\":\"5-star-rating-prompt\",\"title\":\"Love the New Features? Let Us Know with 5 Stars!\",\"description\":\"Help spread the word by telling the world what you love about Elementor.\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/5-star-rating-prompt.png\",\"cta\":\"Leave a Review\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/wp-dash-notification-five-stars\\/\"},{\"id\":\"site-mailer-introducing\",\"title\":\"Introducing Site Mailer\",\"description\":\"Keep your WordPress emails out of the spam folder with improved deliverability and an easy setup\\u2014no need for an SMTP plugin or complicated configurations.\",\"topic\":\"Site Mailer Plugin by Elementor\",\"imageSrc\":\"https:\\/\\/assets.elementor.com\\/notifications\\/v1\\/images\\/Site-mailer.png\",\"chipTags\":[\"New plugin\"],\"cta\":\"Start Free Trial\",\"ctaLink\":\"https:\\/\\/go.elementor.com\\/sm-wp-dash-whatsnew\\/\",\"conditions\":[[{\"type\":\"plugin\",\"operator\":\"!=\",\"plugin\":\"site-mailer\\/site-mailer.php\"}]]}]\";}','off');
INSERT INTO `wp_options` VALUES (227,'_elementor_v4_promotions','a:2:{s:7:\"timeout\";i:1770393862;s:5:\"value\";s:862:\"[{\"customCss\":{\"title\":\"Custom CSS\",\"content\":\"Add custom CSS to refine and enrich the appearance of any element on your site.\",\"ctaUrl\":\"https:\\/\\/go.elementor.com\\/go-pro-style-custom-css\\/\",\"image\":\"https:\\/\\/assets.elementor.com\\/packages\\/v1\\/images\\/custom_css_promotion.png\"},\"displayConditions\":{\"title\":\"Display conditions\",\"content\":\"Control when and where elements are shown across your site.\",\"ctaUrl\":\"https:\\/\\/go.elementor.com\\/go-pro-display-conditions-modal\\/\",\"image\":\"https:\\/\\/assets.elementor.com\\/packages\\/v1\\/images\\/display_conditions_promotion.png\"},\"attributes\":{\"title\":\"Attributes\",\"content\":\"Add custom attributes when you need deeper customization and better accessibility.\",\"ctaUrl\":\"https:\\/\\/go.elementor.com\\/go-pro-attributes-modal\\/\",\"image\":\"https:\\/\\/assets.elementor.com\\/packages\\/v1\\/images\\/attributes_promotion.png\"}}]\";}','off');
INSERT INTO `wp_options` VALUES (231,'action_scheduler_hybrid_store_demarkation','21','auto');
INSERT INTO `wp_options` VALUES (232,'schema-ActionScheduler_StoreSchema','8.0.1770201727','auto');
INSERT INTO `wp_options` VALUES (233,'schema-ActionScheduler_LoggerSchema','3.0.1770201728','auto');
INSERT INTO `wp_options` VALUES (234,'wpforms_version','1.9.9.2','auto');
INSERT INTO `wp_options` VALUES (235,'wpforms_version_lite','1.9.9.2','auto');
INSERT INTO `wp_options` VALUES (236,'wpforms_activated','a:1:{s:4:\"lite\";i:1770201728;}','auto');
INSERT INTO `wp_options` VALUES (242,'wpforms_versions_lite','a:17:{s:5:\"1.5.9\";i:0;s:7:\"1.6.7.2\";i:0;s:5:\"1.6.8\";i:0;s:5:\"1.7.5\";i:0;s:7:\"1.7.5.1\";i:0;s:5:\"1.7.7\";i:0;s:5:\"1.8.2\";i:0;s:5:\"1.8.3\";i:0;s:5:\"1.8.4\";i:0;s:5:\"1.8.6\";i:0;s:5:\"1.8.7\";i:0;s:5:\"1.9.1\";i:0;s:5:\"1.9.2\";i:0;s:5:\"1.9.7\";i:0;s:7:\"1.9.8.6\";i:0;s:7:\"1.9.9.2\";i:1770201728;s:7:\"1.9.9.3\";i:1772118203;}','auto');
INSERT INTO `wp_options` VALUES (243,'wpforms_constant_contact_version','3','auto');
INSERT INTO `wp_options` VALUES (244,'widget_wpforms-widget','a:1:{s:12:\"_multiwidget\";i:1;}','auto');
INSERT INTO `wp_options` VALUES (247,'wpforms_settings','a:3:{s:13:\"modern-markup\";s:1:\"1\";s:20:\"modern-markup-is-set\";b:1;s:26:\"modern-markup-hide-setting\";b:1;}','auto');
INSERT INTO `wp_options` VALUES (248,'action_scheduler_lock_async-request-runner','69a06126404846.93729717|1772118370','no');
INSERT INTO `wp_options` VALUES (249,'_wpforms_transient_timeout_addons.json','1772526804','off');
INSERT INTO `wp_options` VALUES (250,'_wpforms_transient_addons.json','1771922004','off');
INSERT INTO `wp_options` VALUES (251,'wpforms_admin_notices','a:1:{s:14:\"review_request\";a:2:{s:4:\"time\";i:1770201729;s:9:\"dismissed\";b:0;}}','auto');
INSERT INTO `wp_options` VALUES (254,'_wpforms_transient_upload_htaccess_file','a:3:{s:4:\"size\";i:737;s:5:\"mtime\";i:1770393342;s:5:\"ctime\";i:1770370081;}','on');
INSERT INTO `wp_options` VALUES (255,'_wpforms_transient_wpforms_C:/Users/marco/Local Sites/cequevousvoulez/app/public/wp-content/uploads/wpforms/cache/.htaccess_file','a:3:{s:4:\"size\";i:484;s:5:\"mtime\";i:1770201793;s:5:\"ctime\";i:1770201730;}','on');
INSERT INTO `wp_options` VALUES (256,'wpforms_splash_version','1.9.9','auto');
INSERT INTO `wp_options` VALUES (264,'_wpforms_transient_timeout_docs.json','1772526805','off');
INSERT INTO `wp_options` VALUES (265,'_wpforms_transient_docs.json','1771922005','off');
INSERT INTO `wp_options` VALUES (266,'_wpforms_transient_timeout_templates.json','1772722994','off');
INSERT INTO `wp_options` VALUES (267,'_wpforms_transient_templates.json','1772118194','off');
INSERT INTO `wp_options` VALUES (268,'wpforms_builder_opened_date','1770201792','off');
INSERT INTO `wp_options` VALUES (269,'wpforms_challenge','a:13:{s:6:\"status\";s:8:\"canceled\";s:4:\"step\";i:2;s:7:\"user_id\";i:1;s:7:\"form_id\";i:21;s:10:\"embed_page\";i:0;s:16:\"embed_page_title\";s:0:\"\";s:16:\"started_date_gmt\";s:19:\"2026-02-04 10:43:19\";s:17:\"finished_date_gmt\";s:19:\"2026-02-04 10:43:48\";s:13:\"seconds_spent\";i:25;s:12:\"seconds_left\";i:275;s:13:\"feedback_sent\";b:0;s:19:\"feedback_contact_me\";b:0;s:13:\"window_closed\";s:1:\"1\";}','auto');
INSERT INTO `wp_options` VALUES (270,'wpforms_templates_hash','aed0bdaf1399bbe54f5829be55d7c267','auto');
INSERT INTO `wp_options` VALUES (271,'action_scheduler_migration_status','complete','auto');
INSERT INTO `wp_options` VALUES (272,'as_has_wp_comment_logs','no','on');
INSERT INTO `wp_options` VALUES (274,'wpforms_process_forms_locator_status','completed','auto');
INSERT INTO `wp_options` VALUES (275,'wpforms_forms_first_created','1770201817','off');
INSERT INTO `wp_options` VALUES (277,'wpforms_notifications','a:4:{s:4:\"feed\";a:0:{}s:6:\"events\";a:0:{}s:9:\"dismissed\";a:0:{}s:6:\"update\";i:1772273547;}','auto');
INSERT INTO `wp_options` VALUES (280,'wpforms_crypto_secret_key','uo1k58VzmRsQdSzVKCpzWm2avGgMbhZ+B831KrO3SMs=','auto');
INSERT INTO `wp_options` VALUES (285,'yoast_migrations_free','a:1:{s:7:\"version\";s:4:\"27.0\";}','auto');
INSERT INTO `wp_options` VALUES (286,'wpseo','a:122:{s:8:\"tracking\";b:0;s:16:\"toggled_tracking\";b:0;s:22:\"license_server_version\";b:0;s:15:\"ms_defaults_set\";b:0;s:40:\"ignore_search_engines_discouraged_notice\";b:0;s:19:\"indexing_first_time\";b:1;s:16:\"indexing_started\";b:0;s:15:\"indexing_reason\";s:20:\"taxonomy_made_public\";s:29:\"indexables_indexing_completed\";b:0;s:13:\"index_now_key\";s:0:\"\";s:7:\"version\";s:4:\"27.0\";s:16:\"previous_version\";s:4:\"26.9\";s:20:\"disableadvanced_meta\";b:1;s:30:\"enable_headless_rest_endpoints\";b:1;s:17:\"ryte_indexability\";b:0;s:11:\"baiduverify\";s:0:\"\";s:12:\"googleverify\";s:0:\"\";s:8:\"msverify\";s:0:\"\";s:12:\"yandexverify\";s:0:\"\";s:12:\"ahrefsverify\";s:0:\"\";s:9:\"site_type\";s:0:\"\";s:20:\"has_multiple_authors\";s:0:\"\";s:16:\"environment_type\";s:0:\"\";s:23:\"content_analysis_active\";b:1;s:23:\"keyword_analysis_active\";b:1;s:34:\"inclusive_language_analysis_active\";b:0;s:21:\"enable_admin_bar_menu\";b:1;s:26:\"enable_cornerstone_content\";b:1;s:18:\"enable_xml_sitemap\";b:1;s:24:\"enable_text_link_counter\";b:1;s:16:\"enable_index_now\";b:1;s:19:\"enable_ai_generator\";b:1;s:22:\"ai_enabled_pre_default\";b:0;s:22:\"show_onboarding_notice\";b:1;s:18:\"first_activated_on\";i:1770202103;s:13:\"myyoast-oauth\";b:0;s:26:\"semrush_integration_active\";b:1;s:14:\"semrush_tokens\";a:0:{}s:20:\"semrush_country_code\";s:2:\"us\";s:19:\"permalink_structure\";s:12:\"/%postname%/\";s:8:\"home_url\";s:21:\"http://porfolio.local\";s:18:\"dynamic_permalinks\";b:0;s:17:\"category_base_url\";s:0:\"\";s:12:\"tag_base_url\";s:0:\"\";s:21:\"custom_taxonomy_slugs\";a:5:{s:22:\"elementor_library_type\";s:22:\"elementor_library_type\";s:26:\"elementor_library_category\";s:26:\"elementor_library_category\";s:16:\"wpforms_form_tag\";s:16:\"wpforms_form_tag\";s:10:\"competence\";s:10:\"competence\";s:8:\"objectif\";s:8:\"objectif\";}s:29:\"enable_enhanced_slack_sharing\";b:1;s:23:\"enable_metabox_insights\";b:1;s:23:\"enable_link_suggestions\";b:1;s:26:\"algolia_integration_active\";b:0;s:14:\"import_cursors\";a:0:{}s:13:\"workouts_data\";a:1:{s:13:\"configuration\";a:1:{s:13:\"finishedSteps\";a:0:{}}}s:28:\"configuration_finished_steps\";a:0:{}s:36:\"dismiss_configuration_workout_notice\";b:0;s:34:\"dismiss_premium_deactivated_notice\";b:0;s:19:\"importing_completed\";a:0:{}s:26:\"wincher_integration_active\";b:1;s:14:\"wincher_tokens\";a:0:{}s:36:\"wincher_automatically_add_keyphrases\";b:0;s:18:\"wincher_website_id\";s:0:\"\";s:18:\"first_time_install\";b:1;s:34:\"should_redirect_after_install_free\";b:0;s:34:\"activation_redirect_timestamp_free\";i:1770202104;s:18:\"remove_feed_global\";b:0;s:27:\"remove_feed_global_comments\";b:0;s:25:\"remove_feed_post_comments\";b:0;s:19:\"remove_feed_authors\";b:0;s:22:\"remove_feed_categories\";b:0;s:16:\"remove_feed_tags\";b:0;s:29:\"remove_feed_custom_taxonomies\";b:0;s:22:\"remove_feed_post_types\";b:0;s:18:\"remove_feed_search\";b:0;s:21:\"remove_atom_rdf_feeds\";b:0;s:17:\"remove_shortlinks\";b:0;s:21:\"remove_rest_api_links\";b:0;s:20:\"remove_rsd_wlw_links\";b:0;s:19:\"remove_oembed_links\";b:0;s:16:\"remove_generator\";b:0;s:20:\"remove_emoji_scripts\";b:0;s:24:\"remove_powered_by_header\";b:0;s:22:\"remove_pingback_header\";b:0;s:28:\"clean_campaign_tracking_urls\";b:0;s:16:\"clean_permalinks\";b:0;s:32:\"clean_permalinks_extra_variables\";s:0:\"\";s:14:\"search_cleanup\";b:0;s:20:\"search_cleanup_emoji\";b:0;s:23:\"search_cleanup_patterns\";b:0;s:22:\"search_character_limit\";i:50;s:20:\"deny_search_crawling\";b:0;s:21:\"deny_wp_json_crawling\";b:0;s:20:\"deny_adsbot_crawling\";b:0;s:19:\"deny_ccbot_crawling\";b:0;s:29:\"deny_google_extended_crawling\";b:0;s:20:\"deny_gptbot_crawling\";b:0;s:27:\"redirect_search_pretty_urls\";b:0;s:29:\"least_readability_ignore_list\";a:0:{}s:27:\"least_seo_score_ignore_list\";a:0:{}s:23:\"most_linked_ignore_list\";a:0:{}s:24:\"least_linked_ignore_list\";a:0:{}s:28:\"indexables_page_reading_list\";a:5:{i:0;b:0;i:1;b:0;i:2;b:0;i:3;b:0;i:4;b:0;}s:25:\"indexables_overview_state\";s:21:\"dashboard-not-visited\";s:28:\"last_known_public_post_types\";a:4:{i:0;s:4:\"post\";i:1;s:4:\"page\";i:2;s:18:\"e-floating-buttons\";i:3;s:7:\"projets\";}s:28:\"last_known_public_taxonomies\";a:5:{i:0;s:8:\"category\";i:1;s:8:\"post_tag\";i:2;s:11:\"post_format\";i:3;s:10:\"competence\";i:4;s:8:\"objectif\";}s:23:\"last_known_no_unindexed\";a:1:{s:40:\"wpseo_total_unindexed_post_type_archives\";i:1770202258;}s:14:\"new_post_types\";a:1:{i:4;s:9:\"objectifs\";}s:14:\"new_taxonomies\";a:1:{i:4;s:8:\"objectif\";}s:34:\"show_new_content_type_notification\";b:1;s:44:\"site_kit_configuration_permanently_dismissed\";b:0;s:18:\"site_kit_connected\";b:0;s:37:\"site_kit_tracking_setup_widget_loaded\";s:3:\"yes\";s:41:\"site_kit_tracking_first_interaction_stage\";s:7:\"install\";s:40:\"site_kit_tracking_last_interaction_stage\";s:7:\"install\";s:52:\"site_kit_tracking_setup_widget_temporarily_dismissed\";s:2:\"no\";s:52:\"site_kit_tracking_setup_widget_permanently_dismissed\";s:2:\"no\";s:31:\"google_site_kit_feature_enabled\";b:0;s:25:\"ai_free_sparks_started_on\";N;s:15:\"enable_llms_txt\";b:0;s:15:\"last_updated_on\";i:1772118231;s:17:\"default_seo_title\";a:0:{}s:21:\"default_seo_meta_desc\";a:0:{}s:18:\"first_activated_by\";i:1;s:16:\"enable_task_list\";b:1;s:13:\"enable_schema\";b:1;}','auto');
INSERT INTO `wp_options` VALUES (287,'wpseo_titles','a:151:{s:17:\"forcerewritetitle\";b:0;s:9:\"separator\";s:7:\"sc-dash\";s:16:\"title-home-wpseo\";s:42:\"%%sitename%% %%page%% %%sep%% %%sitedesc%%\";s:18:\"title-author-wpseo\";s:41:\"%%name%%, Author at %%sitename%% %%page%%\";s:19:\"title-archive-wpseo\";s:38:\"%%date%% %%page%% %%sep%% %%sitename%%\";s:18:\"title-search-wpseo\";s:63:\"You searched for %%searchphrase%% %%page%% %%sep%% %%sitename%%\";s:15:\"title-404-wpseo\";s:35:\"Page not found %%sep%% %%sitename%%\";s:25:\"social-title-author-wpseo\";s:8:\"%%name%%\";s:26:\"social-title-archive-wpseo\";s:8:\"%%date%%\";s:31:\"social-description-author-wpseo\";s:0:\"\";s:32:\"social-description-archive-wpseo\";s:0:\"\";s:29:\"social-image-url-author-wpseo\";s:0:\"\";s:30:\"social-image-url-archive-wpseo\";s:0:\"\";s:28:\"social-image-id-author-wpseo\";i:0;s:29:\"social-image-id-archive-wpseo\";i:0;s:19:\"metadesc-home-wpseo\";s:0:\"\";s:21:\"metadesc-author-wpseo\";s:0:\"\";s:22:\"metadesc-archive-wpseo\";s:0:\"\";s:9:\"rssbefore\";s:0:\"\";s:8:\"rssafter\";s:53:\"The post %%POSTLINK%% appeared first on %%BLOGLINK%%.\";s:20:\"noindex-author-wpseo\";b:0;s:28:\"noindex-author-noposts-wpseo\";b:1;s:21:\"noindex-archive-wpseo\";b:1;s:14:\"disable-author\";b:0;s:12:\"disable-date\";b:0;s:19:\"disable-post_format\";b:0;s:18:\"disable-attachment\";b:1;s:20:\"breadcrumbs-404crumb\";s:25:\"Error 404: Page not found\";s:29:\"breadcrumbs-display-blog-page\";b:1;s:20:\"breadcrumbs-boldlast\";b:0;s:25:\"breadcrumbs-archiveprefix\";s:12:\"Archives for\";s:18:\"breadcrumbs-enable\";b:1;s:16:\"breadcrumbs-home\";s:4:\"Home\";s:18:\"breadcrumbs-prefix\";s:0:\"\";s:24:\"breadcrumbs-searchprefix\";s:16:\"You searched for\";s:15:\"breadcrumbs-sep\";s:2:\"»\";s:12:\"website_name\";s:0:\"\";s:11:\"person_name\";s:0:\"\";s:11:\"person_logo\";s:0:\"\";s:22:\"alternate_website_name\";s:0:\"\";s:12:\"company_logo\";s:0:\"\";s:12:\"company_name\";s:0:\"\";s:22:\"company_alternate_name\";s:0:\"\";s:17:\"company_or_person\";s:7:\"company\";s:25:\"company_or_person_user_id\";b:0;s:17:\"stripcategorybase\";b:0;s:26:\"open_graph_frontpage_title\";s:12:\"%%sitename%%\";s:25:\"open_graph_frontpage_desc\";s:0:\"\";s:26:\"open_graph_frontpage_image\";s:0:\"\";s:24:\"publishing_principles_id\";i:0;s:25:\"ownership_funding_info_id\";i:0;s:29:\"actionable_feedback_policy_id\";i:0;s:21:\"corrections_policy_id\";i:0;s:16:\"ethics_policy_id\";i:0;s:19:\"diversity_policy_id\";i:0;s:28:\"diversity_staffing_report_id\";i:0;s:15:\"org-description\";s:0:\"\";s:9:\"org-email\";s:0:\"\";s:9:\"org-phone\";s:0:\"\";s:14:\"org-legal-name\";s:0:\"\";s:17:\"org-founding-date\";s:0:\"\";s:20:\"org-number-employees\";s:0:\"\";s:10:\"org-vat-id\";s:0:\"\";s:10:\"org-tax-id\";s:0:\"\";s:7:\"org-iso\";s:0:\"\";s:8:\"org-duns\";s:0:\"\";s:11:\"org-leicode\";s:0:\"\";s:9:\"org-naics\";s:0:\"\";s:10:\"title-post\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:13:\"metadesc-post\";s:0:\"\";s:12:\"noindex-post\";b:0;s:23:\"display-metabox-pt-post\";b:1;s:23:\"post_types-post-maintax\";i:0;s:21:\"schema-page-type-post\";s:7:\"WebPage\";s:24:\"schema-article-type-post\";s:7:\"Article\";s:17:\"social-title-post\";s:9:\"%%title%%\";s:23:\"social-description-post\";s:0:\"\";s:21:\"social-image-url-post\";s:0:\"\";s:20:\"social-image-id-post\";i:0;s:10:\"title-page\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:13:\"metadesc-page\";s:0:\"\";s:12:\"noindex-page\";b:0;s:23:\"display-metabox-pt-page\";b:1;s:23:\"post_types-page-maintax\";i:0;s:21:\"schema-page-type-page\";s:7:\"WebPage\";s:24:\"schema-article-type-page\";s:4:\"None\";s:17:\"social-title-page\";s:9:\"%%title%%\";s:23:\"social-description-page\";s:0:\"\";s:21:\"social-image-url-page\";s:0:\"\";s:20:\"social-image-id-page\";i:0;s:16:\"title-attachment\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:19:\"metadesc-attachment\";s:0:\"\";s:18:\"noindex-attachment\";b:0;s:29:\"display-metabox-pt-attachment\";b:1;s:29:\"post_types-attachment-maintax\";i:0;s:27:\"schema-page-type-attachment\";s:7:\"WebPage\";s:30:\"schema-article-type-attachment\";s:4:\"None\";s:24:\"title-e-floating-buttons\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:27:\"metadesc-e-floating-buttons\";s:0:\"\";s:26:\"noindex-e-floating-buttons\";b:0;s:37:\"display-metabox-pt-e-floating-buttons\";b:1;s:37:\"post_types-e-floating-buttons-maintax\";i:0;s:35:\"schema-page-type-e-floating-buttons\";s:7:\"WebPage\";s:38:\"schema-article-type-e-floating-buttons\";s:4:\"None\";s:31:\"social-title-e-floating-buttons\";s:9:\"%%title%%\";s:37:\"social-description-e-floating-buttons\";s:0:\"\";s:35:\"social-image-url-e-floating-buttons\";s:0:\"\";s:34:\"social-image-id-e-floating-buttons\";i:0;s:23:\"title-elementor_library\";s:39:\"%%title%% %%page%% %%sep%% %%sitename%%\";s:26:\"metadesc-elementor_library\";s:0:\"\";s:25:\"noindex-elementor_library\";b:0;s:36:\"display-metabox-pt-elementor_library\";b:1;s:36:\"post_types-elementor_library-maintax\";i:0;s:34:\"schema-page-type-elementor_library\";s:7:\"WebPage\";s:37:\"schema-article-type-elementor_library\";s:4:\"None\";s:30:\"social-title-elementor_library\";s:9:\"%%title%%\";s:36:\"social-description-elementor_library\";s:0:\"\";s:34:\"social-image-url-elementor_library\";s:0:\"\";s:33:\"social-image-id-elementor_library\";i:0;s:18:\"title-tax-category\";s:53:\"%%term_title%% Archives %%page%% %%sep%% %%sitename%%\";s:21:\"metadesc-tax-category\";s:0:\"\";s:28:\"display-metabox-tax-category\";b:1;s:20:\"noindex-tax-category\";b:0;s:25:\"social-title-tax-category\";s:23:\"%%term_title%% Archives\";s:31:\"social-description-tax-category\";s:0:\"\";s:29:\"social-image-url-tax-category\";s:0:\"\";s:28:\"social-image-id-tax-category\";i:0;s:26:\"taxonomy-category-ptparent\";i:0;s:18:\"title-tax-post_tag\";s:53:\"%%term_title%% Archives %%page%% %%sep%% %%sitename%%\";s:21:\"metadesc-tax-post_tag\";s:0:\"\";s:28:\"display-metabox-tax-post_tag\";b:1;s:20:\"noindex-tax-post_tag\";b:0;s:25:\"social-title-tax-post_tag\";s:23:\"%%term_title%% Archives\";s:31:\"social-description-tax-post_tag\";s:0:\"\";s:29:\"social-image-url-tax-post_tag\";s:0:\"\";s:28:\"social-image-id-tax-post_tag\";i:0;s:26:\"taxonomy-post_tag-ptparent\";i:0;s:21:\"title-tax-post_format\";s:53:\"%%term_title%% Archives %%page%% %%sep%% %%sitename%%\";s:24:\"metadesc-tax-post_format\";s:0:\"\";s:31:\"display-metabox-tax-post_format\";b:1;s:23:\"noindex-tax-post_format\";b:1;s:28:\"social-title-tax-post_format\";s:23:\"%%term_title%% Archives\";s:34:\"social-description-tax-post_format\";s:0:\"\";s:32:\"social-image-url-tax-post_format\";s:0:\"\";s:31:\"social-image-id-tax-post_format\";i:0;s:29:\"taxonomy-post_format-ptparent\";i:0;s:14:\"person_logo_id\";i:0;s:15:\"company_logo_id\";i:0;s:17:\"company_logo_meta\";b:0;s:16:\"person_logo_meta\";b:0;s:29:\"open_graph_frontpage_image_id\";i:0;}','auto');
INSERT INTO `wp_options` VALUES (288,'wpseo_social','a:20:{s:13:\"facebook_site\";s:0:\"\";s:13:\"instagram_url\";s:0:\"\";s:12:\"linkedin_url\";s:0:\"\";s:11:\"myspace_url\";s:0:\"\";s:16:\"og_default_image\";s:0:\"\";s:19:\"og_default_image_id\";s:0:\"\";s:18:\"og_frontpage_title\";s:0:\"\";s:17:\"og_frontpage_desc\";s:0:\"\";s:18:\"og_frontpage_image\";s:0:\"\";s:21:\"og_frontpage_image_id\";s:0:\"\";s:9:\"opengraph\";b:1;s:13:\"pinterest_url\";s:0:\"\";s:15:\"pinterestverify\";s:0:\"\";s:7:\"twitter\";b:1;s:12:\"twitter_site\";s:0:\"\";s:17:\"twitter_card_type\";s:19:\"summary_large_image\";s:11:\"youtube_url\";s:0:\"\";s:13:\"wikipedia_url\";s:0:\"\";s:17:\"other_social_urls\";a:0:{}s:12:\"mastodon_url\";s:0:\"\";}','auto');
INSERT INTO `wp_options` VALUES (289,'wpseo_llmstxt','a:7:{s:23:\"llms_txt_selection_mode\";s:4:\"auto\";s:13:\"about_us_page\";i:0;s:12:\"contact_page\";i:0;s:10:\"terms_page\";i:0;s:19:\"privacy_policy_page\";i:0;s:9:\"shop_page\";i:0;s:20:\"other_included_pages\";a:0:{}}','auto');
INSERT INTO `wp_options` VALUES (290,'wpseo_tracking_only','a:3:{s:25:\"task_list_first_opened_on\";s:4:\"26.9\";s:22:\"task_first_actioned_on\";s:0:\"\";s:36:\"frontend_inspector_first_actioned_on\";s:0:\"\";}','auto');
INSERT INTO `wp_options` VALUES (333,'acf_first_activated_version','6.7.0','on');
INSERT INTO `wp_options` VALUES (334,'acf_site_health','{\"version\":\"6.7.0\",\"plugin_type\":\"Free\",\"update_source\":\"wordpress.org\",\"wp_version\":\"6.9.1\",\"mysql_version\":\"8.0.35\",\"is_multisite\":false,\"active_theme\":{\"name\":\"Portfolio Mathilde\",\"version\":\"0.8\",\"theme_uri\":\"\",\"stylesheet\":false},\"active_plugins\":{\"advanced-custom-fields\\/acf.php\":{\"name\":\"Advanced Custom Fields\",\"version\":\"6.7.0\",\"plugin_uri\":\"https:\\/\\/www.advancedcustomfields.com\"},\"elementor\\/elementor.php\":{\"name\":\"Elementor\",\"version\":\"3.35.4\",\"plugin_uri\":\"https:\\/\\/elementor.com\\/?utm_source=wp-plugins&utm_campaign=plugin-uri&utm_medium=wp-dash\"},\"wordfence\\/wordfence.php\":{\"name\":\"Wordfence Security\",\"version\":\"8.1.4\",\"plugin_uri\":\"https:\\/\\/www.wordfence.com\\/\"},\"wpforms-lite\\/wpforms.php\":{\"name\":\"WPForms Lite\",\"version\":\"1.9.9.2\",\"plugin_uri\":\"https:\\/\\/wpforms.com\"},\"wordpress-seo\\/wp-seo.php\":{\"name\":\"Yoast SEO\",\"version\":\"26.9\",\"plugin_uri\":\"https:\\/\\/yoa.st\\/1uj\"}},\"ui_field_groups\":\"1\",\"php_field_groups\":\"0\",\"json_field_groups\":\"0\",\"rest_field_groups\":\"0\",\"all_location_rules\":[\"post_type==page\"],\"number_of_fields_by_type\":{\"textarea\":1,\"text\":1},\"number_of_third_party_fields_by_type\":[],\"post_types_enabled\":true,\"ui_post_types\":\"9\",\"json_post_types\":\"0\",\"ui_taxonomies\":\"8\",\"json_taxonomies\":\"0\",\"rest_api_format\":\"light\",\"admin_ui_enabled\":true,\"field_type-modal_enabled\":true,\"field_settings_tabs_enabled\":false,\"shortcode_enabled\":false,\"registered_acf_forms\":\"0\",\"json_save_paths\":1,\"json_load_paths\":1,\"event_first_activated\":1770208492,\"event_first_created_field_group\":1770208804,\"last_updated\":1772041625}','off');
INSERT INTO `wp_options` VALUES (336,'acf_version','6.7.0','auto');
INSERT INTO `wp_options` VALUES (351,'wordfence_ls_version','1.1.15','auto');
INSERT INTO `wp_options` VALUES (352,'wfls_last_role_change','1770209194','off');
INSERT INTO `wp_options` VALUES (353,'wordfence_version','8.1.4','auto');
INSERT INTO `wp_options` VALUES (354,'wordfence_case','1','auto');
INSERT INTO `wp_options` VALUES (355,'wordfence_installed','1','auto');
INSERT INTO `wp_options` VALUES (356,'wordfenceActivated','1','auto');
INSERT INTO `wp_options` VALUES (357,'wf_plugin_act_error','','auto');
INSERT INTO `wp_options` VALUES (415,'_transient_health-check-site-status-result','{\"good\":15,\"recommended\":4,\"critical\":2}','on');
INSERT INTO `wp_options` VALUES (490,'elementor_log','a:15:{s:32:\"5533b737c664e018a7e1c27f83707f7f\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-06 11:54:47\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:47:\"Elementor data updater process has been queued.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.0\";s:2:\"to\";s:6:\"3.35.3\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-06 11:54:47\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.0\";s:2:\"to\";s:6:\"3.35.3\";}s:7:\"message\";s:47:\"Elementor data updater process has been queued.\";s:4:\"type\";s:4:\"info\";}}s:32:\"a05b8e44b6e79d797b658da42ce6b1aa\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-06 11:54:47\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:36:\"elementor::elementor_updater Started\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-06 11:54:47\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:36:\"elementor::elementor_updater Started\";s:4:\"type\";s:4:\"info\";}}s:32:\"79d8b69e5e30b790cfd14a8b51bccf4c\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-06 11:54:47\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-06 11:54:47\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:4:\"type\";s:4:\"info\";}}s:32:\"db6947e72499093f62d81d7603681247\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-06 11:54:47\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-06 11:54:47\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:4:\"type\";s:4:\"info\";}}s:32:\"393959553c66ebf2818c4a0ceefca185\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-06 11:54:47\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:50:\"Elementor data updater process has been completed.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.0\";s:2:\"to\";s:6:\"3.35.3\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-06 11:54:47\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.0\";s:2:\"to\";s:6:\"3.35.3\";}s:7:\"message\";s:50:\"Elementor data updater process has been completed.\";s:4:\"type\";s:4:\"info\";}}s:32:\"949ee3bfa779253d2180270f3dc917ab\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-12 11:00:15\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:36:\"elementor::elementor_updater Started\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-12 11:00:15\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:36:\"elementor::elementor_updater Started\";s:4:\"type\";s:4:\"info\";}}s:32:\"9371cc6b8182a5a97208577044992564\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-12 11:00:15\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-12 11:00:15\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:4:\"type\";s:4:\"info\";}}s:32:\"4d897bcf4cb25ae10d11a4f0c796e151\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-12 11:00:15\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-12 11:00:15\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:4:\"type\";s:4:\"info\";}}s:32:\"a92fed1b54c765ddff846273e3eab7ce\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-12 11:00:15\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:50:\"Elementor data updater process has been completed.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.3\";s:2:\"to\";s:6:\"3.35.4\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-12 11:00:15\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.3\";s:2:\"to\";s:6:\"3.35.4\";}s:7:\"message\";s:50:\"Elementor data updater process has been completed.\";s:4:\"type\";s:4:\"info\";}}s:32:\"c7579d7a525eae0150bb50124c2ec713\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-12 11:00:15\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:47:\"Elementor data updater process has been queued.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.3\";s:2:\"to\";s:6:\"3.35.4\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-12 11:00:15\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.3\";s:2:\"to\";s:6:\"3.35.4\";}s:7:\"message\";s:47:\"Elementor data updater process has been queued.\";s:4:\"type\";s:4:\"info\";}}s:32:\"b8c72e1be5766010a0f0db6a547939e6\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-26 16:03:37\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:36:\"elementor::elementor_updater Started\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-26 16:03:37\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:36:\"elementor::elementor_updater Started\";s:4:\"type\";s:4:\"info\";}}s:32:\"0e4f0980348bbf42bf3b9d8b795926bb\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-26 16:03:37\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-26 16:03:37\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:44:\"Elementor/Upgrades - _on_each_version Start \";s:4:\"type\";s:4:\"info\";}}s:32:\"25a5f27910c2121572665e8bbc5887d9\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-26 16:03:37\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:7:\"\0*\0meta\";a:0:{}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-26 16:03:37\";}s:7:\"\0*\0args\";a:2:{s:7:\"message\";s:46:\"Elementor/Upgrades - _on_each_version Finished\";s:4:\"type\";s:4:\"info\";}}s:32:\"6519b05a29788134088d6d7a4269d358\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-26 16:03:37\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:50:\"Elementor data updater process has been completed.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.4\";s:2:\"to\";s:6:\"3.35.5\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-26 16:03:37\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.4\";s:2:\"to\";s:6:\"3.35.5\";}s:7:\"message\";s:50:\"Elementor data updater process has been completed.\";s:4:\"type\";s:4:\"info\";}}s:32:\"b1f5462fddfb4915142bc820005372b5\";O:32:\"Elementor\\Core\\Logger\\Items\\Base\":7:{s:7:\"\0*\0date\";s:19:\"2026-02-26 16:03:37\";s:7:\"\0*\0type\";s:4:\"info\";s:10:\"\0*\0message\";s:47:\"Elementor data updater process has been queued.\";s:7:\"\0*\0meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.4\";s:2:\"to\";s:6:\"3.35.5\";}s:8:\"\0*\0times\";i:1;s:14:\"\0*\0times_dates\";a:1:{i:0;s:19:\"2026-02-26 16:03:37\";}s:7:\"\0*\0args\";a:3:{s:4:\"meta\";a:3:{s:6:\"plugin\";s:9:\"Elementor\";s:4:\"from\";s:6:\"3.35.4\";s:2:\"to\";s:6:\"3.35.5\";}s:7:\"message\";s:47:\"Elementor data updater process has been queued.\";s:4:\"type\";s:4:\"info\";}}}','off');
INSERT INTO `wp_options` VALUES (539,'theme_mods_monTheme','a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:6:\"header\";i:4;}s:18:\"custom_css_post_id\";i:-1;}','on');
INSERT INTO `wp_options` VALUES (540,'recovery_mode_email_last_sent','1770890058','auto');
INSERT INTO `wp_options` VALUES (713,'wpforms_email_summaries_fetch_info_blocks_last_run','1771922004','auto');
INSERT INTO `wp_options` VALUES (895,'telephone','','auto');
INSERT INTO `wp_options` VALUES (896,'adresse','','auto');
INSERT INTO `wp_options` VALUES (912,'mail','','auto');
INSERT INTO `wp_options` VALUES (913,'linkedin','https://www.linkedin.com/in/mathilde-marco/','auto');
INSERT INTO `wp_options` VALUES (1029,'_wpforms_transient_wpforms_C:/Users/marco/Local Sites/porfolio/app/public/wp-content/uploads/wpforms/cache/.htaccess_file','a:3:{s:4:\"size\";i:484;s:5:\"mtime\";i:1772118214;s:5:\"ctime\";i:1770370081;}','on');
INSERT INTO `wp_options` VALUES (1381,'wpforms_email_summaries_info_blocks_sent','a:1:{i:0;i:521223;}','auto');
INSERT INTO `wp_options` VALUES (1382,'_site_transient_timeout_php_check_617fc4d260191bf0de418d0d961f5a43','1772526808','off');
INSERT INTO `wp_options` VALUES (1383,'_site_transient_php_check_617fc4d260191bf0de418d0d961f5a43','a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off');
INSERT INTO `wp_options` VALUES (1390,'_wpforms_transient_timeout_splash.json','1772723002','off');
INSERT INTO `wp_options` VALUES (1391,'_wpforms_transient_splash.json','1772118202','off');
INSERT INTO `wp_options` VALUES (1392,'_site_transient_timeout_browser_1027d61b48e9fa820414ef95e839357e','1772531326','off');
INSERT INTO `wp_options` VALUES (1393,'_site_transient_browser_1027d61b48e9fa820414ef95e839357e','a:10:{s:4:\"name\";s:5:\"Opera\";s:7:\"version\";s:9:\"127.0.0.0\";s:8:\"platform\";s:7:\"Windows\";s:10:\"update_url\";s:22:\"https://www.opera.com/\";s:7:\"img_src\";s:42:\"http://s.w.org/images/browsers/opera.png?1\";s:11:\"img_src_ssl\";s:43:\"https://s.w.org/images/browsers/opera.png?1\";s:15:\"current_version\";s:5:\"12.18\";s:7:\"upgrade\";b:0;s:8:\"insecure\";b:0;s:6:\"mobile\";b:0;}','off');
INSERT INTO `wp_options` VALUES (1394,'_site_transient_timeout_php_check_0fbbe329bc0ccd676924cb4c767b781d','1772531327','off');
INSERT INTO `wp_options` VALUES (1395,'_site_transient_php_check_0fbbe329bc0ccd676924cb4c767b781d','a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:1;s:13:\"is_acceptable\";b:1;}','off');
INSERT INTO `wp_options` VALUES (1556,'wpforms_version_previous','1.9.9.2','auto');
INSERT INTO `wp_options` VALUES (1561,'elementor_elementor_updater_completed','1','auto');
INSERT INTO `wp_options` VALUES (1564,'_wpforms_transient_timeout_existing_tables','1772723046','off');
INSERT INTO `wp_options` VALUES (1565,'_wpforms_transient_existing_tables','a:2:{s:21:\"wp_wpforms_tasks_meta\";a:1:{i:0;s:21:\"wp_wpforms_tasks_meta\";}s:12:\"wp_wpforms_%\";a:4:{i:0;s:15:\"wp_wpforms_logs\";i:1;s:23:\"wp_wpforms_payment_meta\";i:2;s:19:\"wp_wpforms_payments\";i:3;s:21:\"wp_wpforms_tasks_meta\";}}','off');
INSERT INTO `wp_options` VALUES (1573,'_transient_timeout_elementor_remote_info_api_data_3.35.5','1772316513','off');
INSERT INTO `wp_options` VALUES (1574,'_transient_elementor_remote_info_api_data_3.35.5','a:4:{s:9:\"timestamp\";s:10:\"1772271950\";s:14:\"upgrade_notice\";a:3:{s:7:\"version\";s:5:\"2.0.0\";s:7:\"message\";s:0:\"\";s:11:\"update_link\";s:0:\"\";}s:11:\"pro_widgets\";a:82:{i:0;a:4:{s:4:\"name\";s:6:\"search\";s:5:\"title\";s:6:\"Search\";s:4:\"icon\";s:17:\"eicon-site-search\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:1;a:4:{s:4:\"name\";s:5:\"posts\";s:5:\"title\";s:5:\"Posts\";s:4:\"icon\";s:15:\"eicon-post-list\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:2;a:4:{s:4:\"name\";s:9:\"portfolio\";s:5:\"title\";s:9:\"Portfolio\";s:4:\"icon\";s:18:\"eicon-gallery-grid\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:3;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-2\";s:5:\"title\";s:7:\"Classic\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:4;a:4:{s:4:\"name\";s:9:\"mega-menu\";s:5:\"title\";s:4:\"Menu\";s:4:\"icon\";s:15:\"eicon-mega-menu\";s:10:\"categories\";s:33:\"[\"pro-elements\",\"theme-elements\"]\";}i:5;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-3\";s:5:\"title\";s:8:\"Showcase\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:6;a:4:{s:4:\"name\";s:4:\"form\";s:5:\"title\";s:4:\"Form\";s:4:\"icon\";s:21:\"eicon-form-horizontal\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:7;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-4\";s:5:\"title\";s:5:\"Links\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:8;a:4:{s:4:\"name\";s:9:\"loop-grid\";s:5:\"title\";s:9:\"Loop Grid\";s:4:\"icon\";s:18:\"eicon-loop-builder\";s:10:\"categories\";s:33:\"[\"pro-elements\",\"theme-elements\"]\";}i:9;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-5\";s:5:\"title\";s:8:\"Services\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:10;a:4:{s:4:\"name\";s:13:\"loop-carousel\";s:5:\"title\";s:13:\"Loop Carousel\";s:4:\"icon\";s:19:\"eicon-carousel-loop\";s:10:\"categories\";s:33:\"[\"pro-elements\",\"theme-elements\"]\";}i:11;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-6\";s:5:\"title\";s:9:\"Portfolio\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:12;a:4:{s:4:\"name\";s:7:\"gallery\";s:5:\"title\";s:7:\"Gallery\";s:4:\"icon\";s:23:\"eicon-gallery-justified\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:13;a:4:{s:4:\"name\";s:17:\"link-in-bio-var-7\";s:5:\"title\";s:13:\"Business Card\";s:4:\"icon\";s:19:\"eicon-site-identity\";s:10:\"categories\";s:15:\"[\"link-in-bio\"]\";}i:14;a:4:{s:4:\"name\";s:17:\"animated-headline\";s:5:\"title\";s:17:\"Animated Headline\";s:4:\"icon\";s:23:\"eicon-animated-headline\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:15;a:4:{s:4:\"name\";s:10:\"price-list\";s:5:\"title\";s:10:\"Price List\";s:4:\"icon\";s:16:\"eicon-price-list\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:16;a:4:{s:4:\"name\";s:11:\"price-table\";s:5:\"title\";s:11:\"Price Table\";s:4:\"icon\";s:17:\"eicon-price-table\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:17;a:4:{s:4:\"name\";s:8:\"flip-box\";s:5:\"title\";s:8:\"Flip Box\";s:4:\"icon\";s:14:\"eicon-flip-box\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:18;a:4:{s:4:\"name\";s:14:\"call-to-action\";s:5:\"title\";s:14:\"Call to Action\";s:4:\"icon\";s:20:\"eicon-image-rollover\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:19;a:4:{s:4:\"name\";s:14:\"media-carousel\";s:5:\"title\";s:14:\"Media Carousel\";s:4:\"icon\";s:20:\"eicon-media-carousel\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:20;a:4:{s:4:\"name\";s:15:\"nested-carousel\";s:5:\"title\";s:8:\"Carousel\";s:4:\"icon\";s:21:\"eicon-nested-carousel\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:21;a:4:{s:4:\"name\";s:10:\"off-canvas\";s:5:\"title\";s:10:\"Off-Canvas\";s:4:\"icon\";s:16:\"eicon-off-canvas\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:22;a:4:{s:4:\"name\";s:9:\"countdown\";s:5:\"title\";s:9:\"Countdown\";s:4:\"icon\";s:15:\"eicon-countdown\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:23;a:4:{s:4:\"name\";s:13:\"share-buttons\";s:5:\"title\";s:13:\"Share Buttons\";s:4:\"icon\";s:11:\"eicon-share\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:24;a:4:{s:4:\"name\";s:10:\"blockquote\";s:5:\"title\";s:10:\"Blockquote\";s:4:\"icon\";s:16:\"eicon-blockquote\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:25;a:4:{s:4:\"name\";s:6:\"lottie\";s:5:\"title\";s:6:\"Lottie\";s:4:\"icon\";s:12:\"eicon-lottie\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:26;a:4:{s:4:\"name\";s:7:\"hotspot\";s:5:\"title\";s:7:\"Hotspot\";s:4:\"icon\";s:19:\"eicon-image-hotspot\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:27;a:4:{s:4:\"name\";s:13:\"paypal-button\";s:5:\"title\";s:13:\"PayPal Button\";s:4:\"icon\";s:19:\"eicon-paypal-button\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:28;a:4:{s:4:\"name\";s:14:\"code-highlight\";s:5:\"title\";s:14:\"Code Highlight\";s:4:\"icon\";s:20:\"eicon-code-highlight\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:29;a:4:{s:4:\"name\";s:14:\"video-playlist\";s:5:\"title\";s:14:\"Video Playlist\";s:4:\"icon\";s:20:\"eicon-video-playlist\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:30;a:4:{s:4:\"name\";s:8:\"template\";s:5:\"title\";s:8:\"Template\";s:4:\"icon\";s:19:\"eicon-document-file\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:31;a:4:{s:4:\"name\";s:13:\"stripe-button\";s:5:\"title\";s:13:\"Stripe Button\";s:4:\"icon\";s:19:\"eicon-stripe-button\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:32;a:4:{s:4:\"name\";s:16:\"progress-tracker\";s:5:\"title\";s:16:\"Progress Tracker\";s:4:\"icon\";s:22:\"eicon-progress-tracker\";s:10:\"categories\";s:40:\"[\"pro-elements\",\"theme-elements-single\"]\";}i:33;a:4:{s:4:\"name\";s:8:\"nav-menu\";s:5:\"title\";s:8:\"Nav Menu\";s:4:\"icon\";s:14:\"eicon-nav-menu\";s:10:\"categories\";s:33:\"[\"pro-elements\",\"theme-elements\"]\";}i:34;a:4:{s:4:\"name\";s:17:\"table-of-contents\";s:5:\"title\";s:17:\"Table of Contents\";s:4:\"icon\";s:23:\"eicon-table-of-contents\";s:10:\"categories\";s:33:\"[\"pro-elements\",\"theme-elements\"]\";}i:35;a:4:{s:4:\"name\";s:5:\"login\";s:5:\"title\";s:5:\"Login\";s:4:\"icon\";s:15:\"eicon-lock-user\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:36;a:4:{s:4:\"name\";s:6:\"slides\";s:5:\"title\";s:6:\"Slides\";s:4:\"icon\";s:12:\"eicon-slides\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:37;a:4:{s:4:\"name\";s:20:\"testimonial-carousel\";s:5:\"title\";s:20:\"Testimonial Carousel\";s:4:\"icon\";s:26:\"eicon-testimonial-carousel\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:38;a:4:{s:4:\"name\";s:7:\"reviews\";s:5:\"title\";s:7:\"Reviews\";s:4:\"icon\";s:12:\"eicon-review\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:39;a:4:{s:4:\"name\";s:15:\"facebook-button\";s:5:\"title\";s:15:\"Facebook Button\";s:4:\"icon\";s:23:\"eicon-facebook-like-box\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:40;a:4:{s:4:\"name\";s:17:\"facebook-comments\";s:5:\"title\";s:17:\"Facebook Comments\";s:4:\"icon\";s:23:\"eicon-facebook-comments\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:41;a:4:{s:4:\"name\";s:14:\"facebook-embed\";s:5:\"title\";s:14:\"Facebook Embed\";s:4:\"icon\";s:14:\"eicon-fb-embed\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:42;a:4:{s:4:\"name\";s:13:\"facebook-page\";s:5:\"title\";s:13:\"Facebook Page\";s:4:\"icon\";s:13:\"eicon-fb-feed\";s:10:\"categories\";s:16:\"[\"pro-elements\"]\";}i:43;a:4:{s:4:\"name\";s:15:\"theme-site-logo\";s:5:\"title\";s:9:\"Site Logo\";s:4:\"icon\";s:15:\"eicon-site-logo\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:44;a:4:{s:4:\"name\";s:16:\"theme-site-title\";s:5:\"title\";s:10:\"Site Title\";s:4:\"icon\";s:16:\"eicon-site-title\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:45;a:4:{s:4:\"name\";s:16:\"theme-page-title\";s:5:\"title\";s:10:\"Page Title\";s:4:\"icon\";s:19:\"eicon-archive-title\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:46;a:4:{s:4:\"name\";s:16:\"theme-post-title\";s:5:\"title\";s:10:\"Post Title\";s:4:\"icon\";s:16:\"eicon-post-title\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:47;a:4:{s:4:\"name\";s:18:\"theme-post-excerpt\";s:5:\"title\";s:12:\"Post Excerpt\";s:4:\"icon\";s:18:\"eicon-post-excerpt\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:48;a:4:{s:4:\"name\";s:25:\"theme-post-featured-image\";s:5:\"title\";s:14:\"Featured Image\";s:4:\"icon\";s:20:\"eicon-featured-image\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:49;a:4:{s:4:\"name\";s:19:\"theme-archive-title\";s:5:\"title\";s:13:\"Archive Title\";s:4:\"icon\";s:19:\"eicon-archive-title\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:50;a:4:{s:4:\"name\";s:13:\"archive-posts\";s:5:\"title\";s:13:\"Archive Posts\";s:4:\"icon\";s:19:\"eicon-archive-posts\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:51;a:4:{s:4:\"name\";s:10:\"author-box\";s:5:\"title\";s:10:\"Author Box\";s:4:\"icon\";s:12:\"eicon-person\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:52;a:4:{s:4:\"name\";s:13:\"post-comments\";s:5:\"title\";s:13:\"Post Comments\";s:4:\"icon\";s:14:\"eicon-comments\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:53;a:4:{s:4:\"name\";s:15:\"post-navigation\";s:5:\"title\";s:15:\"Post Navigation\";s:4:\"icon\";s:21:\"eicon-post-navigation\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:54;a:4:{s:4:\"name\";s:9:\"post-info\";s:5:\"title\";s:9:\"Post Info\";s:4:\"icon\";s:15:\"eicon-post-info\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:55;a:4:{s:4:\"name\";s:7:\"sitemap\";s:5:\"title\";s:7:\"Sitemap\";s:4:\"icon\";s:13:\"eicon-sitemap\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:56;a:4:{s:4:\"name\";s:11:\"breadcrumbs\";s:5:\"title\";s:11:\"Breadcrumbs\";s:4:\"icon\";s:11:\"eicon-yoast\";s:10:\"categories\";s:18:\"[\"theme-elements\"]\";}i:57;a:4:{s:4:\"name\";s:21:\"woocommerce-menu-cart\";s:5:\"title\";s:9:\"Menu Cart\";s:4:\"icon\";s:10:\"eicon-cart\";s:10:\"categories\";s:41:\"[\"theme-elements\",\"woocommerce-elements\"]\";}i:58;a:4:{s:4:\"name\";s:19:\"wc-archive-products\";s:5:\"title\";s:16:\"Archive Products\";s:4:\"icon\";s:14:\"eicon-products\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:59;a:4:{s:4:\"name\";s:31:\"woocommerce-archive-description\";s:5:\"title\";s:19:\"Archive Description\";s:4:\"icon\";s:25:\"eicon-product-description\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:60;a:4:{s:4:\"name\";s:20:\"woocommerce-products\";s:5:\"title\";s:8:\"Products\";s:4:\"icon\";s:14:\"eicon-products\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:61;a:4:{s:4:\"name\";s:22:\"woocommerce-breadcrumb\";s:5:\"title\";s:23:\"WooCommerce Breadcrumbs\";s:4:\"icon\";s:25:\"eicon-product-breadcrumbs\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:62;a:4:{s:4:\"name\";s:14:\"wc-add-to-cart\";s:5:\"title\";s:18:\"Custom Add To Cart\";s:4:\"icon\";s:17:\"eicon-woocommerce\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:63;a:4:{s:4:\"name\";s:11:\"wc-elements\";s:5:\"title\";s:17:\"WooCommerce Pages\";s:4:\"icon\";s:19:\"eicon-product-pages\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:64;a:4:{s:4:\"name\";s:13:\"wc-categories\";s:5:\"title\";s:18:\"Product Categories\";s:4:\"icon\";s:24:\"eicon-product-categories\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:65;a:4:{s:4:\"name\";s:25:\"woocommerce-product-title\";s:5:\"title\";s:13:\"Product Title\";s:4:\"icon\";s:19:\"eicon-product-title\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:66;a:4:{s:4:\"name\";s:26:\"woocommerce-product-images\";s:5:\"title\";s:14:\"Product Images\";s:4:\"icon\";s:20:\"eicon-product-images\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:67;a:4:{s:4:\"name\";s:25:\"woocommerce-product-price\";s:5:\"title\";s:13:\"Product Price\";s:4:\"icon\";s:19:\"eicon-product-price\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:68;a:4:{s:4:\"name\";s:31:\"woocommerce-product-add-to-cart\";s:5:\"title\";s:11:\"Add To Cart\";s:4:\"icon\";s:25:\"eicon-product-add-to-cart\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:69;a:4:{s:4:\"name\";s:26:\"woocommerce-product-rating\";s:5:\"title\";s:14:\"Product Rating\";s:4:\"icon\";s:20:\"eicon-product-rating\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:70;a:4:{s:4:\"name\";s:25:\"woocommerce-product-stock\";s:5:\"title\";s:13:\"Product Stock\";s:4:\"icon\";s:19:\"eicon-product-stock\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:71;a:4:{s:4:\"name\";s:24:\"woocommerce-product-meta\";s:5:\"title\";s:12:\"Product Meta\";s:4:\"icon\";s:18:\"eicon-product-meta\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:72;a:4:{s:4:\"name\";s:37:\"woocommerce-product-short-description\";s:5:\"title\";s:17:\"Short Description\";s:4:\"icon\";s:25:\"eicon-product-description\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:73;a:4:{s:4:\"name\";s:29:\"woocommerce-product-data-tabs\";s:5:\"title\";s:17:\"Product Data Tabs\";s:4:\"icon\";s:18:\"eicon-product-tabs\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:74;a:4:{s:4:\"name\";s:42:\"woocommerce-product-additional-information\";s:5:\"title\";s:22:\"Additional Information\";s:4:\"icon\";s:19:\" eicon-product-info\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:75;a:4:{s:4:\"name\";s:27:\"woocommerce-product-related\";s:5:\"title\";s:15:\"Product Related\";s:4:\"icon\";s:21:\"eicon-product-related\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:76;a:4:{s:4:\"name\";s:26:\"woocommerce-product-upsell\";s:5:\"title\";s:7:\"Upsells\";s:4:\"icon\";s:20:\"eicon-product-upsell\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:77;a:4:{s:4:\"name\";s:25:\"woocommerce-checkout-page\";s:5:\"title\";s:8:\"Checkout\";s:4:\"icon\";s:14:\"eicon-checkout\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:78;a:4:{s:4:\"name\";s:16:\"woocommerce-cart\";s:5:\"title\";s:4:\"Cart\";s:4:\"icon\";s:14:\"eicon-woo-cart\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:79;a:4:{s:4:\"name\";s:22:\"woocommerce-my-account\";s:5:\"title\";s:10:\"My Account\";s:4:\"icon\";s:16:\"eicon-my-account\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:80;a:4:{s:4:\"name\";s:28:\"woocommerce-purchase-summary\";s:5:\"title\";s:16:\"Purchase Summary\";s:4:\"icon\";s:22:\"eicon-purchase-summary\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}i:81;a:4:{s:4:\"name\";s:19:\"woocommerce-notices\";s:5:\"title\";s:19:\"WooCommerce Notices\";s:4:\"icon\";s:25:\"eicon-woocommerce-notices\";s:10:\"categories\";s:24:\"[\"woocommerce-elements\"]\";}}s:17:\"canary_deployment\";a:2:{s:11:\"plugin_info\";a:11:{s:2:\"id\";s:23:\"w.org/plugins/elementor\";s:4:\"slug\";s:9:\"elementor\";s:6:\"plugin\";s:23:\"elementor/elementor.php\";s:11:\"new_version\";s:5:\"3.6.0\";s:7:\"package\";s:58:\"https://downloads.wordpress.org/plugin/elementor.3.6.0.zip\";s:3:\"url\";s:40:\"https://wordpress.org/plugins/elementor/\";s:5:\"icons\";a:3:{s:2:\"2x\";s:62:\"https://ps.w.org/elementor/assets/icon-256x256.png?rev=1427768\";s:2:\"1x\";s:54:\"https://ps.w.org/elementor/assets/icon.svg?rev=1426809\";s:3:\"svg\";s:54:\"https://ps.w.org/elementor/assets/icon.svg?rev=1426809\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:65:\"https://ps.w.org/elementor/assets/banner-1544x500.png?rev=1475479\";s:2:\"1x\";s:64:\"https://ps.w.org/elementor/assets/banner-772x250.png?rev=1475479\";}s:11:\"banners_rtl\";a:0:{}s:6:\"tested\";s:5:\"6.9.1\";s:12:\"requires_php\";s:3:\"5.6\";}s:10:\"conditions\";a:0:{}}}','off');
INSERT INTO `wp_options` VALUES (1576,'_site_transient_timeout_theme_roots','1772275350','off');
INSERT INTO `wp_options` VALUES (1577,'_site_transient_theme_roots','a:6:{s:15:\"hello-elementor\";s:7:\"/themes\";s:8:\"monTheme\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";s:15:\"twentytwentytwo\";s:7:\"/themes\";}','off');
INSERT INTO `wp_options` VALUES (1586,'_site_transient_update_core','O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:65:\"https://downloads.wordpress.org/release/fr_FR/wordpress-6.9.1.zip\";s:6:\"locale\";s:5:\"fr_FR\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:65:\"https://downloads.wordpress.org/release/fr_FR/wordpress-6.9.1.zip\";s:10:\"no_content\";s:0:\"\";s:11:\"new_bundled\";s:0:\"\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:5:\"6.9.1\";s:7:\"version\";s:5:\"6.9.1\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1772273734;s:15:\"version_checked\";s:5:\"6.9.1\";s:12:\"translations\";a:1:{i:0;a:7:{s:4:\"type\";s:4:\"core\";s:4:\"slug\";s:7:\"default\";s:8:\"language\";s:5:\"fr_FR\";s:7:\"version\";s:5:\"6.9.1\";s:7:\"updated\";s:19:\"2026-02-21 07:08:11\";s:7:\"package\";s:64:\"https://downloads.wordpress.org/translation/core/6.9.1/fr_FR.zip\";s:10:\"autoupdate\";b:1;}}}','off');
INSERT INTO `wp_options` VALUES (1587,'_site_transient_update_themes','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1772273735;s:7:\"checked\";a:6:{s:15:\"hello-elementor\";s:5:\"3.4.6\";s:8:\"monTheme\";s:3:\"0.8\";s:16:\"twentytwentyfive\";s:3:\"1.4\";s:16:\"twentytwentyfour\";s:3:\"1.4\";s:17:\"twentytwentythree\";s:3:\"1.6\";s:15:\"twentytwentytwo\";s:3:\"2.1\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:5:{s:15:\"hello-elementor\";a:6:{s:5:\"theme\";s:15:\"hello-elementor\";s:11:\"new_version\";s:5:\"3.4.6\";s:3:\"url\";s:45:\"https://wordpress.org/themes/hello-elementor/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/hello-elementor.3.4.6.zip\";s:8:\"requires\";s:3:\"6.0\";s:12:\"requires_php\";s:3:\"7.4\";}s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.4.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.4.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}s:17:\"twentytwentythree\";a:6:{s:5:\"theme\";s:17:\"twentytwentythree\";s:11:\"new_version\";s:3:\"1.6\";s:3:\"url\";s:47:\"https://wordpress.org/themes/twentytwentythree/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/theme/twentytwentythree.1.6.zip\";s:8:\"requires\";s:3:\"6.1\";s:12:\"requires_php\";s:3:\"5.6\";}s:15:\"twentytwentytwo\";a:6:{s:5:\"theme\";s:15:\"twentytwentytwo\";s:11:\"new_version\";s:3:\"2.1\";s:3:\"url\";s:45:\"https://wordpress.org/themes/twentytwentytwo/\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/theme/twentytwentytwo.2.1.zip\";s:8:\"requires\";s:3:\"5.9\";s:12:\"requires_php\";s:3:\"5.6\";}}s:12:\"translations\";a:0:{}}','off');
INSERT INTO `wp_options` VALUES (1588,'_site_transient_update_plugins','O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1772273736;s:8:\"response\";a:0:{}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:5:{s:30:\"advanced-custom-fields/acf.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:36:\"w.org/plugins/advanced-custom-fields\";s:4:\"slug\";s:22:\"advanced-custom-fields\";s:6:\"plugin\";s:30:\"advanced-custom-fields/acf.php\";s:11:\"new_version\";s:5:\"6.7.0\";s:3:\"url\";s:53:\"https://wordpress.org/plugins/advanced-custom-fields/\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/plugin/advanced-custom-fields.6.7.0.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";s:3:\"svg\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:78:\"https://ps.w.org/advanced-custom-fields/assets/banner-1544x500.jpg?rev=3374528\";s:2:\"1x\";s:77:\"https://ps.w.org/advanced-custom-fields/assets/banner-772x250.jpg?rev=3374528\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.2\";}s:23:\"elementor/elementor.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:23:\"w.org/plugins/elementor\";s:4:\"slug\";s:9:\"elementor\";s:6:\"plugin\";s:23:\"elementor/elementor.php\";s:11:\"new_version\";s:6:\"3.35.5\";s:3:\"url\";s:40:\"https://wordpress.org/plugins/elementor/\";s:7:\"package\";s:59:\"https://downloads.wordpress.org/plugin/elementor.3.35.5.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:62:\"https://ps.w.org/elementor/assets/icon-256x256.gif?rev=3444228\";s:2:\"1x\";s:62:\"https://ps.w.org/elementor/assets/icon-128x128.gif?rev=3444228\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:65:\"https://ps.w.org/elementor/assets/banner-1544x500.png?rev=3443226\";s:2:\"1x\";s:64:\"https://ps.w.org/elementor/assets/banner-772x250.png?rev=3443226\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.6\";}s:23:\"wordfence/wordfence.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:23:\"w.org/plugins/wordfence\";s:4:\"slug\";s:9:\"wordfence\";s:6:\"plugin\";s:23:\"wordfence/wordfence.php\";s:11:\"new_version\";s:5:\"8.1.4\";s:3:\"url\";s:40:\"https://wordpress.org/plugins/wordfence/\";s:7:\"package\";s:58:\"https://downloads.wordpress.org/plugin/wordfence.8.1.4.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:54:\"https://ps.w.org/wordfence/assets/icon.svg?rev=2070865\";s:3:\"svg\";s:54:\"https://ps.w.org/wordfence/assets/icon.svg?rev=2070865\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:65:\"https://ps.w.org/wordfence/assets/banner-1544x500.jpg?rev=2124102\";s:2:\"1x\";s:64:\"https://ps.w.org/wordfence/assets/banner-772x250.jpg?rev=2124102\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.7\";}s:24:\"wpforms-lite/wpforms.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:26:\"w.org/plugins/wpforms-lite\";s:4:\"slug\";s:12:\"wpforms-lite\";s:6:\"plugin\";s:24:\"wpforms-lite/wpforms.php\";s:11:\"new_version\";s:7:\"1.9.9.3\";s:3:\"url\";s:43:\"https://wordpress.org/plugins/wpforms-lite/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/plugin/wpforms-lite.1.9.9.3.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:57:\"https://ps.w.org/wpforms-lite/assets/icon.svg?rev=3254748\";s:3:\"svg\";s:57:\"https://ps.w.org/wpforms-lite/assets/icon.svg?rev=3254748\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:68:\"https://ps.w.org/wpforms-lite/assets/banner-1544x500.png?rev=3091364\";s:2:\"1x\";s:67:\"https://ps.w.org/wpforms-lite/assets/banner-772x250.png?rev=3091364\";}s:11:\"banners_rtl\";a:2:{s:2:\"2x\";s:72:\"https://ps.w.org/wpforms-lite/assets/banner-1544x500-rtl.png?rev=3254748\";s:2:\"1x\";s:71:\"https://ps.w.org/wpforms-lite/assets/banner-772x250-rtl.png?rev=3254748\";}s:8:\"requires\";s:3:\"5.5\";}s:24:\"wordpress-seo/wp-seo.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:27:\"w.org/plugins/wordpress-seo\";s:4:\"slug\";s:13:\"wordpress-seo\";s:6:\"plugin\";s:24:\"wordpress-seo/wp-seo.php\";s:11:\"new_version\";s:4:\"27.0\";s:3:\"url\";s:44:\"https://wordpress.org/plugins/wordpress-seo/\";s:7:\"package\";s:61:\"https://downloads.wordpress.org/plugin/wordpress-seo.27.0.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:66:\"https://ps.w.org/wordpress-seo/assets/icon-256x256.gif?rev=3419908\";s:2:\"1x\";s:66:\"https://ps.w.org/wordpress-seo/assets/icon-128x128.gif?rev=3419908\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:69:\"https://ps.w.org/wordpress-seo/assets/banner-1544x500.png?rev=3257862\";s:2:\"1x\";s:68:\"https://ps.w.org/wordpress-seo/assets/banner-772x250.png?rev=3257862\";}s:11:\"banners_rtl\";a:2:{s:2:\"2x\";s:73:\"https://ps.w.org/wordpress-seo/assets/banner-1544x500-rtl.png?rev=3257862\";s:2:\"1x\";s:72:\"https://ps.w.org/wordpress-seo/assets/banner-772x250-rtl.png?rev=3257862\";}s:8:\"requires\";s:3:\"6.8\";}}s:7:\"checked\";a:5:{s:30:\"advanced-custom-fields/acf.php\";s:5:\"6.7.0\";s:23:\"elementor/elementor.php\";s:6:\"3.35.5\";s:23:\"wordfence/wordfence.php\";s:5:\"8.1.4\";s:24:\"wpforms-lite/wpforms.php\";s:7:\"1.9.9.3\";s:24:\"wordpress-seo/wp-seo.php\";s:4:\"27.0\";}}','off');
INSERT INTO `wp_options` VALUES (1609,'_site_transient_timeout_wp_theme_files_patterns-1fd64524b89505d0f563603ad8583bc0','1772277339','off');
INSERT INTO `wp_options` VALUES (1610,'_site_transient_wp_theme_files_patterns-1fd64524b89505d0f563603ad8583bc0','a:2:{s:7:\"version\";s:3:\"0.8\";s:8:\"patterns\";a:0:{}}','off');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=377 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES (4,8,'_wp_attached_file','2026/02/map.png');
INSERT INTO `wp_postmeta` VALUES (5,8,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1862;s:6:\"height\";i:881;s:4:\"file\";s:15:\"2026/02/map.png\";s:8:\"filesize\";i:2119538;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:15:\"map-300x142.png\";s:5:\"width\";i:300;s:6:\"height\";i:142;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:73702;}s:5:\"large\";a:5:{s:4:\"file\";s:16:\"map-1024x485.png\";s:5:\"width\";i:1024;s:6:\"height\";i:485;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:689479;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:15:\"map-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:42958;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:15:\"map-768x363.png\";s:5:\"width\";i:768;s:6:\"height\";i:363;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:433336;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:16:\"map-1536x727.png\";s:5:\"width\";i:1536;s:6:\"height\";i:727;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1445041;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (6,11,'_edit_lock','1770199134:1');
INSERT INTO `wp_postmeta` VALUES (15,11,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (16,11,'_wp_trash_meta_time','1770199144');
INSERT INTO `wp_postmeta` VALUES (17,13,'_elementor_edit_mode','builder');
INSERT INTO `wp_postmeta` VALUES (18,13,'_elementor_template_type','kit');
INSERT INTO `wp_postmeta` VALUES (49,13,'_edit_lock','1770201527:1');
INSERT INTO `wp_postmeta` VALUES (54,21,'wpforms_form_locations','a:1:{i:0;a:6:{s:4:\"type\";s:4:\"page\";s:5:\"title\";s:0:\"\";s:7:\"form_id\";i:21;s:2:\"id\";i:56;s:6:\"status\";s:7:\"publish\";s:3:\"url\";s:9:\"/contact/\";}}');
INSERT INTO `wp_postmeta` VALUES (55,26,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (56,26,'_edit_lock','1770208945:1');
INSERT INTO `wp_postmeta` VALUES (93,33,'_edit_lock','1770370851:1');
INSERT INTO `wp_postmeta` VALUES (94,34,'_elementor_edit_mode','builder');
INSERT INTO `wp_postmeta` VALUES (95,34,'_elementor_template_type','kit');
INSERT INTO `wp_postmeta` VALUES (97,13,'_wp_page_template','default');
INSERT INTO `wp_postmeta` VALUES (98,13,'_elementor_page_settings','a:2:{s:9:\"site_name\";s:12:\"Mon porfolio\";s:16:\"site_description\";s:5:\"youpi\";}');
INSERT INTO `wp_postmeta` VALUES (99,33,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (100,33,'_wp_trash_meta_time','1770370863');
INSERT INTO `wp_postmeta` VALUES (101,35,'_edit_lock','1770370958:1');
INSERT INTO `wp_postmeta` VALUES (102,35,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (103,35,'_wp_trash_meta_time','1770370963');
INSERT INTO `wp_postmeta` VALUES (108,39,'_edit_lock','1770892342:1');
INSERT INTO `wp_postmeta` VALUES (109,39,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (110,39,'test','non');
INSERT INTO `wp_postmeta` VALUES (111,39,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (112,39,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (113,39,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (114,39,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (115,39,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (116,40,'test','non');
INSERT INTO `wp_postmeta` VALUES (117,40,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (118,40,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (119,40,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (120,39,'_elementor_edit_mode','builder');
INSERT INTO `wp_postmeta` VALUES (121,39,'_elementor_template_type','wp-page');
INSERT INTO `wp_postmeta` VALUES (122,39,'_elementor_version','3.35.0');
INSERT INTO `wp_postmeta` VALUES (130,43,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (131,43,'_wp_trash_meta_time','1770371962');
INSERT INTO `wp_postmeta` VALUES (135,45,'_elementor_edit_mode','builder');
INSERT INTO `wp_postmeta` VALUES (136,45,'_elementor_template_type','wp-page');
INSERT INTO `wp_postmeta` VALUES (137,45,'_elementor_version','3.35.0');
INSERT INTO `wp_postmeta` VALUES (138,45,'test','non');
INSERT INTO `wp_postmeta` VALUES (139,45,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (140,45,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (141,45,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (170,56,'_edit_lock','1770386650:1');
INSERT INTO `wp_postmeta` VALUES (171,56,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (172,56,'test','non');
INSERT INTO `wp_postmeta` VALUES (173,56,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (174,56,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (175,56,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (176,56,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (177,56,'_yoast_wpseo_estimated-reading-time-minutes','0');
INSERT INTO `wp_postmeta` VALUES (178,57,'test','non');
INSERT INTO `wp_postmeta` VALUES (179,57,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (180,57,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (181,57,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (203,61,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (204,61,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (205,61,'_menu_item_object_id','56');
INSERT INTO `wp_postmeta` VALUES (206,61,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (207,61,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (208,61,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (209,61,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (210,61,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (212,62,'_menu_item_type','post_type');
INSERT INTO `wp_postmeta` VALUES (213,62,'_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` VALUES (214,62,'_menu_item_object_id','39');
INSERT INTO `wp_postmeta` VALUES (215,62,'_menu_item_object','page');
INSERT INTO `wp_postmeta` VALUES (216,62,'_menu_item_target','');
INSERT INTO `wp_postmeta` VALUES (217,62,'_menu_item_classes','a:1:{i:0;s:0:\"\";}');
INSERT INTO `wp_postmeta` VALUES (218,62,'_menu_item_xfn','');
INSERT INTO `wp_postmeta` VALUES (219,62,'_menu_item_url','');
INSERT INTO `wp_postmeta` VALUES (223,65,'_edit_lock','1770383785:1');
INSERT INTO `wp_postmeta` VALUES (224,66,'_edit_lock','1770391106:1');
INSERT INTO `wp_postmeta` VALUES (225,65,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (226,65,'_wp_trash_meta_time','1770383808');
INSERT INTO `wp_postmeta` VALUES (227,65,'_wp_desired_post_slug','test');
INSERT INTO `wp_postmeta` VALUES (228,1,'_edit_lock','1770892297:1');
INSERT INTO `wp_postmeta` VALUES (234,56,'views','0');
INSERT INTO `wp_postmeta` VALUES (235,70,'test','non');
INSERT INTO `wp_postmeta` VALUES (236,70,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (237,70,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (238,70,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (241,1,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (244,1,'views','0');
INSERT INTO `wp_postmeta` VALUES (245,1,'_yoast_wpseo_primary_category','1');
INSERT INTO `wp_postmeta` VALUES (246,1,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (247,1,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (251,66,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (252,66,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (253,66,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (254,66,'link','SDFGHJK');
INSERT INTO `wp_postmeta` VALUES (255,72,'_wp_attached_file','2026/02/map-1.png');
INSERT INTO `wp_postmeta` VALUES (256,72,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1862;s:6:\"height\";i:881;s:4:\"file\";s:17:\"2026/02/map-1.png\";s:8:\"filesize\";i:2119538;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:17:\"map-1-300x142.png\";s:5:\"width\";i:300;s:6:\"height\";i:142;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:73702;}s:5:\"large\";a:5:{s:4:\"file\";s:18:\"map-1-1024x485.png\";s:5:\"width\";i:1024;s:6:\"height\";i:485;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:689479;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:17:\"map-1-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:42958;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:17:\"map-1-768x363.png\";s:5:\"width\";i:768;s:6:\"height\";i:363;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:433336;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:18:\"map-1-1536x727.png\";s:5:\"width\";i:1536;s:6:\"height\";i:727;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1445041;}s:12:\"ma_dimension\";a:5:{s:4:\"file\";s:17:\"map-1-150x100.png\";s:5:\"width\";i:150;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:28244;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (257,66,'_thumbnail_id','72');
INSERT INTO `wp_postmeta` VALUES (258,66,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (259,66,'_wp_trash_meta_time','1770712457');
INSERT INTO `wp_postmeta` VALUES (260,66,'_wp_desired_post_slug','test-2');
INSERT INTO `wp_postmeta` VALUES (262,76,'_edit_lock','1770713242:1');
INSERT INTO `wp_postmeta` VALUES (263,76,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (264,76,'link','https://github.com/Hastronomie/coda-bnv-sokoban');
INSERT INTO `wp_postmeta` VALUES (265,76,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (266,76,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (267,77,'_edit_lock','1770736379:1');
INSERT INTO `wp_postmeta` VALUES (268,77,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (269,77,'link','https://github.com/mathysj45/Projet_tricount');
INSERT INTO `wp_postmeta` VALUES (270,77,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (271,77,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (272,78,'_edit_lock','1770712934:1');
INSERT INTO `wp_postmeta` VALUES (273,78,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (274,78,'link','https://github.com/Hastronomie/site-patisserie');
INSERT INTO `wp_postmeta` VALUES (275,78,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (276,78,'_yoast_wpseo_estimated-reading-time-minutes','0');
INSERT INTO `wp_postmeta` VALUES (277,79,'_edit_lock','1770713181:1');
INSERT INTO `wp_postmeta` VALUES (278,79,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (279,79,'link','https://github.com/mathysj45/projet_the_league');
INSERT INTO `wp_postmeta` VALUES (280,79,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (281,79,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (282,80,'_edit_lock','1770731630:1');
INSERT INTO `wp_postmeta` VALUES (283,80,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (284,80,'link','https://github.com/mathysj45/Projet_jdr');
INSERT INTO `wp_postmeta` VALUES (285,80,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (286,80,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (287,80,'_thumbnail_id','72');
INSERT INTO `wp_postmeta` VALUES (288,81,'_wp_attached_file','2026/02/1765892302729.jpg');
INSERT INTO `wp_postmeta` VALUES (289,81,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1866;s:6:\"height\";i:877;s:4:\"file\";s:25:\"2026/02/1765892302729.jpg\";s:8:\"filesize\";i:56842;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"1765892302729-300x141.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:141;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3888;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"1765892302729-1024x481.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:481;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:24537;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"1765892302729-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:3338;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"1765892302729-768x361.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:361;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15911;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:26:\"1765892302729-1536x722.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:722;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:45174;}s:12:\"ma_dimension\";a:5:{s:4:\"file\";s:25:\"1765892302729-150x100.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:100;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:2052;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (291,77,'_thumbnail_id','81');
INSERT INTO `wp_postmeta` VALUES (292,82,'_wp_attached_file','2026/02/Capture-decran-2025-11-03-112929.png');
INSERT INTO `wp_postmeta` VALUES (293,82,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:465;s:6:\"height\";i:322;s:4:\"file\";s:44:\"2026/02/Capture-decran-2025-11-03-112929.png\";s:8:\"filesize\";i:6084;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:44:\"Capture-decran-2025-11-03-112929-300x208.png\";s:5:\"width\";i:300;s:6:\"height\";i:208;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:14533;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:44:\"Capture-decran-2025-11-03-112929-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:6205;}s:12:\"ma_dimension\";a:5:{s:4:\"file\";s:44:\"Capture-decran-2025-11-03-112929-150x100.png\";s:5:\"width\";i:150;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5091;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (294,76,'_thumbnail_id','82');
INSERT INTO `wp_postmeta` VALUES (295,86,'_wp_attached_file','2026/02/Screen-photo.png');
INSERT INTO `wp_postmeta` VALUES (296,86,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:483;s:6:\"height\";i:723;s:4:\"file\";s:24:\"2026/02/Screen-photo.png\";s:8:\"filesize\";i:383426;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:24:\"Screen-photo-200x300.png\";s:5:\"width\";i:200;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:74508;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:24:\"Screen-photo-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:33833;}s:12:\"ma_dimension\";a:5:{s:4:\"file\";s:24:\"Screen-photo-150x100.png\";s:5:\"width\";i:150;s:6:\"height\";i:100;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:23775;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}');
INSERT INTO `wp_postmeta` VALUES (302,39,'_thumbnail_id','86');
INSERT INTO `wp_postmeta` VALUES (310,87,'_edit_lock','1772046955:1');
INSERT INTO `wp_postmeta` VALUES (311,87,'_thumbnail_id','86');
INSERT INTO `wp_postmeta` VALUES (312,87,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (313,87,'test','non');
INSERT INTO `wp_postmeta` VALUES (314,87,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (315,87,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (316,87,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (317,87,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (318,87,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (319,88,'test','non');
INSERT INTO `wp_postmeta` VALUES (320,88,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (321,88,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (322,88,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (323,39,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (324,39,'_wp_trash_meta_time','1770892413');
INSERT INTO `wp_postmeta` VALUES (325,39,'_wp_desired_post_slug','accueil');
INSERT INTO `wp_postmeta` VALUES (326,1,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (327,1,'_wp_trash_meta_time','1770892449');
INSERT INTO `wp_postmeta` VALUES (328,1,'_wp_desired_post_slug','bonjour-tout-le-monde');
INSERT INTO `wp_postmeta` VALUES (329,1,'_wp_trash_meta_comments_status','a:1:{i:1;s:1:\"1\";}');
INSERT INTO `wp_postmeta` VALUES (330,89,'test','non');
INSERT INTO `wp_postmeta` VALUES (331,89,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (332,89,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (333,89,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (334,90,'test','non');
INSERT INTO `wp_postmeta` VALUES (335,90,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (336,90,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (337,90,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (338,91,'test','non');
INSERT INTO `wp_postmeta` VALUES (339,91,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (340,91,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (341,91,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (342,21,'wpforms_entries_count','7');
INSERT INTO `wp_postmeta` VALUES (343,93,'_edit_lock','1770911905:1');
INSERT INTO `wp_postmeta` VALUES (344,93,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (345,93,'link','');
INSERT INTO `wp_postmeta` VALUES (346,93,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (347,93,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (348,21,'wpforms_entries_count_previous_week','a:3:{i:0;i:7;i:1;i:7;i:2;i:7;}');
INSERT INTO `wp_postmeta` VALUES (349,95,'_edit_lock','1772043886:1');
INSERT INTO `wp_postmeta` VALUES (350,95,'_thumbnail_id','86');
INSERT INTO `wp_postmeta` VALUES (351,95,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (352,95,'link','');
INSERT INTO `wp_postmeta` VALUES (353,95,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (354,95,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (355,96,'test','non');
INSERT INTO `wp_postmeta` VALUES (356,96,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (357,96,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (358,96,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (361,98,'test','non');
INSERT INTO `wp_postmeta` VALUES (362,98,'_test','field_69833d1d1264f');
INSERT INTO `wp_postmeta` VALUES (363,98,'texte','bbbbb');
INSERT INTO `wp_postmeta` VALUES (364,98,'_texte','field_69833e1512650');
INSERT INTO `wp_postmeta` VALUES (365,95,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (366,95,'_wp_trash_meta_time','1772046973');
INSERT INTO `wp_postmeta` VALUES (367,95,'_wp_desired_post_slug','titre');
INSERT INTO `wp_postmeta` VALUES (368,99,'_edit_lock','1772117811:1');
INSERT INTO `wp_postmeta` VALUES (369,99,'_thumbnail_id','86');
INSERT INTO `wp_postmeta` VALUES (370,99,'_edit_last','1');
INSERT INTO `wp_postmeta` VALUES (371,99,'link','');
INSERT INTO `wp_postmeta` VALUES (372,99,'_yoast_wpseo_content_score','90');
INSERT INTO `wp_postmeta` VALUES (373,99,'_yoast_wpseo_estimated-reading-time-minutes','1');
INSERT INTO `wp_postmeta` VALUES (374,99,'_wp_trash_meta_status','publish');
INSERT INTO `wp_postmeta` VALUES (375,99,'_wp_trash_meta_time','1772118128');
INSERT INTO `wp_postmeta` VALUES (376,99,'_wp_desired_post_slug','titre');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint unsigned NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint unsigned NOT NULL DEFAULT '0',
  `guid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int NOT NULL DEFAULT '0',
  `post_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES (1,1,'2026-02-04 10:14:46','2026-02-04 09:14:46','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Intro','','trash','open','open','','bonjour-tout-le-monde__trashed','','','2026-02-12 11:34:09','2026-02-12 10:34:09','',0,'http://porfolio.local/?p=1',0,'post','',1);
INSERT INTO `wp_posts` VALUES (4,0,'2026-02-04 10:21:09','2026-02-04 09:21:09','<!-- wp:page-list /-->','Navigation','','publish','closed','closed','','navigation','','','2026-02-04 10:21:09','2026-02-04 09:21:09','',0,'http://porfolio.local/navigation/',0,'wp_navigation','',0);
INSERT INTO `wp_posts` VALUES (7,1,'2026-02-04 10:26:37','2026-02-04 09:26:37','{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }','Custom Styles','','publish','closed','closed','','wp-global-styles-twentytwentyfive','','','2026-02-04 10:26:37','2026-02-04 09:26:37','',0,'http://porfolio.local/wp-global-styles-twentytwentyfive/',0,'wp_global_styles','',0);
INSERT INTO `wp_posts` VALUES (8,1,'2026-02-04 10:44:43','2026-02-04 09:44:43','','map','','inherit','open','closed','','map','','','2026-02-04 10:44:43','2026-02-04 09:44:43','',0,'http://porfolio.local/wp-content/uploads/2026/02/map.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (10,1,'2026-02-04 10:52:58','2026-02-04 09:52:58','{\"version\": 3, \"isGlobalStylesUserThemeJSON\": true }','Custom Styles','','publish','closed','closed','','wp-global-styles-hello-elementor','','','2026-02-04 10:52:58','2026-02-04 09:52:58','',0,'http://porfolio.local/wp-global-styles-hello-elementor/',0,'wp_global_styles','',0);
INSERT INTO `wp_posts` VALUES (11,1,'2026-02-04 10:59:04','2026-02-04 09:59:04','{\n    \"hello-elementor::nav_menu_locations[menu-1]\": {\n        \"value\": -8586063354020746000,\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:58:34\"\n    },\n    \"nav_menu[-8586063354020746000]\": {\n        \"value\": {\n            \"name\": \"premier\",\n            \"description\": \"\",\n            \"parent\": 0,\n            \"auto_add\": false\n        },\n        \"type\": \"nav_menu\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:58:34\"\n    },\n    \"nav_menu_item[-3904660511135348700]\": {\n        \"value\": {\n            \"object_id\": 0,\n            \"object\": \"\",\n            \"menu_item_parent\": 0,\n            \"position\": 1,\n            \"type\": \"custom\",\n            \"title\": \"Accueil\",\n            \"url\": \"http://porfolio.local\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": -8586063354020746000,\n            \"_invalid\": false,\n            \"type_label\": \"Lien personnalis\\u00e9\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:58:34\"\n    },\n    \"nav_menu_item[-6901573957466377000]\": {\n        \"value\": false,\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:58:34\"\n    },\n    \"nav_menu_item[-7965524201915562000]\": {\n        \"value\": {\n            \"object_id\": 6,\n            \"object\": \"page\",\n            \"menu_item_parent\": -6901573957466377000,\n            \"position\": 3,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://porfolio.local/accueil/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": -8586063354020746000,\n            \"_invalid\": false,\n            \"original_title\": \"Accueil\",\n            \"type_label\": \"Page\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:59:04\"\n    },\n    \"nav_menu_item[-4025672765553285000]\": {\n        \"value\": {\n            \"object_id\": 6,\n            \"object\": \"page\",\n            \"menu_item_parent\": -7965524201915562000,\n            \"position\": 4,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://porfolio.local/accueil/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": -8586063354020746000,\n            \"_invalid\": false,\n            \"original_title\": \"Accueil\",\n            \"type_label\": \"Page\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:59:04\"\n    },\n    \"nav_menu_item[-7445303017681399000]\": {\n        \"value\": {\n            \"object_id\": 2,\n            \"object\": \"page\",\n            \"menu_item_parent\": -6901573957466377000,\n            \"position\": 2,\n            \"type\": \"post_type\",\n            \"title\": \"\",\n            \"url\": \"http://porfolio.local/page-d-exemple/\",\n            \"target\": \"\",\n            \"attr_title\": \"\",\n            \"description\": \"\",\n            \"classes\": \"\",\n            \"xfn\": \"\",\n            \"status\": \"publish\",\n            \"nav_menu_term_id\": -8586063354020746000,\n            \"_invalid\": false,\n            \"original_title\": \"Page d\\u2019exemple\",\n            \"type_label\": \"Page\"\n        },\n        \"type\": \"nav_menu_item\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-04 09:59:04\"\n    }\n}','','','trash','closed','closed','','b2f5f3e4-5a80-4ce9-87e1-c159e14db7c7','','','2026-02-04 10:59:04','2026-02-04 09:59:04','',0,'http://porfolio.local/?p=11',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (13,1,'2026-02-04 11:23:08','2026-02-04 10:23:08','','Default Kit','','publish','closed','closed','','default-kit','','','2026-02-06 10:41:03','2026-02-06 09:41:03','',0,'http://porfolio.local/?p=13',0,'elementor_library','',0);
INSERT INTO `wp_posts` VALUES (21,1,'2026-02-04 11:43:37','2026-02-04 10:43:37','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"none\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"#000000\",\"labelSize\":\"medium\",\"labelColor\":\"#ffffff\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#8a161c\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"none\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"#000000\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"#ffffff\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#8a161c\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de votre temps, je vous contacte au plus vite !<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','publish','closed','closed','','formulaire-de-contact-simple','','','2026-02-12 16:05:27','2026-02-12 15:05:27','',0,'http://porfolio.local/?post_type=wpforms&#038;p=21',0,'wpforms','',0);
INSERT INTO `wp_posts` VALUES (22,1,'2026-02-04 11:43:39','2026-02-04 10:43:39','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Commentaire ou message\",\"description\":\"\",\"size\":\"medium\",\"placeholder\":\"\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":4,\"settings\":{\"themes\":{\"wpformsTheme\":\"default\",\"isCustomTheme\":\"\",\"themeName\":\"\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"solid\",\"fieldBorderSize\":\"1\",\"fieldBorderRadius\":\"3\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"rgba(0, 0, 0, 0.25)\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#066aab\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundPosition\":\"center center\",\"backgroundRepeat\":\"no-repeat\",\"backgroundSizeMode\":\"cover\",\"backgroundSize\":\"cover\",\"backgroundWidth\":\"100\",\"backgroundHeight\":\"100\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-04 11:43:39','2026-02-04 10:43:39','',21,'http://porfolio.local/?p=22',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (23,1,'2026-02-04 11:45:49','2026-02-04 10:45:49','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Cases \\u00e0 cocher\",\"choices\":{\"1\":{\"label\":\"Premier choix\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Deuxi\\u00e8me choix\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"3\":{\"label\":\"Troisi\\u00e8me choix\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Commentaire ou message\",\"description\":\"\",\"size\":\"medium\",\"placeholder\":\"\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default\",\"isCustomTheme\":\"\",\"themeName\":\"\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"solid\",\"fieldBorderSize\":\"1\",\"fieldBorderRadius\":\"3\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"rgba(0, 0, 0, 0.25)\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#066aab\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"\\\",\\\"isCustomTheme\\\":\\\"\\\",\\\"wpformsTheme\\\":\\\"default\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"solid\\\",\\\"fieldBorderRadius\\\":\\\"3\\\",\\\"fieldBorderSize\\\":\\\"1\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"rgba( 0, 0, 0, 0.25 )\\\",\\\"fieldTextColor\\\":\\\"rgba( 0, 0, 0, 0.7 )\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba( 0, 0, 0, 0.85 )\\\",\\\"labelSublabelColor\\\":\\\"rgba( 0, 0, 0, 0.55 )\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#066aab\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-04 11:45:49','2026-02-04 10:45:49','',21,'http://porfolio.local/?p=23',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (26,1,'2026-02-04 13:40:04','2026-02-04 12:40:04','a:9:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:4:\"page\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;s:13:\"display_title\";s:0:\"\";}','démo','demo','publish','closed','closed','','group_69833d1cb8c5f','','','2026-02-04 13:44:47','2026-02-04 12:44:47','',0,'http://porfolio.local/?post_type=acf-field-group&#038;p=26',0,'acf-field-group','',0);
INSERT INTO `wp_posts` VALUES (27,1,'2026-02-04 13:40:04','2026-02-04 12:40:04','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:3:\"non\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}','test','test','publish','closed','closed','','field_69833d1d1264f','','','2026-02-04 13:40:04','2026-02-04 12:40:04','',26,'http://porfolio.local/?post_type=acf-field&p=27',0,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (28,1,'2026-02-04 13:40:04','2026-02-04 12:40:04','a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:5:\"bbbbb\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}','texte','texte','publish','closed','closed','','field_69833e1512650','','','2026-02-04 13:40:04','2026-02-04 12:40:04','',26,'http://porfolio.local/?post_type=acf-field&p=28',1,'acf-field','',0);
INSERT INTO `wp_posts` VALUES (33,1,'2026-02-06 10:41:03','2026-02-06 09:41:03','{\n    \"blogname\": {\n        \"value\": \"Mon porfolio\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-06 09:40:51\"\n    },\n    \"blogdescription\": {\n        \"value\": \"youpi\",\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-06 09:40:51\"\n    }\n}','','','trash','closed','closed','','116476aa-e469-46fc-a489-fc80cde57fa2','','','2026-02-06 10:41:03','2026-02-06 09:41:03','',0,'http://porfolio.local/?p=33',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (34,1,'2026-02-06 10:41:03','2026-02-06 09:41:03','','Default Kit','','inherit','closed','closed','','13-revision-v1','','','2026-02-06 10:41:03','2026-02-06 09:41:03','',13,'http://porfolio.local/?p=34',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (35,1,'2026-02-06 10:42:43','2026-02-06 09:42:43','{\n    \"custom_css[hello-elementor]\": {\n        \"value\": \"* \\n{\\n  margin: 0;\\n  padding: 0;\\n  box-sizing: border-box;\\n  color: #f5f3f4;\\n}\\n\\nhtml\\n{\\n  scroll-behavior: smooth;\\n}\\n\\nheader \\n{\\n  display: flex;\\n  /* flex: 1 1 80%; */\\n  flex-direction: column;\\n  align-items: center;\\n  /* justify-content: center; */\\n  gap: 15px;\\n  background-color:#660708;\\n  padding: 1em;\\n  box-shadow: 0 0px 30px rgba(181, 67, 67, 0.695);\\n  border: 0.6em double #161a1d;\\n  border-radius: 5px 40px 5px 40px;\\n}\\nh1\\n{\\n  display: flex;\\n  justify-content: center;\\n  font-size: 30px;\\n  margin: 0;\\n  padding: 2px 0\\n}\\nnav ul \\n{\\n  list-style: none;\\n  display: flex;\\n  flex-wrap: wrap;\\n  flex-direction: row;\\n  justify-content: center;\\n  gap: 40px;\\n  padding-top: 10px;\\n}\\n\\nnav a \\n{\\n  color: #f5f3f4;\\n  /* flex: 1 1 80%; */\\n  text-decoration: none;\\n  font-size: 18px;\\n  font-weight: bold;\\n  padding: 8px 16px;\\n  /* padding: 5px 5px; */\\n  border-radius: 5px;\\n  transition: all 0.3s;\\n  white-space: nowrap;\\n}\\n\\nnav a:hover \\n{\\n  background-color: #0b090a;\\n  color: #f1a7a9;\\n  transform: scale(1.05);\\n}\\n\\nbody\\n{\\n  background: linear-gradient(#0b090a, #490000 );\\n  font-family: \'Libre Franklin\', sans-serif;\\n  margin: 2%;\\n  min-height: 100vh;\\n}\\n\\n.presentation\\n{\\n  text-align: center;\\n  padding-top: 30px\\n}\\n.presentation img \\n{\\n  margin: 30px auto 0 auto;\\n  display: block;\\n  width: fit-content;\\n  margin: 0 auto;  \\n  width: 300px;\\n  height: 300px;\\n  border-radius: 50%;\\n  object-fit: cover;\\n  box-shadow: 0 0px 30px rgba(187, 122, 122, 0.695);\\n  border: 5px solid #660708;\\n}\\n\\n.text h2\\n{  \\n  font-size: 36px;\\n  display: block;\\n  width: fit-content;\\n  margin: 0 auto;  \\n  font-weight: bold;\\n  width: fit-content;\\n  padding: 17px;\\n  transition: all 0.3s;\\n}\\n.text p {\\n  font-size: 18px;\\n  line-height: 1.6;\\n  margin-top: 15px;\\n}\\n.text h2:hover\\n{\\n  padding: 5px;\\n  background-color: #161a1d;\\n  color: #f5f3f4;\\n  transform: scale(1.05);\\n  border: 8px double #660708;\\n  border-radius: 30px 5px 30px 5px;\\n}\\n\\n.skills\\n{\\n  display: flex;\\n  /* flex: 1 1 45%; */\\n  /* min-width: 320px; */\\n  gap: 40px;\\n  align-items: flex-start;\\n  padding: 40px;\\n  max-width: 1400px;\\n  margin: 0 auto;\\n}\\n\\n.competences, .objectifs \\n{\\n  flex: 1;\\n  min-width: 0;\\n  margin: 20px;\\n  background-color: #161a1d;\\n  padding: 30px;\\n  border-radius: 20px 20px 20px 20px;\\n  border: 3px dashed #660708;\\n  box-shadow: 0 0px 30px rgba(187, 122, 122, 0.3);\\n}\\n.competences li {\\n  font-size: 16px;\\n  padding: 8px 12px;\\n  background-color: #0b090a;\\n  border-radius: 8px;\\n  border-left: 3px solid #660708;\\n}\\n\\n.objectifs p \\n{\\n  font-size: 16px;\\n  padding: 8px 12px;\\n  background-color: #0b090a;\\n  border-radius: 8px;\\n  border-left: 3px solid #660708;\\n}\\n\\n.competences h3, .objectifs h3\\n{\\n  font-size: 24px;     \\n  text-shadow: 3px 3px 0px rgba(142, 35, 35, 0.586);\\n}\\n.competences ul, .objectifs p\\n{\\n  margin-top: 15px;\\n  list-style: none;\\n  justify-content: left;\\n  display: flex;\\n  flex-direction: column;\\n  gap: 15px; \\n  font-size: 16px;\\n  line-height: 1.5;\\n}\\n\\n@keyframes myAnim \\n{\\n\\t0% \\n  {\\n\\t\\topacity: 0;\\n\\t\\ttransform: translateY(50px);\\n\\t}\\n\\n\\t100% \\n  {\\n\\t\\topacity: 1;\\n\\t\\ttransform: translateY(0);\\n\\t}\\n}\\nmain\\n{\\n  animation: myAnim 2s ease 0s 1 normal forwards;\\n}\\n\\nfooter \\n{\\n  text-align: center;\\n  padding: 30px;\\n  margin-top: 60px;\\n  border-top: 2px solid #660708;\\n}\\n\\nfooter p \\n{\\n  color: #f1a7a9;\\n  font-size: 14px;\\n}\\n\\n/* Tablettes (moins de 1024px) */\\n@media (max-width: 1024px) \\n{\\n\\n  header\\n  {\\n    flex: 1 1 80%;\\n    width: 100%;\\n  }\\n  h1 \\n  {\\n    flex: 1 1 80%;\\n    font-size: 26px;\\n  }\\n\\n  .presentation\\n  {\\n    padding: 35px;\\n    margin: 35px;\\n  }\\n\\n  .text h2 \\n  {\\n    font-size: 30px;\\n  }\\n\\n  .skills \\n  {\\n    flex-direction: column;\\n    align-items: stretch;\\n    padding: 25px;\\n    gap: 50px;\\n    margin: 35px;\\n  }\\n\\n  .competences, .objectifs \\n  {\\n    width: 100%;\\n    padding: 40px;\\n  }\\n}\\n\\n/* Smartphones (moins de 600px) */\\n@media (max-width: 600px) \\n{\\n  header \\n  {\\n    padding: 15px;\\n    border-radius: 5px 20px 5px 20px;\\n  }\\n\\n  h1 \\n  {\\n    font-size: 24px;\\n  }\\n\\n  nav ul \\n  {\\n    flex-direction: column;\\n    gap: 15px;\\n  }\\n\\n  nav a {\\n    font-size: 16px;\\n    padding: 10px 20px;\\n    display: block;\\n    text-align: center;\\n  }\\n\\n  .presentation {\\n    padding: 20px 10px;\\n  }\\n\\n  .text h2 \\n  {\\n    font-size: 24px;\\n    padding: 10px;\\n  }\\n\\n  .text p \\n  {\\n    font-size: 16px;\\n    padding: 0 10px;\\n  }\\n\\n  .skills \\n  {\\n    gap: 20px;\\n    padding: 15px;\\n  }\\n\\n  .competences, .objectifs \\n  {\\n    padding: 15px;\\n  }\\n\\n  .competences h3,\\n  .objectifs h3 \\n  {\\n    font-size: 20px;\\n  }\\n\\n  .competences li,\\n  .objectifs p \\n  {\\n    font-size: 15px;\\n  }\\n\\n  footer \\n  {\\n    padding: 20px;\\n    margin-top: 40px;\\n  }\\n}\\n\",\n        \"type\": \"custom_css\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-06 09:41:51\"\n    }\n}','','','trash','closed','closed','','607a0e17-60d9-43db-8a3f-4a30c0cf188c','','','2026-02-06 10:42:43','2026-02-06 09:42:43','',0,'http://porfolio.local/?p=35',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (36,1,'2026-02-06 10:42:43','2026-02-06 09:42:43','','hello-elementor','','publish','closed','closed','','hello-elementor','','','2026-02-06 10:59:22','2026-02-06 09:59:22','',0,'http://porfolio.local/hello-elementor/',0,'custom_css','',0);
INSERT INTO `wp_posts` VALUES (37,1,'2026-02-06 10:42:43','2026-02-06 09:42:43','* \n{\n  margin: 0;\n  padding: 0;\n  box-sizing: border-box;\n  color: #f5f3f4;\n}\n\nhtml\n{\n  scroll-behavior: smooth;\n}\n\nheader \n{\n  display: flex;\n  /* flex: 1 1 80%; */\n  flex-direction: column;\n  align-items: center;\n  /* justify-content: center; */\n  gap: 15px;\n  background-color:#660708;\n  padding: 1em;\n  box-shadow: 0 0px 30px rgba(181, 67, 67, 0.695);\n  border: 0.6em double #161a1d;\n  border-radius: 5px 40px 5px 40px;\n}\nh1\n{\n  display: flex;\n  justify-content: center;\n  font-size: 30px;\n  margin: 0;\n  padding: 2px 0\n}\nnav ul \n{\n  list-style: none;\n  display: flex;\n  flex-wrap: wrap;\n  flex-direction: row;\n  justify-content: center;\n  gap: 40px;\n  padding-top: 10px;\n}\n\nnav a \n{\n  color: #f5f3f4;\n  /* flex: 1 1 80%; */\n  text-decoration: none;\n  font-size: 18px;\n  font-weight: bold;\n  padding: 8px 16px;\n  /* padding: 5px 5px; */\n  border-radius: 5px;\n  transition: all 0.3s;\n  white-space: nowrap;\n}\n\nnav a:hover \n{\n  background-color: #0b090a;\n  color: #f1a7a9;\n  transform: scale(1.05);\n}\n\nbody\n{\n  background: linear-gradient(#0b090a, #490000 );\n  font-family: \'Libre Franklin\', sans-serif;\n  margin: 2%;\n  min-height: 100vh;\n}\n\n.presentation\n{\n  text-align: center;\n  padding-top: 30px\n}\n.presentation img \n{\n  margin: 30px auto 0 auto;\n  display: block;\n  width: fit-content;\n  margin: 0 auto;  \n  width: 300px;\n  height: 300px;\n  border-radius: 50%;\n  object-fit: cover;\n  box-shadow: 0 0px 30px rgba(187, 122, 122, 0.695);\n  border: 5px solid #660708;\n}\n\n.text h2\n{  \n  font-size: 36px;\n  display: block;\n  width: fit-content;\n  margin: 0 auto;  \n  font-weight: bold;\n  width: fit-content;\n  padding: 17px;\n  transition: all 0.3s;\n}\n.text p {\n  font-size: 18px;\n  line-height: 1.6;\n  margin-top: 15px;\n}\n.text h2:hover\n{\n  padding: 5px;\n  background-color: #161a1d;\n  color: #f5f3f4;\n  transform: scale(1.05);\n  border: 8px double #660708;\n  border-radius: 30px 5px 30px 5px;\n}\n\n.skills\n{\n  display: flex;\n  /* flex: 1 1 45%; */\n  /* min-width: 320px; */\n  gap: 40px;\n  align-items: flex-start;\n  padding: 40px;\n  max-width: 1400px;\n  margin: 0 auto;\n}\n\n.competences, .objectifs \n{\n  flex: 1;\n  min-width: 0;\n  margin: 20px;\n  background-color: #161a1d;\n  padding: 30px;\n  border-radius: 20px 20px 20px 20px;\n  border: 3px dashed #660708;\n  box-shadow: 0 0px 30px rgba(187, 122, 122, 0.3);\n}\n.competences li {\n  font-size: 16px;\n  padding: 8px 12px;\n  background-color: #0b090a;\n  border-radius: 8px;\n  border-left: 3px solid #660708;\n}\n\n.objectifs p \n{\n  font-size: 16px;\n  padding: 8px 12px;\n  background-color: #0b090a;\n  border-radius: 8px;\n  border-left: 3px solid #660708;\n}\n\n.competences h3, .objectifs h3\n{\n  font-size: 24px;     \n  text-shadow: 3px 3px 0px rgba(142, 35, 35, 0.586);\n}\n.competences ul, .objectifs p\n{\n  margin-top: 15px;\n  list-style: none;\n  justify-content: left;\n  display: flex;\n  flex-direction: column;\n  gap: 15px; \n  font-size: 16px;\n  line-height: 1.5;\n}\n\n@keyframes myAnim \n{\n	0% \n  {\n		opacity: 0;\n		transform: translateY(50px);\n	}\n\n	100% \n  {\n		opacity: 1;\n		transform: translateY(0);\n	}\n}\nmain\n{\n  animation: myAnim 2s ease 0s 1 normal forwards;\n}\n\nfooter \n{\n  text-align: center;\n  padding: 30px;\n  margin-top: 60px;\n  border-top: 2px solid #660708;\n}\n\nfooter p \n{\n  color: #f1a7a9;\n  font-size: 14px;\n}\n\n/* Tablettes (moins de 1024px) */\n@media (max-width: 1024px) \n{\n\n  header\n  {\n    flex: 1 1 80%;\n    width: 100%;\n  }\n  h1 \n  {\n    flex: 1 1 80%;\n    font-size: 26px;\n  }\n\n  .presentation\n  {\n    padding: 35px;\n    margin: 35px;\n  }\n\n  .text h2 \n  {\n    font-size: 30px;\n  }\n\n  .skills \n  {\n    flex-direction: column;\n    align-items: stretch;\n    padding: 25px;\n    gap: 50px;\n    margin: 35px;\n  }\n\n  .competences, .objectifs \n  {\n    width: 100%;\n    padding: 40px;\n  }\n}\n\n/* Smartphones (moins de 600px) */\n@media (max-width: 600px) \n{\n  header \n  {\n    padding: 15px;\n    border-radius: 5px 20px 5px 20px;\n  }\n\n  h1 \n  {\n    font-size: 24px;\n  }\n\n  nav ul \n  {\n    flex-direction: column;\n    gap: 15px;\n  }\n\n  nav a {\n    font-size: 16px;\n    padding: 10px 20px;\n    display: block;\n    text-align: center;\n  }\n\n  .presentation {\n    padding: 20px 10px;\n  }\n\n  .text h2 \n  {\n    font-size: 24px;\n    padding: 10px;\n  }\n\n  .text p \n  {\n    font-size: 16px;\n    padding: 0 10px;\n  }\n\n  .skills \n  {\n    gap: 20px;\n    padding: 15px;\n  }\n\n  .competences, .objectifs \n  {\n    padding: 15px;\n  }\n\n  .competences h3,\n  .objectifs h3 \n  {\n    font-size: 20px;\n  }\n\n  .competences li,\n  .objectifs p \n  {\n    font-size: 15px;\n  }\n\n  footer \n  {\n    padding: 20px;\n    margin-top: 40px;\n  }\n}\n','hello-elementor','','inherit','closed','closed','','36-revision-v1','','','2026-02-06 10:42:43','2026-02-06 09:42:43','',36,'http://porfolio.local/?p=37',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (39,1,'2026-02-06 10:59:56','2026-02-06 09:59:56','','Accueil','','trash','closed','closed','','accueil__trashed','','','2026-02-12 11:33:33','2026-02-12 10:33:33','',0,'http://porfolio.local/?page_id=39',0,'page','',0);
INSERT INTO `wp_posts` VALUES (40,1,'2026-02-06 10:54:44','2026-02-06 09:54:44','','Elementor #39','','inherit','closed','closed','','39-revision-v1','','','2026-02-06 10:54:44','2026-02-06 09:54:44','',39,'http://porfolio.local/?p=40',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (43,1,'2026-02-06 10:59:22','2026-02-06 09:59:22','{\n    \"custom_css[hello-elementor]\": {\n        \"value\": \"\",\n        \"type\": \"custom_css\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2026-02-06 09:59:22\"\n    }\n}','','','trash','closed','closed','','7835c98d-3d77-4bc6-acac-daf76a10d312','','','2026-02-06 10:59:22','2026-02-06 09:59:22','',0,'http://porfolio.local/7835c98d-3d77-4bc6-acac-daf76a10d312/',0,'customize_changeset','',0);
INSERT INTO `wp_posts` VALUES (44,1,'2026-02-06 10:59:22','2026-02-06 09:59:22','','hello-elementor','','inherit','closed','closed','','36-revision-v1','','','2026-02-06 10:59:22','2026-02-06 09:59:22','',36,'http://porfolio.local/?p=44',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (45,1,'2026-02-06 10:59:56','2026-02-06 09:59:56','','Accueil','','inherit','closed','closed','','39-revision-v1','','','2026-02-06 10:59:56','2026-02-06 09:59:56','',39,'http://porfolio.local/?p=45',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (47,1,'2026-02-06 13:31:29','2026-02-06 12:31:29','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Cases \\u00e0 cocher\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:31:29','2026-02-06 12:31:29','',21,'http://porfolio.local/?p=47',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (48,1,'2026-02-06 13:32:02','2026-02-06 12:32:02','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:32:02','2026-02-06 12:32:02','',21,'http://porfolio.local/?p=48',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (49,1,'2026-02-06 13:33:06','2026-02-06 12:33:06','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:33:06','2026-02-06 12:33:06','',21,'http://porfolio.local/?p=49',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (50,1,'2026-02-06 13:35:40','2026-02-06 12:35:40','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"Pr\\u00e9nom...\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"Nom...\",\"css\":\"\",\"sublabel_hide\":\"1\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:35:40','2026-02-06 12:35:40','',21,'http://porfolio.local/?p=50',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (51,1,'2026-02-06 13:36:09','2026-02-06 12:36:09','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:36:09','2026-02-06 12:36:09','',21,'http://porfolio.local/?p=51',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (52,1,'2026-02-06 13:36:51','2026-02-06 12:36:51','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"labelSize\":\"medium\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"rgba(0, 0, 0, 0.85)\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 13:36:51','2026-02-06 12:36:51','',21,'http://porfolio.local/?p=52',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (56,1,'2026-02-06 13:40:23','2026-02-06 12:40:23','<!-- wp:wpforms/form-selector {\"clientId\":\"69a555de-95ab-4bce-ac2f-418f2bdd5b6b\",\"formId\":\"21\",\"theme\":\"default-copy-1\",\"themeName\":\"Default (Copie)\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"copyPasteJsonValue\":\"{\\u0022displayTitle\\u0022:false,\\u0022displayDesc\\u0022:false,\\u0022theme\\u0022:\\u0022default-copy-1\\u0022,\\u0022themeName\\u0022:\\u0022Default (Copie)\\u0022,\\u0022fieldSize\\u0022:\\u0022medium\\u0022,\\u0022backgroundImage\\u0022:\\u0022none\\u0022,\\u0022backgroundPosition\\u0022:\\u0022center center\\u0022,\\u0022backgroundRepeat\\u0022:\\u0022no-repeat\\u0022,\\u0022backgroundSizeMode\\u0022:\\u0022cover\\u0022,\\u0022backgroundSize\\u0022:\\u0022cover\\u0022,\\u0022backgroundWidth\\u0022:\\u0022100px\\u0022,\\u0022backgroundHeight\\u0022:\\u0022100px\\u0022,\\u0022backgroundUrl\\u0022:\\u0022url()\\u0022,\\u0022backgroundColor\\u0022:\\u0022rgba( 0, 0, 0, 0 )\\u0022,\\u0022fieldBorderRadius\\u0022:\\u002215px\\u0022,\\u0022fieldBorderStyle\\u0022:\\u0022dotted\\u0022,\\u0022fieldBorderSize\\u0022:\\u00222px\\u0022,\\u0022fieldBackgroundColor\\u0022:\\u0022#ffffff\\u0022,\\u0022fieldBorderColor\\u0022:\\u00228a161c\\u0022,\\u0022fieldTextColor\\u0022:\\u0022rgba(0, 0, 0, 0.7)\\u0022,\\u0022fieldMenuColor\\u0022:\\u0022#ffffff\\u0022,\\u0022labelSize\\u0022:\\u0022medium\\u0022,\\u0022labelColor\\u0022:\\u0022rgba(0, 0, 0, 0.85)\\u0022,\\u0022labelSublabelColor\\u0022:\\u0022rgba(0, 0, 0, 0.55)\\u0022,\\u0022labelErrorColor\\u0022:\\u0022#d63637\\u0022,\\u0022buttonSize\\u0022:\\u0022medium\\u0022,\\u0022buttonBorderStyle\\u0022:\\u0022solid\\u0022,\\u0022buttonBorderSize\\u0022:\\u00223px\\u0022,\\u0022buttonBorderRadius\\u0022:\\u00223px\\u0022,\\u0022buttonBackgroundColor\\u0022:\\u0022#8a161c\\u0022,\\u0022buttonTextColor\\u0022:\\u0022#ffffff\\u0022,\\u0022buttonBorderColor\\u0022:\\u0022#066aab\\u0022,\\u0022pageBreakColor\\u0022:\\u0022#066aab\\u0022,\\u0022containerPadding\\u0022:\\u00220px\\u0022,\\u0022containerBorderStyle\\u0022:\\u0022none\\u0022,\\u0022containerBorderWidth\\u0022:\\u00221px\\u0022,\\u0022containerBorderColor\\u0022:\\u0022#000000\\u0022,\\u0022containerBorderRadius\\u0022:\\u00223px\\u0022,\\u0022containerShadowSize\\u0022:\\u0022none\\u0022,\\u0022customCss\\u0022:\\u0022\\u0022}\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2px\",\"fieldBorderRadius\":\"15px\",\"fieldBorderColor\":\"8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"buttonBorderStyle\":\"solid\",\"buttonBorderSize\":\"3px\",\"buttonBackgroundColor\":\"#8a161c\"} /-->','','','publish','closed','closed','','contact','','','2026-02-06 15:03:57','2026-02-06 14:03:57','',0,'http://porfolio.local/?page_id=56',0,'page','',0);
INSERT INTO `wp_posts` VALUES (57,1,'2026-02-06 13:40:23','2026-02-06 12:40:23','<!-- wp:wpforms/form-selector {\"clientId\":\"69a555de-95ab-4bce-ac2f-418f2bdd5b6b\",\"formId\":\"21\",\"theme\":\"default-copy-1\",\"themeName\":\"Default (Copie)\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"copyPasteJsonValue\":\"{\\u0022displayTitle\\u0022:false,\\u0022displayDesc\\u0022:false,\\u0022theme\\u0022:\\u0022default-copy-1\\u0022,\\u0022themeName\\u0022:\\u0022Default (Copie)\\u0022,\\u0022fieldSize\\u0022:\\u0022medium\\u0022,\\u0022backgroundImage\\u0022:\\u0022none\\u0022,\\u0022backgroundPosition\\u0022:\\u0022center center\\u0022,\\u0022backgroundRepeat\\u0022:\\u0022no-repeat\\u0022,\\u0022backgroundSizeMode\\u0022:\\u0022cover\\u0022,\\u0022backgroundSize\\u0022:\\u0022cover\\u0022,\\u0022backgroundWidth\\u0022:\\u0022100px\\u0022,\\u0022backgroundHeight\\u0022:\\u0022100px\\u0022,\\u0022backgroundUrl\\u0022:\\u0022url()\\u0022,\\u0022backgroundColor\\u0022:\\u0022rgba( 0, 0, 0, 0 )\\u0022,\\u0022fieldBorderRadius\\u0022:\\u002215px\\u0022,\\u0022fieldBorderStyle\\u0022:\\u0022dotted\\u0022,\\u0022fieldBorderSize\\u0022:\\u00222px\\u0022,\\u0022fieldBackgroundColor\\u0022:\\u0022#ffffff\\u0022,\\u0022fieldBorderColor\\u0022:\\u00228a161c\\u0022,\\u0022fieldTextColor\\u0022:\\u0022rgba(0, 0, 0, 0.7)\\u0022,\\u0022fieldMenuColor\\u0022:\\u0022#ffffff\\u0022,\\u0022labelSize\\u0022:\\u0022medium\\u0022,\\u0022labelColor\\u0022:\\u0022rgba(0, 0, 0, 0.85)\\u0022,\\u0022labelSublabelColor\\u0022:\\u0022rgba(0, 0, 0, 0.55)\\u0022,\\u0022labelErrorColor\\u0022:\\u0022#d63637\\u0022,\\u0022buttonSize\\u0022:\\u0022medium\\u0022,\\u0022buttonBorderStyle\\u0022:\\u0022solid\\u0022,\\u0022buttonBorderSize\\u0022:\\u00223px\\u0022,\\u0022buttonBorderRadius\\u0022:\\u00223px\\u0022,\\u0022buttonBackgroundColor\\u0022:\\u0022#8a161c\\u0022,\\u0022buttonTextColor\\u0022:\\u0022#ffffff\\u0022,\\u0022buttonBorderColor\\u0022:\\u0022#066aab\\u0022,\\u0022pageBreakColor\\u0022:\\u0022#066aab\\u0022,\\u0022containerPadding\\u0022:\\u00220px\\u0022,\\u0022containerBorderStyle\\u0022:\\u0022none\\u0022,\\u0022containerBorderWidth\\u0022:\\u00221px\\u0022,\\u0022containerBorderColor\\u0022:\\u0022#000000\\u0022,\\u0022containerBorderRadius\\u0022:\\u00223px\\u0022,\\u0022containerShadowSize\\u0022:\\u0022none\\u0022,\\u0022customCss\\u0022:\\u0022\\u0022}\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2px\",\"fieldBorderRadius\":\"15px\",\"fieldBorderColor\":\"8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"buttonBorderStyle\":\"solid\",\"buttonBorderSize\":\"3px\",\"buttonBackgroundColor\":\"#8a161c\"} /-->','Contact','','inherit','closed','closed','','56-revision-v1','','','2026-02-06 13:40:23','2026-02-06 12:40:23','',56,'http://porfolio.local/?p=57',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (61,1,'2026-02-06 13:42:03','2026-02-06 12:42:03',' ','','','publish','closed','closed','','61','','','2026-02-06 13:42:03','2026-02-06 12:42:03','',0,'http://porfolio.local/?p=61',3,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (62,1,'2026-02-06 13:42:03','2026-02-06 12:42:03',' ','','','publish','closed','closed','','62','','','2026-02-06 13:42:03','2026-02-06 12:42:03','',0,'http://porfolio.local/?p=62',1,'nav_menu_item','',0);
INSERT INTO `wp_posts` VALUES (65,1,'2026-02-06 14:16:24','2026-02-06 13:16:24','','test','','trash','open','closed','','test__trashed','','','2026-02-06 14:16:48','2026-02-06 13:16:48','',0,'http://porfolio.local/?post_type=projets&#038;p=65',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (66,1,'2026-02-06 14:16:38','2026-02-06 13:16:38','','test','','trash','open','closed','','test-2__trashed','','','2026-02-10 09:34:17','2026-02-10 08:34:17','',0,'http://porfolio.local/?post_type=projets&#038;p=66',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (69,1,'2026-02-06 15:03:04','2026-02-06 14:03:04','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"#000000\",\"labelSize\":\"medium\",\"labelColor\":\"#ffffff\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#066aab\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"rgba(0, 0, 0, 0.7)\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"#ffffff\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#066aab\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 15:03:04','2026-02-06 14:03:04','',21,'http://porfolio.local/?p=69',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (70,1,'2026-02-06 15:03:57','2026-02-06 14:03:57','<!-- wp:wpforms/form-selector {\"clientId\":\"69a555de-95ab-4bce-ac2f-418f2bdd5b6b\",\"formId\":\"21\",\"theme\":\"default-copy-1\",\"themeName\":\"Default (Copie)\",\"labelColor\":\"rgba(0, 0, 0, 0.85)\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"copyPasteJsonValue\":\"{\\u0022displayTitle\\u0022:false,\\u0022displayDesc\\u0022:false,\\u0022theme\\u0022:\\u0022default-copy-1\\u0022,\\u0022themeName\\u0022:\\u0022Default (Copie)\\u0022,\\u0022fieldSize\\u0022:\\u0022medium\\u0022,\\u0022backgroundImage\\u0022:\\u0022none\\u0022,\\u0022backgroundPosition\\u0022:\\u0022center center\\u0022,\\u0022backgroundRepeat\\u0022:\\u0022no-repeat\\u0022,\\u0022backgroundSizeMode\\u0022:\\u0022cover\\u0022,\\u0022backgroundSize\\u0022:\\u0022cover\\u0022,\\u0022backgroundWidth\\u0022:\\u0022100px\\u0022,\\u0022backgroundHeight\\u0022:\\u0022100px\\u0022,\\u0022backgroundUrl\\u0022:\\u0022url()\\u0022,\\u0022backgroundColor\\u0022:\\u0022rgba( 0, 0, 0, 0 )\\u0022,\\u0022fieldBorderRadius\\u0022:\\u002215px\\u0022,\\u0022fieldBorderStyle\\u0022:\\u0022dotted\\u0022,\\u0022fieldBorderSize\\u0022:\\u00222px\\u0022,\\u0022fieldBackgroundColor\\u0022:\\u0022#ffffff\\u0022,\\u0022fieldBorderColor\\u0022:\\u00228a161c\\u0022,\\u0022fieldTextColor\\u0022:\\u0022rgba(0, 0, 0, 0.7)\\u0022,\\u0022fieldMenuColor\\u0022:\\u0022#ffffff\\u0022,\\u0022labelSize\\u0022:\\u0022medium\\u0022,\\u0022labelColor\\u0022:\\u0022rgba(0, 0, 0, 0.85)\\u0022,\\u0022labelSublabelColor\\u0022:\\u0022rgba(0, 0, 0, 0.55)\\u0022,\\u0022labelErrorColor\\u0022:\\u0022#d63637\\u0022,\\u0022buttonSize\\u0022:\\u0022medium\\u0022,\\u0022buttonBorderStyle\\u0022:\\u0022solid\\u0022,\\u0022buttonBorderSize\\u0022:\\u00223px\\u0022,\\u0022buttonBorderRadius\\u0022:\\u00223px\\u0022,\\u0022buttonBackgroundColor\\u0022:\\u0022#8a161c\\u0022,\\u0022buttonTextColor\\u0022:\\u0022#ffffff\\u0022,\\u0022buttonBorderColor\\u0022:\\u0022#066aab\\u0022,\\u0022pageBreakColor\\u0022:\\u0022#066aab\\u0022,\\u0022containerPadding\\u0022:\\u00220px\\u0022,\\u0022containerBorderStyle\\u0022:\\u0022none\\u0022,\\u0022containerBorderWidth\\u0022:\\u00221px\\u0022,\\u0022containerBorderColor\\u0022:\\u0022#000000\\u0022,\\u0022containerBorderRadius\\u0022:\\u00223px\\u0022,\\u0022containerShadowSize\\u0022:\\u0022none\\u0022,\\u0022customCss\\u0022:\\u0022\\u0022}\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2px\",\"fieldBorderRadius\":\"15px\",\"fieldBorderColor\":\"8a161c\",\"fieldTextColor\":\"rgba(0, 0, 0, 0.7)\",\"buttonBorderStyle\":\"solid\",\"buttonBorderSize\":\"3px\",\"buttonBackgroundColor\":\"#8a161c\"} /-->','','','inherit','closed','closed','','56-revision-v1','','','2026-02-06 15:03:57','2026-02-06 14:03:57','',56,'http://porfolio.local/?p=70',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (71,1,'2026-02-06 15:05:45','2026-02-06 14:05:45','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Intro','','inherit','closed','closed','','1-revision-v1','','','2026-02-06 15:05:45','2026-02-06 14:05:45','',1,'http://porfolio.local/?p=71',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (72,1,'2026-02-06 15:53:50','2026-02-06 14:53:50','','map','','inherit','open','closed','','map-2','','','2026-02-06 15:53:50','2026-02-06 14:53:50','',66,'http://porfolio.local/wp-content/uploads/2026/02/map-1.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (73,1,'2026-02-06 16:19:14','2026-02-06 15:19:14','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"dotted\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"#000000\",\"labelSize\":\"medium\",\"labelColor\":\"#ffffff\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"solid\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#8a161c\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"dotted\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"#000000\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"#ffffff\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"solid\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#8a161c\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 16:19:14','2026-02-06 15:19:14','',21,'http://porfolio.local/?p=73',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (74,1,'2026-02-06 16:33:02','2026-02-06 15:33:02','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"none\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"#000000\",\"labelSize\":\"medium\",\"labelColor\":\"#ffffff\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#8a161c\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"none\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"#000000\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"#ffffff\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#8a161c\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de nous avoir contact\\u00e9s\\u00a0! Nous allons revenir vers vous rapidement.<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-06 16:33:02','2026-02-06 15:33:02','',21,'http://porfolio.local/?p=74',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (76,1,'2026-02-10 09:38:13','2026-02-10 08:38:13','','Sokoban','','publish','open','closed','','sokoban','','','2026-02-10 09:47:19','2026-02-10 08:47:19','',0,'http://porfolio.local/?post_type=projets&#038;p=76',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (77,1,'2026-02-10 09:39:44','2026-02-10 08:39:44','<!-- wp:paragraph -->\n<p>Je viens de finaliser mon dernier projet back-end : une application de gestion de dépenses entre amis (type Tricount).<br><br>L\'objectif n\'était pas seulement de créer une app qui fonctionne, mais de comprendre ce qui se passe \"sous le capot\" d\'un framework. J\'ai donc tout codé en PHP Natif avec une architecture MVC stricte.<br><br>💡 Ce que l\'application permet de faire :<br>✅ Authentification complète (Inscription, Connexion, Sécurité).<br>✅ Création de dépenses partagées avec gestion des participants (Many-to-Many).<br>✅ Dashboard dynamique avec calcul des totaux.<br>✅ Système de remboursement \"intelligent\" : un remboursement peut cibler une dépense spécifique et la clôturer automatiquement une fois le montant atteint.<br><br>Ce projet m\'a permis de solidifier ma logique algorithmique et ma maîtrise de la POO.<br><br>Merci à mon binôme <a href=\"https://www.linkedin.com/in/mathilde-marco/\">Mathilde Marco</a> pour le travail sur ce merveilleux CSS ! 🤝<br><br>💻 Stack technique : PHP 8 (POO), MySQL, Twig, Bootstrap.</p>\n<!-- /wp:paragraph -->','Tricount','','publish','open','closed','','projet-tricount','','','2026-02-10 14:54:22','2026-02-10 13:54:22','',0,'http://porfolio.local/?post_type=projets&#038;p=77',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (78,1,'2026-02-10 09:40:27','2026-02-10 08:40:27','','Pâtisserie','','publish','open','closed','','site-patisserie','','','2026-02-10 09:42:14','2026-02-10 08:42:14','',0,'http://porfolio.local/?post_type=projets&#038;p=78',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (79,1,'2026-02-10 09:41:11','2026-02-10 08:41:11','','The league','','publish','open','closed','','the-league','','','2026-02-10 09:46:20','2026-02-10 08:46:20','',0,'http://porfolio.local/?post_type=projets&#038;p=79',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (80,1,'2026-02-10 09:41:51','2026-02-10 08:41:51','<!-- wp:paragraph -->\n<p>C\'est une fin de Gamejam dans le cadre d\'un cours de JS. Petit RPG roguelike fait uniquement en JS vanilla, HTML et CSS.<br>Le projet intègre : Système de Classes : Choix entre Guerrier, Paladin ou Voleur avec des statistiques uniques injectées dynamiquement. 💥 Combats Temps Réel/Tour par tour : Gestion des calculs des dégâts basé sur l\'attaque vs la défense. ❤️ Gestion d\'état : Barres de vie réactives, potions et persistance de la mort des ennemis sur la carte. 🗺️ Collision de la map : Déplacement case par case.<br>Merci à mon binôme <a href=\"https://www.linkedin.com/in/mathys-jolly/\">Mathys Jolly</a> ! 🤝</p>\n<!-- /wp:paragraph -->','Roguelike JDR','','publish','open','closed','','roguelike-jdr','','','2026-02-10 14:53:49','2026-02-10 13:53:49','',0,'http://porfolio.local/?post_type=projets&#038;p=80',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (81,1,'2026-02-10 09:45:39','2026-02-10 08:45:39','','1765892302729','','inherit','open','closed','','1765892302729','','','2026-02-10 09:45:39','2026-02-10 08:45:39','',79,'http://porfolio.local/wp-content/uploads/2026/02/1765892302729.jpg',0,'attachment','image/jpeg',0);
INSERT INTO `wp_posts` VALUES (82,1,'2026-02-10 09:47:12','2026-02-10 08:47:12','','Capture d\'écran 2025-11-03 112929','','inherit','open','closed','','capture-decran-2025-11-03-112929','','','2026-02-10 09:47:12','2026-02-10 08:47:12','',76,'http://porfolio.local/wp-content/uploads/2026/02/Capture-decran-2025-11-03-112929.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (86,1,'2026-02-12 10:56:37','2026-02-12 09:56:37','','Screen photo','','inherit','open','closed','','screen-photo','','','2026-02-12 10:56:37','2026-02-12 09:56:37','',39,'http://porfolio.local/wp-content/uploads/2026/02/Screen-photo.png',0,'attachment','image/png',0);
INSERT INTO `wp_posts` VALUES (87,1,'2026-02-12 11:32:59','2026-02-12 10:32:59','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Home','','publish','closed','closed','','home','','','2026-02-25 19:26:30','2026-02-25 18:26:30','',0,'http://porfolio.local/?page_id=87',0,'page','',0);
INSERT INTO `wp_posts` VALUES (88,1,'2026-02-12 11:32:59','2026-02-12 10:32:59','<!-- wp:paragraph -->\n<p>ffff</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-12 11:32:59','2026-02-12 10:32:59','',87,'http://porfolio.local/?p=88',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (89,1,'2026-02-12 11:34:20','2026-02-12 10:34:20','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-12 11:34:20','2026-02-12 10:34:20','',87,'http://porfolio.local/?p=89',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (90,1,'2026-02-12 11:53:02','2026-02-12 10:53:02','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.sdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfghsdxcfvgbnhjb vcfdxctghyunjbvgfctrdfghyujkiiijhgfcxcfgh</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-12 11:53:02','2026-02-12 10:53:02','',87,'http://porfolio.local/?p=90',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (91,1,'2026-02-12 14:17:05','2026-02-12 13:17:05','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-12 14:17:05','2026-02-12 13:17:05','',87,'http://porfolio.local/?p=91',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (92,1,'2026-02-12 16:05:27','2026-02-12 15:05:27','{\"fields\":{\"1\":{\"id\":\"1\",\"type\":\"name\",\"label\":\"Nom\",\"format\":\"first-last\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"simple_placeholder\":\"\",\"simple_default\":\"\",\"first_placeholder\":\"\",\"first_default\":\"\",\"middle_placeholder\":\"\",\"middle_default\":\"\",\"last_placeholder\":\"\",\"last_default\":\"\",\"css\":\"\"},\"2\":{\"id\":\"2\",\"type\":\"email\",\"label\":\"E-mail\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Email associ\\u00e9...\",\"confirmation_placeholder\":\"\",\"default_value\":false,\"filter_type\":\"\",\"allowlist\":\"\",\"denylist\":\"\",\"css\":\"\"},\"4\":{\"id\":\"4\",\"type\":\"checkbox\",\"label\":\"Qui \\u00eates-vous ?\",\"choices\":{\"1\":{\"label\":\"Recruteur\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"},\"2\":{\"label\":\"Autre\",\"value\":\"\",\"image\":\"\",\"icon\":\"face-smile\",\"icon_style\":\"regular\"}},\"choices_images_style\":\"modern\",\"choices_icons_color\":\"#066aab\",\"choices_icons_size\":\"large\",\"choices_icons_style\":\"default\",\"description\":\"\",\"input_columns\":\"\",\"choice_limit\":\"1\",\"dynamic_choices\":\"\",\"css\":\"\"},\"3\":{\"id\":\"3\",\"type\":\"textarea\",\"label\":\"Message\",\"description\":\"\",\"required\":\"1\",\"size\":\"medium\",\"placeholder\":\"Saisir le message...\",\"limit_count\":\"1\",\"limit_mode\":\"characters\",\"default_value\":\"\",\"css\":\"\"}},\"id\":\"21\",\"field_id\":5,\"settings\":{\"themes\":{\"wpformsTheme\":\"default-copy-1\",\"isCustomTheme\":\"true\",\"themeName\":\"Default (Copie)\",\"fieldSize\":\"medium\",\"fieldBorderStyle\":\"none\",\"fieldBorderSize\":\"2\",\"fieldBorderRadius\":\"15\",\"fieldBackgroundColor\":\"#ffffff\",\"fieldBorderColor\":\"#8a161c\",\"fieldTextColor\":\"#000000\",\"labelSize\":\"medium\",\"labelColor\":\"#ffffff\",\"labelSublabelColor\":\"rgba(0, 0, 0, 0.55)\",\"labelErrorColor\":\"#d63637\",\"buttonSize\":\"medium\",\"buttonBorderStyle\":\"none\",\"buttonBorderSize\":\"1\",\"buttonBorderRadius\":\"3\",\"buttonBackgroundColor\":\"#8a161c\",\"buttonBorderColor\":\"#8a161c\",\"buttonTextColor\":\"#ffffff\",\"containerPadding\":\"0\",\"containerBorderStyle\":\"none\",\"containerBorderWidth\":\"1\",\"containerBorderRadius\":\"3\",\"containerBorderColor\":\"#000000\",\"containerShadowSize\":\"none\",\"backgroundColor\":\"rgba(0, 0, 0, 0)\",\"backgroundImage\":\"none\",\"backgroundSize\":\"cover\",\"backgroundUrl\":\"url()\",\"fieldMenuColor\":\"#ffffff\",\"pageBreakColor\":\"#066aab\",\"customCss\":\"\",\"copyPasteJsonValue\":\"{\\\"themeName\\\":\\\"Default (Copie)\\\",\\\"isCustomTheme\\\":\\\"true\\\",\\\"wpformsTheme\\\":\\\"default-copy-1\\\",\\\"customCss\\\":\\\"\\\",\\\"containerPadding\\\":\\\"0\\\",\\\"containerBorderStyle\\\":\\\"none\\\",\\\"containerBorderWidth\\\":\\\"1\\\",\\\"containerBorderRadius\\\":\\\"3\\\",\\\"containerShadowSize\\\":\\\"none\\\",\\\"containerBorderColor\\\":\\\"#000000\\\",\\\"fieldSize\\\":\\\"medium\\\",\\\"fieldBorderStyle\\\":\\\"none\\\",\\\"fieldBorderRadius\\\":\\\"15\\\",\\\"fieldBorderSize\\\":\\\"2\\\",\\\"fieldBackgroundColor\\\":\\\"#ffffff\\\",\\\"fieldBorderColor\\\":\\\"#8a161c\\\",\\\"fieldTextColor\\\":\\\"#000000\\\",\\\"fieldMenuColor\\\":\\\"#ffffff\\\",\\\"pageBreakColor\\\":\\\"#066aab\\\",\\\"labelSize\\\":\\\"medium\\\",\\\"labelColor\\\":\\\"#ffffff\\\",\\\"labelSublabelColor\\\":\\\"rgba(0, 0, 0, 0.55)\\\",\\\"labelErrorColor\\\":\\\"#d63637\\\",\\\"buttonSize\\\":\\\"medium\\\",\\\"buttonBorderStyle\\\":\\\"none\\\",\\\"buttonBorderSize\\\":\\\"1\\\",\\\"buttonBorderRadius\\\":\\\"3\\\",\\\"buttonBackgroundColor\\\":\\\"#8a161c\\\",\\\"buttonBorderColor\\\":\\\"#8a161c\\\",\\\"buttonTextColor\\\":\\\"#ffffff\\\",\\\"backgroundColor\\\":\\\"rgba(0, 0, 0, 0)\\\",\\\"backgroundPosition\\\":\\\"center center\\\",\\\"backgroundUrl\\\":\\\"url()\\\",\\\"backgroundRepeat\\\":\\\"no-repeat\\\",\\\"backgroundSize\\\":\\\"cover\\\",\\\"backgroundSizeMode\\\":\\\"cover\\\",\\\"backgroundWidth\\\":\\\"100\\\",\\\"backgroundHeight\\\":\\\"100\\\",\\\"backgroundImage\\\":\\\"none\\\"}\"},\"form_title\":\"Formulaire de contact simple\",\"form_desc\":\"\",\"submit_text\":\"Envoyer\",\"submit_text_processing\":\"Envoi...\",\"form_class\":\"\",\"submit_class\":\"\",\"ajax_submit\":\"1\",\"notification_enable\":\"1\",\"notifications\":{\"1\":{\"email\":\"{admin_email}\",\"subject\":\"Nouvelle entr\\u00e9e\\u00a0: Formulaire de contact simple\",\"sender_name\":\"ce_que_vous_voulez\",\"sender_address\":\"{admin_email}\",\"replyto\":\"{field_id=\\\"2\\\"}\",\"message\":\"{all_fields}\",\"template\":\"\"}},\"confirmations\":{\"1\":{\"type\":\"message\",\"message\":\"<p>Merci de votre temps, je vous contacte au plus vite !<\\/p>\",\"message_scroll\":\"1\",\"page\":\"previous_page\",\"page_url_parameters\":\"\",\"redirect\":\"\"}},\"antispam_v3\":\"1\",\"anti_spam\":{\"time_limit\":{\"enable\":\"1\",\"duration\":\"2\"},\"filtering_store_spam\":\"1\"},\"form_tags\":[],\"store_spam_entries\":\"0\"},\"search_terms\":\"\",\"providers\":{\"constant-contact-v3\":[]},\"meta\":{\"template\":\"simple-contact-form-template\"}}','Formulaire de contact simple','','inherit','closed','closed','','21-revision-v1','','','2026-02-12 16:05:27','2026-02-12 15:05:27','',21,'http://porfolio.local/?p=92',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (93,1,'2026-02-12 16:53:34','2026-02-12 15:53:34','<!-- wp:paragraph -->\n<p>J\'ai développé un thème WordPress complet intégrant une structure de données complexe (CPT, Taxonomies, Meta Boxes) pour la gestion de projets. La particularité du site réside dans son front-end : j\'ai codé en JavaScript Vanilla une classe orientée objet gérant un effet de \"lampe torche\" dynamique. Cela utilise des masques SVG et la manipulation du DOM en temps réel pour créer une navigation immersive où l\'utilisateur révèle le contenu dans l\'obscurité.</p>\n<!-- /wp:paragraph -->','Mon super portfolio','','publish','open','closed','','mon-super-portfolio','','','2026-02-12 16:56:15','2026-02-12 15:56:15','',0,'http://porfolio.local/?post_type=projets&#038;p=93',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (94,1,'2026-02-24 10:48:47','0000-00-00 00:00:00','','Brouillon auto','','auto-draft','open','open','','','','','2026-02-24 10:48:47','0000-00-00 00:00:00','',0,'http://porfolio.local/?p=94',0,'post','',0);
INSERT INTO `wp_posts` VALUES (95,1,'2026-02-25 19:23:50','2026-02-25 18:23:50','<!-- wp:paragraph -->\n<p>résumé</p>\n<!-- /wp:paragraph -->','titre','','trash','open','closed','','titre__trashed','','','2026-02-25 20:16:13','2026-02-25 19:16:13','',0,'http://porfolio.local/?post_type=projets&#038;p=95',0,'projets','',0);
INSERT INTO `wp_posts` VALUES (96,1,'2026-02-25 19:25:44','2026-02-25 18:25:44','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.zesrdhujoi</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-25 19:25:44','2026-02-25 18:25:44','',87,'http://porfolio.local/?p=96',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (98,1,'2026-02-25 19:26:29','2026-02-25 18:26:29','<!-- wp:paragraph -->\n<p>J\'ai 21 ans. Étudiante à Coda, j\'aime la muscu et les animaux.</p>\n<!-- /wp:paragraph -->','Home','','inherit','closed','closed','','87-revision-v1','','','2026-02-25 19:26:29','2026-02-25 18:26:29','',87,'http://porfolio.local/?p=98',0,'revision','',0);
INSERT INTO `wp_posts` VALUES (99,1,'2026-02-26 15:56:50','2026-02-26 14:56:50','<!-- wp:paragraph -->\n<p>réqume</p>\n<!-- /wp:paragraph -->','titre','','trash','open','closed','','titre__trashed-2','','','2026-02-26 16:02:08','2026-02-26 15:02:08','',0,'http://porfolio.local/?post_type=projets&#038;p=99',0,'projets','',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint unsigned NOT NULL DEFAULT '0',
  `term_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES (1,1,0);
INSERT INTO `wp_term_relationships` VALUES (7,2,0);
INSERT INTO `wp_term_relationships` VALUES (10,3,0);
INSERT INTO `wp_term_relationships` VALUES (61,4,0);
INSERT INTO `wp_term_relationships` VALUES (62,4,0);
INSERT INTO `wp_term_relationships` VALUES (76,11,0);
INSERT INTO `wp_term_relationships` VALUES (77,12,0);
INSERT INTO `wp_term_relationships` VALUES (77,13,0);
INSERT INTO `wp_term_relationships` VALUES (78,12,0);
INSERT INTO `wp_term_relationships` VALUES (79,12,0);
INSERT INTO `wp_term_relationships` VALUES (79,13,0);
INSERT INTO `wp_term_relationships` VALUES (80,12,0);
INSERT INTO `wp_term_relationships` VALUES (80,14,0);
INSERT INTO `wp_term_relationships` VALUES (93,12,0);
INSERT INTO `wp_term_relationships` VALUES (93,14,0);
INSERT INTO `wp_term_relationships` VALUES (93,16,0);
INSERT INTO `wp_term_relationships` VALUES (95,12,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint unsigned NOT NULL DEFAULT '0',
  `count` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES (1,1,'category','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (2,2,'wp_theme','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (3,3,'wp_theme','',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (4,4,'nav_menu','',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (5,5,'skill','c',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (6,6,'skill','css',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (7,7,'skill','html',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (11,11,'competence','C',0,1);
INSERT INTO `wp_term_taxonomy` VALUES (12,12,'competence','HTML/CSS',0,5);
INSERT INTO `wp_term_taxonomy` VALUES (13,13,'competence','PHP',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (14,14,'competence','JS',0,2);
INSERT INTO `wp_term_taxonomy` VALUES (15,15,'objectif','',0,0);
INSERT INTO `wp_term_taxonomy` VALUES (16,16,'competence','Réalisation de thèmes',0,1);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES (1,'Non classé','non-classe',0);
INSERT INTO `wp_terms` VALUES (2,'twentytwentyfive','twentytwentyfive',0);
INSERT INTO `wp_terms` VALUES (3,'hello-elementor','hello-elementor',0);
INSERT INTO `wp_terms` VALUES (4,'premier','premier',0);
INSERT INTO `wp_terms` VALUES (5,'c','c',0);
INSERT INTO `wp_terms` VALUES (6,'css','css',0);
INSERT INTO `wp_terms` VALUES (7,'html','html',0);
INSERT INTO `wp_terms` VALUES (11,'C','c',0);
INSERT INTO `wp_terms` VALUES (12,'HTML/CSS','html-css',0);
INSERT INTO `wp_terms` VALUES (13,'PHP','php',0);
INSERT INTO `wp_terms` VALUES (14,'JS','js',0);
INSERT INTO `wp_terms` VALUES (15,'Développer ma maîtrise IU/UX','developper-ma-maitrise-iu-ux',0);
INSERT INTO `wp_terms` VALUES (16,'WordPress','wordpress',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES (1,1,'nickname','Moi');
INSERT INTO `wp_usermeta` VALUES (2,1,'first_name','');
INSERT INTO `wp_usermeta` VALUES (3,1,'last_name','');
INSERT INTO `wp_usermeta` VALUES (4,1,'description','');
INSERT INTO `wp_usermeta` VALUES (5,1,'rich_editing','true');
INSERT INTO `wp_usermeta` VALUES (6,1,'syntax_highlighting','true');
INSERT INTO `wp_usermeta` VALUES (7,1,'comment_shortcuts','false');
INSERT INTO `wp_usermeta` VALUES (8,1,'admin_color','modern');
INSERT INTO `wp_usermeta` VALUES (9,1,'use_ssl','0');
INSERT INTO `wp_usermeta` VALUES (10,1,'show_admin_bar_front','true');
INSERT INTO `wp_usermeta` VALUES (11,1,'locale','');
INSERT INTO `wp_usermeta` VALUES (12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (13,1,'wp_user_level','10');
INSERT INTO `wp_usermeta` VALUES (14,1,'dismissed_wp_pointers','theme_editor_notice');
INSERT INTO `wp_usermeta` VALUES (15,1,'show_welcome_panel','1');
INSERT INTO `wp_usermeta` VALUES (16,1,'session_tokens','a:1:{s:64:\"a54e7178730cff0b91214c3460572d538b5f2bd27d462e83e59a1ce38606eced\";a:4:{s:10:\"expiration\";i:1772290533;s:2:\"ip\";s:9:\"127.0.0.1\";s:2:\"ua\";s:141:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0 (Edition std-2)\";s:5:\"login\";i:1772117733;}}');
INSERT INTO `wp_usermeta` VALUES (17,1,'wp_dashboard_quick_press_last_post_id','94');
INSERT INTO `wp_usermeta` VALUES (18,1,'wp_persisted_preferences','a:3:{s:4:\"core\";a:3:{s:26:\"isComplementaryAreaVisible\";b:1;s:24:\"enableChoosePatternModal\";b:1;s:10:\"openPanels\";a:5:{i:0;s:11:\"post-status\";i:1;s:24:\"yoast-seo/document-panel\";i:2;s:25:\"taxonomy-panel-competence\";i:3;s:23:\"taxonomy-panel-category\";i:4;s:23:\"taxonomy-panel-post_tag\";}}s:14:\"core/edit-post\";a:3:{s:12:\"welcomeGuide\";b:0;s:19:\"metaBoxesMainIsOpen\";b:1;s:23:\"metaBoxesMainOpenHeight\";i:264;}s:9:\"_modified\";s:24:\"2026-02-12T10:32:17.132Z\";}');
INSERT INTO `wp_usermeta` VALUES (19,1,'nav_menu_recently_edited','4');
INSERT INTO `wp_usermeta` VALUES (20,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}');
INSERT INTO `wp_usermeta` VALUES (21,1,'metaboxhidden_nav-menus','a:1:{i:0;s:12:\"add-post_tag\";}');
INSERT INTO `wp_usermeta` VALUES (22,1,'elementor_introduction','a:4:{s:27:\"e-editor-one-notice-pointer\";b:1;s:27:\"ai-get-started-announcement\";b:1;s:20:\"globals_introduction\";b:1;s:28:\"yoast-introduction-editor-v2\";b:1;}');
INSERT INTO `wp_usermeta` VALUES (23,1,'_hello_elementor_install_notice','1');
INSERT INTO `wp_usermeta` VALUES (24,1,'wpforms_overview_table_columns','a:6:{i:1;s:4:\"name\";i:2;s:4:\"tags\";i:3;s:6:\"author\";i:4;s:9:\"shortcode\";i:5;s:7:\"created\";i:6;s:9:\"locations\";}');
INSERT INTO `wp_usermeta` VALUES (25,1,'elementor_admin_notices','a:1:{s:20:\"ally_pages_promotion\";a:2:{s:9:\"is_viewed\";b:1;s:4:\"meta\";a:0:{}}}');
INSERT INTO `wp_usermeta` VALUES (26,1,'_yoast_wpseo_introductions','a:1:{s:29:\"ai-brand-insights-post-launch\";a:2:{s:7:\"is_seen\";b:1;s:7:\"seen_on\";i:1770995139;}}');
INSERT INTO `wp_usermeta` VALUES (27,1,'_yoast_wpseo_task_list_opt_in_notification_seen','1');
INSERT INTO `wp_usermeta` VALUES (28,1,'meta-box-order_page','a:4:{s:6:\"normal\";s:34:\"acf-group_69833d1cb8c5f,wpseo_meta\";s:8:\"advanced\";s:0:\"\";s:4:\"side\";s:0:\"\";s:15:\"acf_after_title\";s:0:\"\";}');
INSERT INTO `wp_usermeta` VALUES (29,1,'wp_user-settings','editor=tinymce&advImgDetails=show&libraryContent=browse');
INSERT INTO `wp_usermeta` VALUES (30,1,'wp_user-settings-time','1770389633');
INSERT INTO `wp_usermeta` VALUES (31,1,'wfls-last-login','1772117733');
INSERT INTO `wp_usermeta` VALUES (36,1,'elementor_dismissed_editor_notices','a:1:{i:0;s:19:\"ally_heading_notice\";}');
INSERT INTO `wp_usermeta` VALUES (37,1,'wpforms_dismissed','a:1:{s:20:\"edu-edit-post-notice\";i:1770381530;}');
INSERT INTO `wp_usermeta` VALUES (38,1,'_yoast_wpseo_profile_updated','1770382363');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int NOT NULL DEFAULT '0',
  `display_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES (1,'Moi','$wp$2y$10$aYOE.IlhmhqhSrKQtuUxb.grMQOwy67dfFEsalezG44uCikHp66U.','moi','marco.mathilde@orange.fr','http://porfolio.local','2026-02-04 09:14:46','',0,'Moi');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfauditevents`
--

DROP TABLE IF EXISTS `wp_wfauditevents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfauditevents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL DEFAULT '',
  `data` text NOT NULL,
  `event_time` double(14,4) NOT NULL,
  `request_id` bigint unsigned NOT NULL,
  `state` enum('new','sending','sent') NOT NULL DEFAULT 'new',
  `state_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfauditevents`
--

LOCK TABLES `wp_wfauditevents` WRITE;
/*!40000 ALTER TABLE `wp_wfauditevents` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfauditevents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfblockediplog`
--

DROP TABLE IF EXISTS `wp_wfblockediplog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfblockediplog` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `countryCode` varchar(2) NOT NULL,
  `blockCount` int unsigned NOT NULL DEFAULT '0',
  `unixday` int unsigned NOT NULL,
  `blockType` varchar(50) NOT NULL DEFAULT 'generic',
  PRIMARY KEY (`IP`,`unixday`,`blockType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfblockediplog`
--

LOCK TABLES `wp_wfblockediplog` WRITE;
/*!40000 ALTER TABLE `wp_wfblockediplog` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfblockediplog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfblocks7`
--

DROP TABLE IF EXISTS `wp_wfblocks7`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfblocks7` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` int unsigned NOT NULL DEFAULT '0',
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `blockedTime` bigint NOT NULL,
  `reason` varchar(255) NOT NULL,
  `lastAttempt` int unsigned DEFAULT '0',
  `blockedHits` int unsigned DEFAULT '0',
  `expiration` bigint unsigned NOT NULL DEFAULT '0',
  `parameters` text,
  PRIMARY KEY (`id`),
  KEY `type` (`type`),
  KEY `IP` (`IP`),
  KEY `expiration` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfblocks7`
--

LOCK TABLES `wp_wfblocks7` WRITE;
/*!40000 ALTER TABLE `wp_wfblocks7` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfblocks7` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfconfig`
--

DROP TABLE IF EXISTS `wp_wfconfig`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfconfig` (
  `name` varchar(100) NOT NULL,
  `val` longblob,
  `autoload` enum('no','yes') NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfconfig`
--

LOCK TABLES `wp_wfconfig` WRITE;
/*!40000 ALTER TABLE `wp_wfconfig` DISABLE KEYS */;
INSERT INTO `wp_wfconfig` VALUES ('activatingIP',_binary '127.0.0.1','yes');
INSERT INTO `wp_wfconfig` VALUES ('actUpdateInterval',_binary '2','yes');
INSERT INTO `wp_wfconfig` VALUES ('addCacheComment',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('advancedCommentScanning',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('ajaxWatcherDisabled_admin',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('ajaxWatcherDisabled_front',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertEmails',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_adminLogin',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_block',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_breachLogin',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_firstAdminLoginOnly',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_firstNonAdminLoginOnly',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_loginLockout',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_lostPasswdForm',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_nonAdminLogin',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_scanIssues',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_severityLevel',_binary '25','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_throttle',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_update',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_wafDeactivated',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alertOn_wordfenceDeactivated',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('alert_maxHourly',_binary '5','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowed404s',_binary '/favicon.ico\n/apple-touch-icon*.png\n/*@2x.png\n/browserconfig.xml','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowed404s6116Migration',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowHTTPSCaching',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowLegacy2FA',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('allowMySQLi',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('allScansScheduled',_binary 'a:0:{}','yes');
INSERT INTO `wp_wfconfig` VALUES ('apiKey',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('auditLogMode',_binary 'default','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoBlockScanners',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoUpdate',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('autoUpdateAttempts',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('bannedURLs',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('blockCustomText',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('blockedTime',_binary '300','yes');
INSERT INTO `wp_wfconfig` VALUES ('blocks702Migration',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('cacheType',_binary 'disabled','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_action',_binary 'block','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassRedirDest',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassRedirURL',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_bypassViewURL',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_cookieVal',_binary '69833fae480cf','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_loggedInBlocked',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_redirURL',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('cbl_restOfSiteBlocked',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('checkSpamIP',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('config701Migration',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('config720Migration',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('dbTest',_binary 'a:1:{s:5:\"nonce\";s:64:\"ca74dce388fb58ddb1f6d08312b9ae286c257a6fdda3e072189dc59f493ec357\";}','no');
INSERT INTO `wp_wfconfig` VALUES ('dbVersion',_binary '8.0.35','yes');
INSERT INTO `wp_wfconfig` VALUES ('debugOn',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('deleteTablesOnDeact',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyNextCheck',_binary '1770813996','no');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyNonce',_binary '4c6b222ac8e7b716aa29c5b9c07ddf4089564c533fe74171c278e10ee92fd30b','no');
INSERT INTO `wp_wfconfig` VALUES ('detectProxyRecommendation',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('diagnosticsWflogsRemovalHistory',_binary '[]','no');
INSERT INTO `wp_wfconfig` VALUES ('disableCodeExecutionUploads',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('disableConfigCaching',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('disableWAFIPBlocking',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('dismissAutoPrependNotice',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayAutomaticBlocks',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelAuditLog',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelBlocking',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelLiveTraffic',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('displayTopLevelOptions',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_dashboard_widget_enabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_enabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_excluded_directories',_binary 'wp-content/cache,wp-content/wflogs','yes');
INSERT INTO `wp_wfconfig` VALUES ('email_summary_interval',_binary 'weekly','yes');
INSERT INTO `wp_wfconfig` VALUES ('enableRemoteIpLookup',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('encKey',_binary 'b66fb30819801346','yes');
INSERT INTO `wp_wfconfig` VALUES ('fileContentsGSB6315Migration',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('firewallEnabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('hasKeyConflict',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs_trusted_proxies',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('howGetIPs_trusted_proxy_preset',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('isPaid',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('keyType',_binary 'free','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastAdminLogin',_binary 'a:6:{s:6:\"userID\";i:1;s:8:\"username\";s:3:\"Moi\";s:9:\"firstName\";s:0:\"\";s:8:\"lastName\";s:0:\"\";s:4:\"time\";s:30:\"Thu 26th February @ 03:55:33PM\";s:2:\"IP\";s:9:\"127.0.0.1\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastAuditEvents',_binary 'a:15:{i:0;a:1:{i:0;a:2:{i:0;s:18:\"site.update.plugin\";i:1;i:1772118223;}}i:1;a:1:{i:0;a:2:{i:0;s:18:\"site.update.plugin\";i:1;i:1772118212;}}i:2;a:1:{i:0;a:2:{i:0;s:18:\"site.update.plugin\";i:1;i:1772118194;}}i:3;a:2:{i:0;a:2:{i:0;s:19:\"user.auth.logged-in\";i:1;i:1772117733;}i:1;a:2:{i:0;s:20:\"user.auth.cookie-set\";i:1;i:1772117733;}}i:4;a:2:{i:0;a:2:{i:0;s:19:\"user.auth.logged-in\";i:1;i:1771926524;}i:1;a:2:{i:0;s:20:\"user.auth.cookie-set\";i:1;i:1771926524;}}i:5;a:1:{i:0;a:2:{i:0;s:18:\"site.update.plugin\";i:1;i:1770890409;}}i:6;a:1:{i:0;a:2:{i:0;s:32:\"site.recovery-mode.key-generated\";i:1;i:1770890058;}}i:7;a:1:{i:0;a:2:{i:0;s:32:\"site.recovery-mode.key-generated\";i:1;i:1770382285;}}i:8;a:3:{i:0;a:2:{i:0;s:19:\"site.theme.switched\";i:1;i:1770382284;}i:1;a:2:{i:0;s:22:\"site.option.stylesheet\";i:1;i:1770382284;}i:2;a:2:{i:0;s:20:\"site.option.template\";i:1;i:1770382284;}}i:9;a:1:{i:0;a:2:{i:0;s:18:\"site.update.plugin\";i:1;i:1770375241;}}i:10;a:1:{i:0;a:2:{i:0;s:21:\"site.theme.customized\";i:1;i:1770371962;}}i:11;a:1:{i:0;a:2:{i:0;s:21:\"site.theme.customized\";i:1;i:1770370963;}}i:12;a:1:{i:0;a:2:{i:0;s:21:\"site.theme.customized\";i:1;i:1770370863;}}i:13;a:2:{i:0;a:2:{i:0;s:19:\"user.auth.logged-in\";i:1;i:1770370146;}i:1;a:2:{i:0;s:20:\"user.auth.cookie-set\";i:1;i:1770370146;}}i:14;a:1:{i:0;a:2:{i:0;s:21:\"site.plugin.activated\";i:1;i:1770209197;}}}','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastBlockAggregation',_binary '1772273555','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastDailyCron',_binary '1772273554','yes');
INSERT INTO `wp_wfconfig` VALUES ('lastNotificationID',_binary '6','no');
INSERT INTO `wp_wfconfig` VALUES ('lastPermissionsTemplateCheck',_binary '1772273555','yes');
INSERT INTO `wp_wfconfig` VALUES ('licenseType',_binary 'free','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveActivityPauseEnabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTrafficEnabled',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_displayExpandedRecords',_binary '0','no');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreIPs',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignorePublishers',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreUA',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_ignoreUsers',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_maxAge',_binary '30','yes');
INSERT INTO `wp_wfconfig` VALUES ('liveTraf_maxRows',_binary '2000','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSecurityEnabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_blockAdminReg',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_breachPasswds',_binary 'admins','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_breachPasswds_enabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_countFailMins',_binary '240','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableApplicationPasswords',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableAuthorScan',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_disableOEmbedAuthor',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_enableSeparateTwoFactor',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_lockInvalidUsers',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_lockoutMins',_binary '240','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maskLoginErrors',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maxFailures',_binary '20','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_maxForgotPasswd',_binary '20','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_requireAdminTwoFactor',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_strongPasswds',_binary 'pubs','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_strongPasswds_enabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('loginSec_userBlacklist',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('longEncKey',_binary '9647cb29ce42ec46df830b6b05d3e3fd75357d112edccf636292b3acb7e37ccf','yes');
INSERT INTO `wp_wfconfig` VALUES ('lowResourceScansEnabled',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('manualScanType',_binary 'onceDaily','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Crawlers',_binary 'DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Crawlers_action',_binary 'throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Humans',_binary 'DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('max404Humans_action',_binary 'throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxExecutionTime',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxGlobalRequests',_binary 'DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxGlobalRequests_action',_binary 'throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxMem',_binary '256','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsCrawlers',_binary 'DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsCrawlers_action',_binary 'throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsHumans',_binary 'DISABLED','yes');
INSERT INTO `wp_wfconfig` VALUES ('maxRequestsHumans_action',_binary 'throttle','yes');
INSERT INTO `wp_wfconfig` VALUES ('migration636_email_summary_excluded_directories',_binary '1','no');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_auditlog',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_blocking',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_dashboard',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_firewall',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_livetraffic',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_loginsecurity',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsNewTour_scan',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_auditlog',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_blocking',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_dashboard',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_firewall',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_livetraffic',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_loginsecurity',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('needsUpgradeTour_scan',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('neverBlockBG',_binary 'neverBlockVerified','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_blogHighlights',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_productUpdates',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_promotions',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_scanStatus',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_securityAlerts',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('notification_updatesNeeded',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt1',_binary 'skipped','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt2',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt3',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('onboardingAttempt3Initial',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingDelayedAt',_binary '1772117772','yes');
INSERT INTO `wp_wfconfig` VALUES ('onboardingLastVersion',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('other_blockBadPOST',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_bypassLitespeedNoabort',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_hideWPVersion',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_pwStrengthOnUpdate',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_scanComments',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_scanOutside',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('other_WFNet',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('previousWflogsFileList',_binary '[\".htaccess\",\"attack-data.php\",\"config-livewaf.php\",\"config-synced.php\",\"config-transient.php\",\"config.php\",\"geoip.mmdb\",\"ips.php\",\"rules.php\",\"template.php\"]','yes');
INSERT INTO `wp_wfconfig` VALUES ('recentServerAddr',_binary 'a:1:{s:9:\"127.0.0.1\";i:1772273307;}','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptDismissed',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptInstallDate',_binary '1770209195','yes');
INSERT INTO `wp_wfconfig` VALUES ('satisfactionPromptOverride',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkGSB',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkHowGetIPs',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_checkReadableConfig',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_comments',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_core',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_coreUnknown',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_diskSpace',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_fileContents',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_fileContentsGSB',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_geoipSupport',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_highSense',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_malware',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_oldVersions',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_options',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_passwds',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_plugins',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_posts',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_scanImages',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspectedFiles',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspiciousAdminUsers',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_suspiciousOptions',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_themes',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wafStatus',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wpscan_directoryListingEnabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scansEnabled_wpscan_fullPathDisclosure',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('scanType',_binary 'standard','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_exclude',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_force_ipv4_start',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_include_extra',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_maxDuration',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_maxIssues',_binary '1000','yes');
INSERT INTO `wp_wfconfig` VALUES ('scan_max_resume_attempts',_binary '2','yes');
INSERT INTO `wp_wfconfig` VALUES ('schedMode',_binary 'auto','yes');
INSERT INTO `wp_wfconfig` VALUES ('schedStartHour',_binary '11','yes');
INSERT INTO `wp_wfconfig` VALUES ('scheduledScansEnabled',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('serverDNS',_binary '1772273307;0;127.0.0.1','yes');
INSERT INTO `wp_wfconfig` VALUES ('showAdminBarMenu',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('spamvertizeCheck',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('ssl_verify',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('startScansRemotely',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('supportContent',_binary '{}','no');
INSERT INTO `wp_wfconfig` VALUES ('supportHash',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('timeoffset_wf',_binary '-1','yes');
INSERT INTO `wp_wfconfig` VALUES ('timeoffset_wf_updated',_binary '1772273555','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalAlertsSent',_binary '3','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalLoginHits',_binary '7','yes');
INSERT INTO `wp_wfconfig` VALUES ('totalLogins',_binary '3','yes');
INSERT INTO `wp_wfconfig` VALUES ('touppBypassNextCheck',_binary '0','yes');
INSERT INTO `wp_wfconfig` VALUES ('touppPromptNeeded',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('vulnerabilities_plugin',_binary 'a:5:{i:0;a:3:{s:4:\"slug\";s:22:\"advanced-custom-fields\";s:11:\"fromVersion\";s:5:\"6.7.0\";s:10:\"vulnerable\";b:0;}i:1;a:3:{s:4:\"slug\";s:9:\"elementor\";s:11:\"fromVersion\";s:6:\"3.35.0\";s:10:\"vulnerable\";b:0;}i:2;a:3:{s:4:\"slug\";s:9:\"wordfence\";s:11:\"fromVersion\";s:5:\"8.1.4\";s:10:\"vulnerable\";b:0;}i:3;a:3:{s:4:\"slug\";s:12:\"wpforms-lite\";s:11:\"fromVersion\";s:7:\"1.9.9.2\";s:10:\"vulnerable\";b:0;}i:4;a:3:{s:4:\"slug\";s:13:\"wordpress-seo\";s:11:\"fromVersion\";s:4:\"26.9\";s:10:\"vulnerable\";b:0;}}','no');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertInterval',_binary '600','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertOnAttacks',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertThreshold',_binary '100','yes');
INSERT INTO `wp_wfconfig` VALUES ('wafAlertWhitelist',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('waf_status',_binary 'enabled','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelisted',_binary '','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelistedServices',_binary '{}','yes');
INSERT INTO `wp_wfconfig` VALUES ('whitelistHash',_binary '','no');
INSERT INTO `wp_wfconfig` VALUES ('whitelistPresets',_binary '{}','no');
INSERT INTO `wp_wfconfig` VALUES ('wordfenceI18n',_binary '1','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressPluginVersions',_binary 'a:5:{s:22:\"advanced-custom-fields\";s:5:\"6.7.0\";s:9:\"elementor\";s:6:\"3.35.5\";s:9:\"wordfence\";s:5:\"8.1.4\";s:12:\"wpforms-lite\";s:7:\"1.9.9.3\";s:13:\"wordpress-seo\";s:4:\"27.0\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressThemeVersions',_binary 'a:6:{s:15:\"hello-elementor\";s:5:\"3.4.6\";s:8:\"monTheme\";s:3:\"0.8\";s:16:\"twentytwentyfive\";s:3:\"1.4\";s:16:\"twentytwentyfour\";s:3:\"1.4\";s:17:\"twentytwentythree\";s:3:\"1.6\";s:15:\"twentytwentytwo\";s:3:\"2.1\";}','yes');
INSERT INTO `wp_wfconfig` VALUES ('wordpressVersion',_binary '6.9.1','yes');
INSERT INTO `wp_wfconfig` VALUES ('wp_home_url',_binary 'http://porfolio.local','yes');
INSERT INTO `wp_wfconfig` VALUES ('wp_site_url',_binary 'http://porfolio.local','yes');
/*!40000 ALTER TABLE `wp_wfconfig` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfcrawlers`
--

DROP TABLE IF EXISTS `wp_wfcrawlers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfcrawlers` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `patternSig` binary(16) NOT NULL,
  `status` char(8) NOT NULL,
  `lastUpdate` int unsigned NOT NULL,
  `PTR` varchar(255) DEFAULT '',
  PRIMARY KEY (`IP`,`patternSig`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfcrawlers`
--

LOCK TABLES `wp_wfcrawlers` WRITE;
/*!40000 ALTER TABLE `wp_wfcrawlers` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfcrawlers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wffilechanges`
--

DROP TABLE IF EXISTS `wp_wffilechanges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wffilechanges` (
  `filenameHash` char(64) NOT NULL,
  `file` varchar(1000) NOT NULL,
  `md5` char(32) NOT NULL,
  PRIMARY KEY (`filenameHash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wffilechanges`
--

LOCK TABLES `wp_wffilechanges` WRITE;
/*!40000 ALTER TABLE `wp_wffilechanges` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wffilechanges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wffilemods`
--

DROP TABLE IF EXISTS `wp_wffilemods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wffilemods` (
  `filenameMD5` binary(16) NOT NULL,
  `filename` varchar(1000) NOT NULL,
  `real_path` text NOT NULL,
  `knownFile` tinyint unsigned NOT NULL,
  `oldMD5` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `newMD5` binary(16) NOT NULL,
  `SHAC` binary(32) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `stoppedOnSignature` varchar(255) NOT NULL DEFAULT '',
  `stoppedOnPosition` int unsigned NOT NULL DEFAULT '0',
  `isSafeFile` varchar(1) NOT NULL DEFAULT '?',
  PRIMARY KEY (`filenameMD5`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wffilemods`
--

LOCK TABLES `wp_wffilemods` WRITE;
/*!40000 ALTER TABLE `wp_wffilemods` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wffilemods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfhits`
--

DROP TABLE IF EXISTS `wp_wfhits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfhits` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `attackLogTime` double(17,6) unsigned NOT NULL,
  `ctime` double(17,6) unsigned NOT NULL,
  `IP` binary(16) DEFAULT NULL,
  `jsRun` tinyint DEFAULT '0',
  `statusCode` int NOT NULL DEFAULT '200',
  `isGoogle` tinyint NOT NULL,
  `userID` int unsigned NOT NULL,
  `newVisit` tinyint unsigned NOT NULL,
  `URL` text,
  `referer` text,
  `UA` text,
  `action` varchar(64) NOT NULL DEFAULT '',
  `actionDescription` text,
  `actionData` text,
  PRIMARY KEY (`id`),
  KEY `k1` (`ctime`),
  KEY `k2` (`IP`,`ctime`),
  KEY `attackLogTime` (`attackLogTime`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfhits`
--

LOCK TABLES `wp_wfhits` WRITE;
/*!40000 ALTER TABLE `wp_wfhits` DISABLE KEYS */;
INSERT INTO `wp_wfhits` VALUES (1,0.000000,1770370145.810845,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0',0,302,0,1,0,'http://porfolio.local/wp-login.php','http://porfolio.local/wp-login.php?redirect_to=http%3A%2F%2Fporfolio.local%2Fwp-admin%2F&reauth=1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 OPR/126.0.0.0 (Edition std-2)','loginOK',NULL,NULL);
INSERT INTO `wp_wfhits` VALUES (2,0.000000,1771926524.692741,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0',0,302,0,1,0,'http://porfolio.local/wp-login.php','http://porfolio.local/wp-login.php?redirect_to=http%3A%2F%2Fporfolio.local%2Fwp-admin%2F&reauth=1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0 (Edition std-2)','loginOK',NULL,NULL);
INSERT INTO `wp_wfhits` VALUES (3,0.000000,1772117733.613478,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0',0,302,0,1,0,'http://porfolio.local/wp-login.php','http://porfolio.local/wp-login.php?redirect_to=http%3A%2F%2Fporfolio.local%2Fwp-admin%2F&reauth=1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0 (Edition std-2)','loginOK',NULL,NULL);
/*!40000 ALTER TABLE `wp_wfhits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfhoover`
--

DROP TABLE IF EXISTS `wp_wfhoover`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfhoover` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `owner` text,
  `host` text,
  `path` text,
  `hostKey` varbinary(124) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `k2` (`hostKey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfhoover`
--

LOCK TABLES `wp_wfhoover` WRITE;
/*!40000 ALTER TABLE `wp_wfhoover` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfhoover` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfissues`
--

DROP TABLE IF EXISTS `wp_wfissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfissues` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `time` int unsigned NOT NULL,
  `lastUpdated` int unsigned NOT NULL,
  `status` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `severity` tinyint unsigned NOT NULL,
  `ignoreP` char(32) NOT NULL,
  `ignoreC` char(32) NOT NULL,
  `shortMsg` varchar(255) NOT NULL,
  `longMsg` text,
  `data` text,
  PRIMARY KEY (`id`),
  KEY `lastUpdated` (`lastUpdated`),
  KEY `status` (`status`),
  KEY `ignoreP` (`ignoreP`),
  KEY `ignoreC` (`ignoreC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfissues`
--

LOCK TABLES `wp_wfissues` WRITE;
/*!40000 ALTER TABLE `wp_wfissues` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfissues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfknownfilelist`
--

DROP TABLE IF EXISTS `wp_wfknownfilelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfknownfilelist` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `path` text NOT NULL,
  `wordpress_path` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfknownfilelist`
--

LOCK TABLES `wp_wfknownfilelist` WRITE;
/*!40000 ALTER TABLE `wp_wfknownfilelist` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfknownfilelist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wflivetraffichuman`
--

DROP TABLE IF EXISTS `wp_wflivetraffichuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wflivetraffichuman` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `identifier` binary(32) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `expiration` int unsigned NOT NULL,
  PRIMARY KEY (`IP`,`identifier`),
  KEY `expiration` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wflivetraffichuman`
--

LOCK TABLES `wp_wflivetraffichuman` WRITE;
/*!40000 ALTER TABLE `wp_wflivetraffichuman` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wflivetraffichuman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wflocs`
--

DROP TABLE IF EXISTS `wp_wflocs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wflocs` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `ctime` int unsigned NOT NULL,
  `failed` tinyint unsigned NOT NULL,
  `city` varchar(255) DEFAULT '',
  `region` varchar(255) DEFAULT '',
  `countryName` varchar(255) DEFAULT '',
  `countryCode` char(2) DEFAULT '',
  `lat` float(10,7) DEFAULT '0.0000000',
  `lon` float(10,7) DEFAULT '0.0000000',
  PRIMARY KEY (`IP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wflocs`
--

LOCK TABLES `wp_wflocs` WRITE;
/*!40000 ALTER TABLE `wp_wflocs` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wflocs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wflogins`
--

DROP TABLE IF EXISTS `wp_wflogins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wflogins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `hitID` int DEFAULT NULL,
  `ctime` double(17,6) unsigned NOT NULL,
  `fail` tinyint unsigned NOT NULL,
  `action` varchar(40) NOT NULL,
  `username` varchar(255) NOT NULL,
  `userID` int unsigned NOT NULL,
  `IP` binary(16) DEFAULT NULL,
  `UA` text,
  PRIMARY KEY (`id`),
  KEY `k1` (`IP`,`fail`),
  KEY `hitID` (`hitID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wflogins`
--

LOCK TABLES `wp_wflogins` WRITE;
/*!40000 ALTER TABLE `wp_wflogins` DISABLE KEYS */;
INSERT INTO `wp_wflogins` VALUES (1,1,1770370146.154740,0,'loginOK','Moi',1,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 OPR/126.0.0.0 (Edition std-2)');
INSERT INTO `wp_wflogins` VALUES (2,2,1771926524.970303,0,'loginOK','Moi',1,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0 (Edition std-2)');
INSERT INTO `wp_wflogins` VALUES (3,3,1772117733.943094,0,'loginOK','Moi',1,_binary '\0\0\0\0\0\0\0\0\0\0��\0\0','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 OPR/127.0.0.0 (Edition std-2)');
/*!40000 ALTER TABLE `wp_wflogins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfls_2fa_secrets`
--

DROP TABLE IF EXISTS `wp_wfls_2fa_secrets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfls_2fa_secrets` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `secret` tinyblob NOT NULL,
  `recovery` blob NOT NULL,
  `ctime` int unsigned NOT NULL,
  `vtime` int unsigned NOT NULL,
  `mode` enum('authenticator') NOT NULL DEFAULT 'authenticator',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfls_2fa_secrets`
--

LOCK TABLES `wp_wfls_2fa_secrets` WRITE;
/*!40000 ALTER TABLE `wp_wfls_2fa_secrets` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfls_2fa_secrets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfls_role_counts`
--

DROP TABLE IF EXISTS `wp_wfls_role_counts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfls_role_counts` (
  `serialized_roles` varbinary(255) NOT NULL,
  `two_factor_inactive` tinyint(1) NOT NULL,
  `user_count` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`serialized_roles`,`two_factor_inactive`)
) ENGINE=MEMORY DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfls_role_counts`
--

LOCK TABLES `wp_wfls_role_counts` WRITE;
/*!40000 ALTER TABLE `wp_wfls_role_counts` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfls_role_counts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfls_settings`
--

DROP TABLE IF EXISTS `wp_wfls_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfls_settings` (
  `name` varchar(191) NOT NULL DEFAULT '',
  `value` longblob,
  `autoload` enum('no','yes') NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfls_settings`
--

LOCK TABLES `wp_wfls_settings` WRITE;
/*!40000 ALTER TABLE `wp_wfls_settings` DISABLE KEYS */;
INSERT INTO `wp_wfls_settings` VALUES ('2fa-user-grace-period',_binary '10','yes');
INSERT INTO `wp_wfls_settings` VALUES ('allow-disabling-ntp',_binary '1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('allow-xml-rpc',_binary '1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('captcha-stats',_binary '{\"counts\":[0,0,0,0,0,0,0,0,0,0,0],\"avg\":0}','yes');
INSERT INTO `wp_wfls_settings` VALUES ('delete-deactivation',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('disable-temporary-tables',_binary '0','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-auth-captcha',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-login-history-columns',_binary '1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-shortcode',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-woocommerce-account-integration',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('enable-woocommerce-integration',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('global-notices',_binary '[]','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ip-source',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ip-trusted-proxies',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('last-secret-refresh',_binary '1770209194','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ntp-failure-count',_binary '0','yes');
INSERT INTO `wp_wfls_settings` VALUES ('ntp-offset',_binary '-0.60802817344666','yes');
INSERT INTO `wp_wfls_settings` VALUES ('recaptcha-threshold',_binary '0.5','yes');
INSERT INTO `wp_wfls_settings` VALUES ('remember-device',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('remember-device-duration',_binary '2592000','yes');
INSERT INTO `wp_wfls_settings` VALUES ('require-2fa-grace-period-enabled',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('require-2fa.administrator',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('schema-version',_binary '2','yes');
INSERT INTO `wp_wfls_settings` VALUES ('shared-hash-secret',_binary '46c86e3d4d581f3280145b13e556abed63739a194bdd4f0a70d8bf65c0008e3e','yes');
INSERT INTO `wp_wfls_settings` VALUES ('shared-symmetric-secret',_binary '48d83982ac9dfd0cee65e8d2b6e426af126a9f1ca23e6a2f38f84fd7f317eb1c','yes');
INSERT INTO `wp_wfls_settings` VALUES ('stack-ui-columns',_binary '1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('use-ntp',_binary '1','yes');
INSERT INTO `wp_wfls_settings` VALUES ('user-count-query-state',_binary '0','yes');
INSERT INTO `wp_wfls_settings` VALUES ('whitelisted',_binary '','yes');
INSERT INTO `wp_wfls_settings` VALUES ('xmlrpc-enabled',_binary '1','yes');
/*!40000 ALTER TABLE `wp_wfls_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfnotifications`
--

DROP TABLE IF EXISTS `wp_wfnotifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfnotifications` (
  `id` varchar(32) NOT NULL DEFAULT '',
  `new` tinyint unsigned NOT NULL DEFAULT '1',
  `category` varchar(255) NOT NULL,
  `priority` int NOT NULL DEFAULT '1000',
  `ctime` int unsigned NOT NULL,
  `html` text NOT NULL,
  `links` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfnotifications`
--

LOCK TABLES `wp_wfnotifications` WRITE;
/*!40000 ALTER TABLE `wp_wfnotifications` DISABLE KEYS */;
INSERT INTO `wp_wfnotifications` VALUES ('site-AEAAAAA',0,'wfplugin_updates',502,1770370216,'<a href=\"http://porfolio.local/wp-admin/update-core.php\">An update is available for 1 plugin</a>','[]');
INSERT INTO `wp_wfnotifications` VALUES ('site-AIAAAAA',0,'wfplugin_updates',502,1772118216,'<a href=\"http://porfolio.local/wp-admin/update-core.php\">An update is available for 1 plugin</a>','[]');
/*!40000 ALTER TABLE `wp_wfnotifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfpendingissues`
--

DROP TABLE IF EXISTS `wp_wfpendingissues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfpendingissues` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `time` int unsigned NOT NULL,
  `lastUpdated` int unsigned NOT NULL,
  `status` varchar(10) NOT NULL,
  `type` varchar(20) NOT NULL,
  `severity` tinyint unsigned NOT NULL,
  `ignoreP` char(32) NOT NULL,
  `ignoreC` char(32) NOT NULL,
  `shortMsg` varchar(255) NOT NULL,
  `longMsg` text,
  `data` text,
  PRIMARY KEY (`id`),
  KEY `lastUpdated` (`lastUpdated`),
  KEY `status` (`status`),
  KEY `ignoreP` (`ignoreP`),
  KEY `ignoreC` (`ignoreC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfpendingissues`
--

LOCK TABLES `wp_wfpendingissues` WRITE;
/*!40000 ALTER TABLE `wp_wfpendingissues` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfpendingissues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfreversecache`
--

DROP TABLE IF EXISTS `wp_wfreversecache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfreversecache` (
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `host` varchar(255) NOT NULL,
  `lastUpdate` int unsigned NOT NULL,
  PRIMARY KEY (`IP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfreversecache`
--

LOCK TABLES `wp_wfreversecache` WRITE;
/*!40000 ALTER TABLE `wp_wfreversecache` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfreversecache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfsecurityevents`
--

DROP TABLE IF EXISTS `wp_wfsecurityevents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfsecurityevents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL DEFAULT '',
  `data` text NOT NULL,
  `event_time` double(14,4) NOT NULL,
  `state` enum('new','sending','sent') NOT NULL DEFAULT 'new',
  `state_timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfsecurityevents`
--

LOCK TABLES `wp_wfsecurityevents` WRITE;
/*!40000 ALTER TABLE `wp_wfsecurityevents` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfsecurityevents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfsnipcache`
--

DROP TABLE IF EXISTS `wp_wfsnipcache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfsnipcache` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `IP` varchar(45) NOT NULL DEFAULT '',
  `expiration` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `body` varchar(255) NOT NULL DEFAULT '',
  `count` int unsigned NOT NULL DEFAULT '0',
  `type` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `expiration` (`expiration`),
  KEY `IP` (`IP`),
  KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfsnipcache`
--

LOCK TABLES `wp_wfsnipcache` WRITE;
/*!40000 ALTER TABLE `wp_wfsnipcache` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfsnipcache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfstatus`
--

DROP TABLE IF EXISTS `wp_wfstatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfstatus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ctime` double(17,6) unsigned NOT NULL,
  `level` tinyint unsigned NOT NULL,
  `type` char(5) NOT NULL,
  `msg` varchar(1000) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `k1` (`ctime`),
  KEY `k2` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfstatus`
--

LOCK TABLES `wp_wfstatus` WRITE;
/*!40000 ALTER TABLE `wp_wfstatus` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfstatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wftrafficrates`
--

DROP TABLE IF EXISTS `wp_wftrafficrates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wftrafficrates` (
  `eMin` int unsigned NOT NULL,
  `IP` binary(16) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `hitType` enum('hit','404') NOT NULL DEFAULT 'hit',
  `hits` int unsigned NOT NULL,
  PRIMARY KEY (`eMin`,`IP`,`hitType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wftrafficrates`
--

LOCK TABLES `wp_wftrafficrates` WRITE;
/*!40000 ALTER TABLE `wp_wftrafficrates` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wftrafficrates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wfwaffailures`
--

DROP TABLE IF EXISTS `wp_wfwaffailures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wfwaffailures` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `throwable` text NOT NULL,
  `rule_id` int unsigned DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wfwaffailures`
--

LOCK TABLES `wp_wfwaffailures` WRITE;
/*!40000 ALTER TABLE `wp_wfwaffailures` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wfwaffailures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wpforms_logs`
--

DROP TABLE IF EXISTS `wp_wpforms_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wpforms_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `types` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `create_at` datetime NOT NULL,
  `form_id` bigint DEFAULT NULL,
  `entry_id` bigint DEFAULT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wpforms_logs`
--

LOCK TABLES `wp_wpforms_logs` WRITE;
/*!40000 ALTER TABLE `wp_wpforms_logs` DISABLE KEYS */;
INSERT INTO `wp_wpforms_logs` VALUES (1,'Migration','Migration of WPForms to 1.9.9.3 is fully completed.','log','2026-02-26 15:03:23',0,0,0);
INSERT INTO `wp_wpforms_logs` VALUES (2,'Migration','Migration of WPForms to 1.9.9.3 is fully completed.','log','2026-02-26 15:03:23',0,0,1);
/*!40000 ALTER TABLE `wp_wpforms_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wpforms_payment_meta`
--

DROP TABLE IF EXISTS `wp_wpforms_payment_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wpforms_payment_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_id` bigint NOT NULL,
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  PRIMARY KEY (`id`),
  KEY `payment_id` (`payment_id`),
  KEY `meta_key` (`meta_key`(191)),
  KEY `meta_value` (`meta_value`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wpforms_payment_meta`
--

LOCK TABLES `wp_wpforms_payment_meta` WRITE;
/*!40000 ALTER TABLE `wp_wpforms_payment_meta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wpforms_payment_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wpforms_payments`
--

DROP TABLE IF EXISTS `wp_wpforms_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wpforms_payments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `form_id` bigint NOT NULL,
  `status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subtotal_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `discount_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `total_amount` decimal(26,8) NOT NULL DEFAULT '0.00000000',
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `entry_id` bigint NOT NULL DEFAULT '0',
  `gateway` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `type` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `mode` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `transaction_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `customer_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subscription_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `subscription_status` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `date_created_gmt` datetime NOT NULL,
  `date_updated_gmt` datetime NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `form_id` (`form_id`),
  KEY `status` (`status`(8)),
  KEY `total_amount` (`total_amount`),
  KEY `type` (`type`(8)),
  KEY `transaction_id` (`transaction_id`(32)),
  KEY `customer_id` (`customer_id`(32)),
  KEY `subscription_id` (`subscription_id`(32)),
  KEY `subscription_status` (`subscription_status`(8)),
  KEY `title` (`title`(64))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wpforms_payments`
--

LOCK TABLES `wp_wpforms_payments` WRITE;
/*!40000 ALTER TABLE `wp_wpforms_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_wpforms_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_wpforms_tasks_meta`
--

DROP TABLE IF EXISTS `wp_wpforms_tasks_meta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_wpforms_tasks_meta` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_wpforms_tasks_meta`
--

LOCK TABLES `wp_wpforms_tasks_meta` WRITE;
/*!40000 ALTER TABLE `wp_wpforms_tasks_meta` DISABLE KEYS */;
INSERT INTO `wp_wpforms_tasks_meta` VALUES (1,'wpforms_process_forms_locator_scan','W10=','2026-02-04 10:43:15');
INSERT INTO `wp_wpforms_tasks_meta` VALUES (2,'wpforms_process_purge_spam','W10=','2026-02-04 10:43:15');
INSERT INTO `wp_wpforms_tasks_meta` VALUES (3,'wpforms_admin_addons_cache_update','W10=','2026-02-04 10:43:19');
INSERT INTO `wp_wpforms_tasks_meta` VALUES (4,'wpforms_admin_builder_templates_cache_update','W10=','2026-02-04 10:43:19');
INSERT INTO `wp_wpforms_tasks_meta` VALUES (5,'wpforms_builder_help_cache_update','W10=','2026-02-04 10:43:37');
/*!40000 ALTER TABLE `wp_wpforms_tasks_meta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_yoast_indexable`
--

DROP TABLE IF EXISTS `wp_yoast_indexable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_indexable` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `permalink` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `permalink_hash` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `object_id` bigint DEFAULT NULL,
  `object_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `object_sub_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `author_id` bigint DEFAULT NULL,
  `post_parent` bigint DEFAULT NULL,
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `breadcrumb_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `post_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `is_public` tinyint(1) DEFAULT NULL,
  `is_protected` tinyint(1) DEFAULT '0',
  `has_public_posts` tinyint(1) DEFAULT NULL,
  `number_of_pages` int unsigned DEFAULT NULL,
  `canonical` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `primary_focus_keyword` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `primary_focus_keyword_score` int DEFAULT NULL,
  `readability_score` int DEFAULT NULL,
  `is_cornerstone` tinyint(1) DEFAULT '0',
  `is_robots_noindex` tinyint(1) DEFAULT '0',
  `is_robots_nofollow` tinyint(1) DEFAULT '0',
  `is_robots_noarchive` tinyint(1) DEFAULT '0',
  `is_robots_noimageindex` tinyint(1) DEFAULT '0',
  `is_robots_nosnippet` tinyint(1) DEFAULT '0',
  `twitter_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `twitter_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `twitter_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `twitter_image_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `twitter_image_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `open_graph_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `open_graph_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `open_graph_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `open_graph_image_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `open_graph_image_source` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `open_graph_image_meta` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `link_count` int DEFAULT NULL,
  `incoming_link_count` int DEFAULT NULL,
  `prominent_words_version` int unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `blog_id` bigint NOT NULL DEFAULT '1',
  `language` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `region` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `schema_page_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `schema_article_type` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `has_ancestors` tinyint(1) DEFAULT '0',
  `estimated_reading_time_minutes` int DEFAULT NULL,
  `version` int DEFAULT '1',
  `object_last_modified` datetime DEFAULT NULL,
  `object_published_at` datetime DEFAULT NULL,
  `inclusive_language_score` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `object_type_and_sub_type` (`object_type`,`object_sub_type`),
  KEY `object_id_and_type` (`object_id`,`object_type`),
  KEY `permalink_hash_and_object_type` (`permalink_hash`,`object_type`),
  KEY `subpages` (`post_parent`,`object_type`,`post_status`,`object_id`),
  KEY `prominent_words` (`prominent_words_version`,`object_type`,`object_sub_type`,`post_status`),
  KEY `published_sitemap_index` (`object_published_at`,`is_robots_noindex`,`object_type`,`object_sub_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_yoast_indexable`
--

LOCK TABLES `wp_yoast_indexable` WRITE;
/*!40000 ALTER TABLE `wp_yoast_indexable` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_yoast_indexable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_yoast_indexable_hierarchy`
--

DROP TABLE IF EXISTS `wp_yoast_indexable_hierarchy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_indexable_hierarchy` (
  `indexable_id` int unsigned NOT NULL,
  `ancestor_id` int unsigned NOT NULL,
  `depth` int unsigned DEFAULT NULL,
  `blog_id` bigint NOT NULL DEFAULT '1',
  PRIMARY KEY (`indexable_id`,`ancestor_id`),
  KEY `indexable_id` (`indexable_id`),
  KEY `ancestor_id` (`ancestor_id`),
  KEY `depth` (`depth`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_yoast_indexable_hierarchy`
--

LOCK TABLES `wp_yoast_indexable_hierarchy` WRITE;
/*!40000 ALTER TABLE `wp_yoast_indexable_hierarchy` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_yoast_indexable_hierarchy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_yoast_migrations`
--

DROP TABLE IF EXISTS `wp_yoast_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `version` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wp_yoast_migrations_version` (`version`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_yoast_migrations`
--

LOCK TABLES `wp_yoast_migrations` WRITE;
/*!40000 ALTER TABLE `wp_yoast_migrations` DISABLE KEYS */;
INSERT INTO `wp_yoast_migrations` VALUES (1,'20171228151840');
INSERT INTO `wp_yoast_migrations` VALUES (2,'20171228151841');
INSERT INTO `wp_yoast_migrations` VALUES (3,'20190529075038');
INSERT INTO `wp_yoast_migrations` VALUES (4,'20191011111109');
INSERT INTO `wp_yoast_migrations` VALUES (5,'20200408101900');
INSERT INTO `wp_yoast_migrations` VALUES (6,'20200420073606');
INSERT INTO `wp_yoast_migrations` VALUES (7,'20200428123747');
INSERT INTO `wp_yoast_migrations` VALUES (8,'20200428194858');
INSERT INTO `wp_yoast_migrations` VALUES (9,'20200429105310');
INSERT INTO `wp_yoast_migrations` VALUES (10,'20200430075614');
INSERT INTO `wp_yoast_migrations` VALUES (11,'20200430150130');
INSERT INTO `wp_yoast_migrations` VALUES (12,'20200507054848');
INSERT INTO `wp_yoast_migrations` VALUES (13,'20200513133401');
INSERT INTO `wp_yoast_migrations` VALUES (14,'20200609154515');
INSERT INTO `wp_yoast_migrations` VALUES (15,'20200616130143');
INSERT INTO `wp_yoast_migrations` VALUES (16,'20200617122511');
INSERT INTO `wp_yoast_migrations` VALUES (17,'20200702141921');
INSERT INTO `wp_yoast_migrations` VALUES (18,'20200728095334');
INSERT INTO `wp_yoast_migrations` VALUES (19,'20201202144329');
INSERT INTO `wp_yoast_migrations` VALUES (20,'20201216124002');
INSERT INTO `wp_yoast_migrations` VALUES (21,'20201216141134');
INSERT INTO `wp_yoast_migrations` VALUES (22,'20210817092415');
INSERT INTO `wp_yoast_migrations` VALUES (23,'20211020091404');
INSERT INTO `wp_yoast_migrations` VALUES (24,'20230417083836');
INSERT INTO `wp_yoast_migrations` VALUES (25,'20260105111111');
/*!40000 ALTER TABLE `wp_yoast_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_yoast_primary_term`
--

DROP TABLE IF EXISTS `wp_yoast_primary_term`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_primary_term` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint DEFAULT NULL,
  `term_id` bigint DEFAULT NULL,
  `taxonomy` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `blog_id` bigint NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `post_taxonomy` (`post_id`,`taxonomy`),
  KEY `post_term` (`post_id`,`term_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_yoast_primary_term`
--

LOCK TABLES `wp_yoast_primary_term` WRITE;
/*!40000 ALTER TABLE `wp_yoast_primary_term` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_yoast_primary_term` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wp_yoast_seo_links`
--

DROP TABLE IF EXISTS `wp_yoast_seo_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_yoast_seo_links` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(255) DEFAULT NULL,
  `post_id` bigint unsigned DEFAULT NULL,
  `target_post_id` bigint unsigned DEFAULT NULL,
  `type` varchar(8) DEFAULT NULL,
  `indexable_id` int unsigned DEFAULT NULL,
  `target_indexable_id` int unsigned DEFAULT NULL,
  `height` int unsigned DEFAULT NULL,
  `width` int unsigned DEFAULT NULL,
  `size` int unsigned DEFAULT NULL,
  `language` varchar(32) DEFAULT NULL,
  `region` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `link_direction` (`post_id`,`type`),
  KEY `indexable_link_direction` (`indexable_id`,`type`),
  KEY `url_index` (`url`),
  KEY `target_indexable_id_index` (`target_indexable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_yoast_seo_links`
--

LOCK TABLES `wp_yoast_seo_links` WRITE;
/*!40000 ALTER TABLE `wp_yoast_seo_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_yoast_seo_links` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-28 11:55:35
