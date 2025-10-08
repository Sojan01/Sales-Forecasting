/*
SQLyog Community v13.0.1 (64 bit)
MySQL - 8.0.33 : Database - localshop
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`localshop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `localshop`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group` */

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add category_table',7,'add_category_table'),
(26,'Can change category_table',7,'change_category_table'),
(27,'Can delete category_table',7,'delete_category_table'),
(28,'Can view category_table',7,'view_category_table'),
(29,'Can add complaint_table',8,'add_complaint_table'),
(30,'Can change complaint_table',8,'change_complaint_table'),
(31,'Can delete complaint_table',8,'delete_complaint_table'),
(32,'Can view complaint_table',8,'view_complaint_table'),
(33,'Can add deliveryaddress_table',9,'add_deliveryaddress_table'),
(34,'Can change deliveryaddress_table',9,'change_deliveryaddress_table'),
(35,'Can delete deliveryaddress_table',9,'delete_deliveryaddress_table'),
(36,'Can view deliveryaddress_table',9,'view_deliveryaddress_table'),
(37,'Can add login_table',10,'add_login_table'),
(38,'Can change login_table',10,'change_login_table'),
(39,'Can delete login_table',10,'delete_login_table'),
(40,'Can view login_table',10,'view_login_table'),
(41,'Can add user_table',11,'add_user_table'),
(42,'Can change user_table',11,'change_user_table'),
(43,'Can delete user_table',11,'delete_user_table'),
(44,'Can view user_table',11,'view_user_table'),
(45,'Can add shop_table',12,'add_shop_table'),
(46,'Can change shop_table',12,'change_shop_table'),
(47,'Can delete shop_table',12,'delete_shop_table'),
(48,'Can view shop_table',12,'view_shop_table'),
(49,'Can add service_executive_table',13,'add_service_executive_table'),
(50,'Can change service_executive_table',13,'change_service_executive_table'),
(51,'Can delete service_executive_table',13,'delete_service_executive_table'),
(52,'Can view service_executive_table',13,'view_service_executive_table'),
(53,'Can add rating_table',14,'add_rating_table'),
(54,'Can change rating_table',14,'change_rating_table'),
(55,'Can delete rating_table',14,'delete_rating_table'),
(56,'Can view rating_table',14,'view_rating_table'),
(57,'Can add product_details_table',15,'add_product_details_table'),
(58,'Can change product_details_table',15,'change_product_details_table'),
(59,'Can delete product_details_table',15,'delete_product_details_table'),
(60,'Can view product_details_table',15,'view_product_details_table'),
(61,'Can add payment_table',16,'add_payment_table'),
(62,'Can change payment_table',16,'change_payment_table'),
(63,'Can delete payment_table',16,'delete_payment_table'),
(64,'Can view payment_table',16,'view_payment_table'),
(65,'Can add order_table',17,'add_order_table'),
(66,'Can change order_table',17,'change_order_table'),
(67,'Can delete order_table',17,'delete_order_table'),
(68,'Can view order_table',17,'view_order_table'),
(69,'Can add order_item_table',18,'add_order_item_table'),
(70,'Can change order_item_table',18,'change_order_item_table'),
(71,'Can delete order_item_table',18,'delete_order_item_table'),
(72,'Can view order_item_table',18,'view_order_item_table'),
(73,'Can add offer_table',19,'add_offer_table'),
(74,'Can change offer_table',19,'change_offer_table'),
(75,'Can delete offer_table',19,'delete_offer_table'),
(76,'Can view offer_table',19,'view_offer_table'),
(77,'Can add location_table',20,'add_location_table'),
(78,'Can change location_table',20,'change_location_table'),
(79,'Can delete location_table',20,'delete_location_table'),
(80,'Can view location_table',20,'view_location_table'),
(81,'Can add deliveryboy_table',21,'add_deliveryboy_table'),
(82,'Can change deliveryboy_table',21,'change_deliveryboy_table'),
(83,'Can delete deliveryboy_table',21,'delete_deliveryboy_table'),
(84,'Can view deliveryboy_table',21,'view_deliveryboy_table'),
(85,'Can add chat_table',22,'add_chat_table'),
(86,'Can change chat_table',22,'change_chat_table'),
(87,'Can delete chat_table',22,'delete_chat_table'),
(88,'Can view chat_table',22,'view_chat_table'),
(89,'Can add assign_table',23,'add_assign_table'),
(90,'Can change assign_table',23,'change_assign_table'),
(91,'Can delete assign_table',23,'delete_assign_table'),
(92,'Can view assign_table',23,'view_assign_table');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user` */

insert  into `auth_user`(`id`,`password`,`last_login`,`is_superuser`,`username`,`first_name`,`last_name`,`email`,`is_staff`,`is_active`,`date_joined`) values 
(1,'pbkdf2_sha256$260000$r0l92u0qI3gneuiEynJx9n$21YzjsRQzHdMW/lI3vISa8cLgENR9tf3eTyLSH/gkY8=','2024-03-30 10:17:16.990334',1,'admin','','','admin@gmail.com',1,1,'2024-03-27 07:36:49.648065');

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_groups` */

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_admin_log` */

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(23,'localshopApp','assign_table'),
(7,'localshopApp','category_table'),
(22,'localshopApp','chat_table'),
(8,'localshopApp','complaint_table'),
(9,'localshopApp','deliveryaddress_table'),
(21,'localshopApp','deliveryboy_table'),
(20,'localshopApp','location_table'),
(10,'localshopApp','login_table'),
(19,'localshopApp','offer_table'),
(18,'localshopApp','order_item_table'),
(17,'localshopApp','order_table'),
(16,'localshopApp','payment_table'),
(15,'localshopApp','product_details_table'),
(14,'localshopApp','rating_table'),
(13,'localshopApp','service_executive_table'),
(12,'localshopApp','shop_table'),
(11,'localshopApp','user_table'),
(6,'sessions','session');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'contenttypes','0001_initial','2024-03-27 07:34:21.028552'),
(2,'auth','0001_initial','2024-03-27 07:34:21.675060'),
(3,'admin','0001_initial','2024-03-27 07:34:21.818666'),
(4,'admin','0002_logentry_remove_auto_add','2024-03-27 07:34:21.829632'),
(5,'admin','0003_logentry_add_action_flag_choices','2024-03-27 07:34:21.839596'),
(6,'contenttypes','0002_remove_content_type_name','2024-03-27 07:34:21.901986'),
(7,'auth','0002_alter_permission_name_max_length','2024-03-27 07:34:21.958478'),
(8,'auth','0003_alter_user_email_max_length','2024-03-27 07:34:21.988189'),
(9,'auth','0004_alter_user_username_opts','2024-03-27 07:34:21.998489'),
(10,'auth','0005_alter_user_last_login_null','2024-03-27 07:34:22.061002'),
(11,'auth','0006_require_contenttypes_0002','2024-03-27 07:34:22.065194'),
(12,'auth','0007_alter_validators_add_error_messages','2024-03-27 07:34:22.076518'),
(13,'auth','0008_alter_user_username_max_length','2024-03-27 07:34:22.122438'),
(14,'auth','0009_alter_user_last_name_max_length','2024-03-27 07:34:22.188030'),
(15,'auth','0010_alter_group_name_max_length','2024-03-27 07:34:22.207935'),
(16,'auth','0011_update_proxy_permissions','2024-03-27 07:34:22.218698'),
(17,'auth','0012_alter_user_first_name_max_length','2024-03-27 07:34:22.278574'),
(18,'localshopApp','0001_initial','2024-03-27 07:34:23.829598'),
(19,'localshopApp','0002_auto_20240112_1446','2024-03-27 07:34:23.944930'),
(20,'localshopApp','0003_auto_20240219_0859','2024-03-27 07:34:24.090767'),
(21,'localshopApp','0004_alter_location_table_del_boy','2024-03-27 07:34:24.173043'),
(22,'sessions','0001_initial','2024-03-27 07:34:24.217889');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('04gj1boc3hzh0bf0w4u040baa55cm8as','.eJxVjDsOwjAQBe_iGll2NvhDSc8ZrPXuCgciR4qTCnF3sJQm7cy891HzxOpmzUUl3LeS9iZr6khZdWIZ6S21C35hfS6alrqtU9Y90Ydt-rGwzPejPR0UbOW_huwCAhCgpzEYHMeBWQglemMCXIHJAQIN1lH0jpwEw5Cj-BiMQ1bfH3NXOhU:1rqT0W:JnHi9hu9f5RnIk4fgtJDCtAvGP3CO3OQ0mcO8BhuacY','2024-04-13 07:20:04.137141'),
('cuxgj8eg0ae4d2cej6cu7s7ot3tjimn3','.eJxVjDsOgzAQBe_iOrJslvhDmZ4zoPXuKiZBgDBUUe6eWKKhnZn3PmoaWXXNTQ147Hk4imxDJcqqC0tIb5mr4BfOz0XTMu_bmHRN9GmL7heW6XG2l4OMJf_XkFxAAAL01AaDbdswC6FEb0yAOzA5QKDGOorekZNgGFIUH4NxWE_XVXX2-wPsAzuh:1rpQI1:sLuCk2AGSi4kb1coYkSCrWxEbqJpfk0gqo4mfz58p5M','2024-04-10 10:13:49.452357'),
('hlk35iabz7ldz2w1rqe9rnuffotgov4b','.eJxVjDsOwjAQBe_iGllO1vhDSZ8zWOvdFQ4gW4qTCnF3iJQC2jcz76USbmtJW5clzawualCn3y0jPaTugO9Yb01Tq-syZ70r-qBdT43leT3cv4OCvXxryC4gAAF6ssGgtSOzEEr0xgQ4A5MDBBoHR9E7chIMQ47iYzAOWb0_4Ts30Q:1rqVm1:kZUfMyuxdUjLUhjU37ac5S1HNJaFFpdcCPYigHa2DQU','2024-04-13 10:17:17.006070'),
('hn0vvnyz7v4n8mp19capkdnqc8z0wpj3','.eJxVjDsOwjAQBe_iGllO1vhDSZ8zWOvdFQ4gW4qTCnF3iJQC2jcz76USbmtJW5clzawualCn3y0jPaTugO9Yb01Tq-syZ70r-qBdT43leT3cv4OCvXxryC4gAAF6ssGgtSOzEEr0xgQ4A5MDBBoHR9E7chIMQ47iYzAOWb0_4Ts30Q:1rpO4r:4uOlCFe925M4OM01SrVT7NXp0bHAvCKSBMWHwmkBoKg','2024-04-10 07:52:05.768394'),
('l9g7aw2ggz8hwg20a3rxriobrqow2yzc','.eJxVjDsOwjAQBe_iGllO1vhDSZ8zWOvdFQ4gW4qTCnF3iJQC2jcz76USbmtJW5clzawualCn3y0jPaTugO9Yb01Tq-syZ70r-qBdT43leT3cv4OCvXxryC4gAAF6ssGgtSOzEEr0xgQ4A5MDBBoHR9E7chIMQ47iYzAOWb0_4Ts30Q:1rpQtF:LlCb4ik24XyYVBGomOLQeGFNipch0r4EMpmB9gYpD_I','2024-04-10 10:52:17.495998');

/*Table structure for table `localshopapp_assign_table` */

DROP TABLE IF EXISTS `localshopapp_assign_table`;

CREATE TABLE `localshopapp_assign_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `status` varchar(60) NOT NULL,
  `DE_BOY_id` bigint NOT NULL,
  `ORDER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_assign__DE_BOY_id_12f3bd44_fk_localshop` (`DE_BOY_id`),
  KEY `localshopApp_assign__ORDER_id_d85278bb_fk_localshop` (`ORDER_id`),
  CONSTRAINT `localshopApp_assign__DE_BOY_id_12f3bd44_fk_localshop` FOREIGN KEY (`DE_BOY_id`) REFERENCES `localshopapp_deliveryboy_table` (`id`),
  CONSTRAINT `localshopApp_assign__ORDER_id_d85278bb_fk_localshop` FOREIGN KEY (`ORDER_id`) REFERENCES `localshopapp_order_table` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_assign_table` */

/*Table structure for table `localshopapp_category_table` */

DROP TABLE IF EXISTS `localshopapp_category_table`;

CREATE TABLE `localshopapp_category_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(60) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_category_table` */

insert  into `localshopapp_category_table`(`id`,`category`) values 
(6,'Vegetables'),
(7,'Fruits'),
(8,'Clothing'),
(9,'Electronics'),
(10,'Stationary');

/*Table structure for table `localshopapp_chat_table` */

DROP TABLE IF EXISTS `localshopapp_chat_table`;

CREATE TABLE `localshopapp_chat_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `massage` varchar(60) NOT NULL,
  `date` date NOT NULL,
  `fromid_id` bigint NOT NULL,
  `toid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_chat_ta_fromid_id_34400f23_fk_localshop` (`fromid_id`),
  KEY `localshopApp_chat_ta_toid_id_a7c82c4c_fk_localshop` (`toid_id`),
  CONSTRAINT `localshopApp_chat_ta_fromid_id_34400f23_fk_localshop` FOREIGN KEY (`fromid_id`) REFERENCES `localshopapp_login_table` (`id`),
  CONSTRAINT `localshopApp_chat_ta_toid_id_a7c82c4c_fk_localshop` FOREIGN KEY (`toid_id`) REFERENCES `localshopapp_login_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_chat_table` */

/*Table structure for table `localshopapp_complaint_table` */

DROP TABLE IF EXISTS `localshopapp_complaint_table`;

CREATE TABLE `localshopapp_complaint_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `complaint` varchar(60) NOT NULL,
  `date` date NOT NULL,
  `reply` varchar(60) NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_complai_USER_id_6e70e2a7_fk_localshop` (`USER_id`),
  CONSTRAINT `localshopApp_complai_USER_id_6e70e2a7_fk_localshop` FOREIGN KEY (`USER_id`) REFERENCES `localshopapp_user_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_complaint_table` */

insert  into `localshopapp_complaint_table`(`id`,`complaint`,`date`,`reply`,`USER_id`) values 
(1,'nice','2024-03-27','will take care',2),
(2,'hai','2024-03-30','okay',2);

/*Table structure for table `localshopapp_deliveryaddress_table` */

DROP TABLE IF EXISTS `localshopapp_deliveryaddress_table`;

CREATE TABLE `localshopapp_deliveryaddress_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `address` varchar(60) NOT NULL,
  `house_no` bigint NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` bigint NOT NULL,
  `orderid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_deliver_orderid_id_fb728358_fk_localshop` (`orderid_id`),
  CONSTRAINT `localshopApp_deliver_orderid_id_fb728358_fk_localshop` FOREIGN KEY (`orderid_id`) REFERENCES `localshopapp_order_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_deliveryaddress_table` */

insert  into `localshopapp_deliveryaddress_table`(`id`,`name`,`address`,`house_no`,`email`,`phone`,`orderid_id`) values 
(1,'amritha','abc',1,'amr@gmail.com',8768652154,1),
(2,'Anu','calicut',56,'anu@gmail.com',9764318523,3),
(3,'Anu','calicut',56,'anu@gmail.com',9764318523,3),
(4,'Anu','calicut',56,'anu@gmail.com',9764318523,3),
(5,'Anu','calicut',56,'anu@gmail.com',9764318523,3),
(6,'anu','fhrkj',78,'anu@gmail.com',7575786467,4),
(7,'anu','56',56,'anu@gmail.com',7689346297,5),
(8,'anu','anu villa',56,'anu@gmail.com',9826718689,6),
(9,'ann','cgbvj',45,'ann@gmail.com',7480427805,8),
(10,'bfhfb','bdbdb',98,'hdbd@gmil.com',9877666798,9),
(11,'bfhfb','bdbdb',98,'hdbd@gmil.com',9877666798,9),
(12,'vzbszb','hdhdhd',75,'an@gmail.com',9877877766,11),
(13,'vzbszb','hdhdhd',75,'an@gmail.com',9877877766,11),
(14,'ghh','ghjki',77,'gh@gmail.com',8788776655,12);

/*Table structure for table `localshopapp_deliveryboy_table` */

DROP TABLE IF EXISTS `localshopapp_deliveryboy_table`;

CREATE TABLE `localshopapp_deliveryboy_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `age` varchar(60) NOT NULL,
  `gender` varchar(60) NOT NULL,
  `address` varchar(60) NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(60) NOT NULL,
  `loginid_id` bigint NOT NULL,
  `shopid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_deliver_loginid_id_272a3d4d_fk_localshop` (`loginid_id`),
  KEY `localshopApp_deliver_shopid_id_6fea7dc0_fk_localshop` (`shopid_id`),
  CONSTRAINT `localshopApp_deliver_loginid_id_272a3d4d_fk_localshop` FOREIGN KEY (`loginid_id`) REFERENCES `localshopapp_login_table` (`id`),
  CONSTRAINT `localshopApp_deliver_shopid_id_6fea7dc0_fk_localshop` FOREIGN KEY (`shopid_id`) REFERENCES `localshopapp_shop_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_deliveryboy_table` */

insert  into `localshopapp_deliveryboy_table`(`id`,`name`,`age`,`gender`,`address`,`phone`,`email`,`loginid_id`,`shopid_id`) values 
(2,'Harold','30','male','Harold Villa',7894356789,'harold@gmail.com',21,1),
(3,'Meenu','23','female','Meenu Nivas',8979842356,'meenu@gmail.com',22,1),
(4,'Martin','23','male','Plathara',9867896523,'martin@gmail.com',23,2),
(5,'Gokul','23','male','Kaipallil',9834526890,'gokul@gmail.com',24,2),
(6,'Arjun','25','male','Arjun Villa',9352879075,'arjun@gmail.com',25,7),
(7,'Akash','24','male','Akash Manzil',7892176853,'akash@gmail.com',26,7);

/*Table structure for table `localshopapp_location_table` */

DROP TABLE IF EXISTS `localshopapp_location_table`;

CREATE TABLE `localshopapp_location_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `del_boy_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_locatio_del_boy_id_e971027a_fk_localshop` (`del_boy_id`),
  CONSTRAINT `localshopApp_locatio_del_boy_id_e971027a_fk_localshop` FOREIGN KEY (`del_boy_id`) REFERENCES `localshopapp_deliveryboy_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_location_table` */

/*Table structure for table `localshopapp_login_table` */

DROP TABLE IF EXISTS `localshopapp_login_table`;

CREATE TABLE `localshopapp_login_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL,
  `type` varchar(70) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_login_table` */

insert  into `localshopapp_login_table`(`id`,`username`,`password`,`type`) values 
(1,'admin','123','admin'),
(2,'shop','Shop@123','shop'),
(3,'amritha','amritha','user'),
(4,'anu','anu','user'),
(5,'maria','maria','shop'),
(6,'amritha','amritha','shop'),
(7,'elcita','elcita','shop'),
(8,'m','m','deliveryboy'),
(9,'anju','anju','user'),
(11,'christy','christy','user'),
(12,'abin','abin','user'),
(13,'ann','ann','user'),
(14,'anju','anju','shop'),
(15,'francis','francis','reject'),
(16,'venu','venu','shop'),
(17,'varun','varun','service executive'),
(18,'arun','arun','service executive'),
(19,'ria','ria','service executive'),
(20,'lia','lia','service executive'),
(21,'harold','harold','deliveryboy'),
(22,'meenu','meenu','deliveryboy'),
(23,'martin','martin','deliveryboy'),
(24,'gokul','gokul','deliveryboy'),
(25,'arjun','arjun','deliveryboy'),
(26,'akash','akash','deliveryboy');

/*Table structure for table `localshopapp_offer_table` */

DROP TABLE IF EXISTS `localshopapp_offer_table`;

CREATE TABLE `localshopapp_offer_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `offer` varchar(60) NOT NULL,
  `fromdate` date NOT NULL,
  `todate` date NOT NULL,
  `productid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_offer_t_productid_id_eb42a8d8_fk_localshop` (`productid_id`),
  CONSTRAINT `localshopApp_offer_t_productid_id_eb42a8d8_fk_localshop` FOREIGN KEY (`productid_id`) REFERENCES `localshopapp_product_details_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_offer_table` */

insert  into `localshopapp_offer_table`(`id`,`offer`,`fromdate`,`todate`,`productid_id`) values 
(2,'30%','2024-02-02','2024-03-23',13),
(3,'10%','2024-05-10','2024-12-12',17);

/*Table structure for table `localshopapp_order_item_table` */

DROP TABLE IF EXISTS `localshopapp_order_item_table`;

CREATE TABLE `localshopapp_order_item_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` bigint NOT NULL,
  `status` varchar(60) NOT NULL,
  `ORDER_id` bigint NOT NULL,
  `PRODUCT_id` bigint NOT NULL,
  `offer` varchar(200) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_order_i_ORDER_id_66a96bad_fk_localshop` (`ORDER_id`),
  KEY `localshopApp_order_i_PRODUCT_id_7f8fe957_fk_localshop` (`PRODUCT_id`),
  CONSTRAINT `localshopApp_order_i_ORDER_id_66a96bad_fk_localshop` FOREIGN KEY (`ORDER_id`) REFERENCES `localshopapp_order_table` (`id`),
  CONSTRAINT `localshopApp_order_i_PRODUCT_id_7f8fe957_fk_localshop` FOREIGN KEY (`PRODUCT_id`) REFERENCES `localshopapp_product_details_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_order_item_table` */

insert  into `localshopapp_order_item_table`(`id`,`quantity`,`status`,`ORDER_id`,`PRODUCT_id`,`offer`) values 
(3,1,'order',3,15,'0'),
(4,1,'order',4,15,'0'),
(5,1,'order',5,19,'0'),
(6,2,'order',6,19,'0'),
(7,2,'order',7,17,'0'),
(8,2,'order',8,18,'0'),
(9,1,'order',9,14,'0'),
(10,1,'order',10,14,'0'),
(11,1,'order',11,14,'0'),
(12,1,'order',12,14,'0');

/*Table structure for table `localshopapp_order_table` */

DROP TABLE IF EXISTS `localshopapp_order_table`;

CREATE TABLE `localshopapp_order_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status` varchar(60) NOT NULL,
  `date` date NOT NULL,
  `total` bigint NOT NULL,
  `USER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_order_t_USER_id_1bce359b_fk_localshop` (`USER_id`),
  CONSTRAINT `localshopApp_order_t_USER_id_1bce359b_fk_localshop` FOREIGN KEY (`USER_id`) REFERENCES `localshopapp_user_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_order_table` */

insert  into `localshopapp_order_table`(`id`,`status`,`date`,`total`,`USER_id`) values 
(1,'order','2024-03-27',200,2),
(2,'order','2024-03-30',60,3),
(3,'order','2024-03-30',38,2),
(4,'order','2024-03-30',38,2),
(5,'order','2024-03-30',1200,2),
(6,'order','2024-03-30',2400,2),
(7,'cart','2024-03-30',1600,2),
(8,'order','2024-03-30',1200,6),
(9,'order','2024-03-30',45,6),
(10,'order','2024-03-30',45,6),
(11,'order','2024-03-30',45,6),
(12,'order','2024-03-30',45,6);

/*Table structure for table `localshopapp_payment_table` */

DROP TABLE IF EXISTS `localshopapp_payment_table`;

CREATE TABLE `localshopapp_payment_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` bigint NOT NULL,
  `date` date NOT NULL,
  `USER_id` bigint NOT NULL,
  `ORDER_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_payment_USER_id_63dcea3c_fk_localshop` (`USER_id`),
  KEY `localshopApp_payment_ORDER_id_0fbffb6b_fk_localshop` (`ORDER_id`),
  CONSTRAINT `localshopApp_payment_ORDER_id_0fbffb6b_fk_localshop` FOREIGN KEY (`ORDER_id`) REFERENCES `localshopapp_order_table` (`id`),
  CONSTRAINT `localshopApp_payment_USER_id_63dcea3c_fk_localshop` FOREIGN KEY (`USER_id`) REFERENCES `localshopapp_user_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_payment_table` */

insert  into `localshopapp_payment_table`(`id`,`amount`,`date`,`USER_id`,`ORDER_id`) values 
(1,200,'2024-03-27',2,1),
(2,45,'2024-03-30',6,12);

/*Table structure for table `localshopapp_product_details_table` */

DROP TABLE IF EXISTS `localshopapp_product_details_table`;

CREATE TABLE `localshopapp_product_details_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `productname` varchar(60) NOT NULL,
  `PRODUCTIMAGE` varchar(100) NOT NULL,
  `PRICE` double NOT NULL,
  `STOCK` varchar(60) NOT NULL,
  `QTY` bigint NOT NULL,
  `UNIT` varchar(60) NOT NULL,
  `CATEGORYID_id` bigint NOT NULL,
  `SHOPID_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_product_CATEGORYID_id_1ce292c8_fk_localshop` (`CATEGORYID_id`),
  KEY `localshopApp_product_SHOPID_id_ba74ce16_fk_localshop` (`SHOPID_id`),
  CONSTRAINT `localshopApp_product_CATEGORYID_id_1ce292c8_fk_localshop` FOREIGN KEY (`CATEGORYID_id`) REFERENCES `localshopapp_category_table` (`id`),
  CONSTRAINT `localshopApp_product_SHOPID_id_ba74ce16_fk_localshop` FOREIGN KEY (`SHOPID_id`) REFERENCES `localshopapp_shop_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_product_details_table` */

insert  into `localshopapp_product_details_table`(`id`,`productname`,`PRODUCTIMAGE`,`PRICE`,`STOCK`,`QTY`,`UNIT`,`CATEGORYID_id`,`SHOPID_id`) values 
(13,'Pumpkin','pumpkin_aFiqbiT.jpg',20,'60',1,'1',6,1),
(14,'Onion','onion.jpg',45,'57',1,'1',6,1),
(15,'Cabbage','cabbage.jpg',38,'46',1,'1',6,1),
(16,'Tshirt','tshirt.avif',500,'60',1,'1',8,2),
(17,'Hoodie','hoodie.jpg',800,'35',1,'1',8,2),
(18,'Frock','frock.webp',600,'28',1,'1',8,2),
(19,'Coat','coat.jpg',1200,'42',1,'1',8,2),
(20,'Pencil','pencil.png',10,'100',1,'1',10,4),
(21,'Box','box.webp',100,'200',1,'1',10,4),
(24,'Carrot','carrot_biJ9VEd.jpg',45,'30',1,'1',6,7),
(25,'Cucumber','cucumber_gF3Gmgn.jpg',35,'29',1,'1',6,7),
(26,'Potato','potato_XGb5xG4.avif',20,'25',1,'1',6,7),
(27,'Cabbage','cabbage_5CaAAdO.jpg',100,'29',1,'1',6,7);

/*Table structure for table `localshopapp_rating_table` */

DROP TABLE IF EXISTS `localshopapp_rating_table`;

CREATE TABLE `localshopapp_rating_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` double NOT NULL,
  `date` date NOT NULL,
  `shopid_id` bigint NOT NULL,
  `userid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_rating__shopid_id_3e03fb06_fk_localshop` (`shopid_id`),
  KEY `localshopApp_rating__userid_id_b7d24a32_fk_localshop` (`userid_id`),
  CONSTRAINT `localshopApp_rating__shopid_id_3e03fb06_fk_localshop` FOREIGN KEY (`shopid_id`) REFERENCES `localshopapp_shop_table` (`id`),
  CONSTRAINT `localshopApp_rating__userid_id_b7d24a32_fk_localshop` FOREIGN KEY (`userid_id`) REFERENCES `localshopapp_user_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_rating_table` */

insert  into `localshopapp_rating_table`(`id`,`rating`,`date`,`shopid_id`,`userid_id`) values 
(1,5,'2024-03-27',1,2),
(2,3,'2024-03-30',1,2);

/*Table structure for table `localshopapp_service_executive_table` */

DROP TABLE IF EXISTS `localshopapp_service_executive_table`;

CREATE TABLE `localshopapp_service_executive_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `age` varchar(60) NOT NULL,
  `gender` varchar(60) NOT NULL,
  `address` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` bigint NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_service_LOGIN_id_2fba6648_fk_localshop` (`LOGIN_id`),
  CONSTRAINT `localshopApp_service_LOGIN_id_2fba6648_fk_localshop` FOREIGN KEY (`LOGIN_id`) REFERENCES `localshopapp_login_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_service_executive_table` */

insert  into `localshopapp_service_executive_table`(`id`,`name`,`age`,`gender`,`address`,`email`,`phone`,`LOGIN_id`) values 
(2,'Varun','28','male','Varun Villa','varun@gmail.com',9847839289,17),
(3,'Arun','45','male','Arun NIvas','arun@gmail.com',8978456372,18),
(4,'Ria','43','female','Ria Villa','ria@gmail.com',7898657897,19),
(5,'Lia','34','female','Lia Nivas','lia@gmail.com',6798657890,20);

/*Table structure for table `localshopapp_shop_table` */

DROP TABLE IF EXISTS `localshopapp_shop_table`;

CREATE TABLE `localshopapp_shop_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `shopname` varchar(60) NOT NULL,
  `place` varchar(60) NOT NULL,
  `ownername` varchar(80) NOT NULL,
  `phone` bigint NOT NULL,
  `email` varchar(60) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_shop_ta_LOGIN_id_8a6acf15_fk_localshop` (`LOGIN_id`),
  CONSTRAINT `localshopApp_shop_ta_LOGIN_id_8a6acf15_fk_localshop` FOREIGN KEY (`LOGIN_id`) REFERENCES `localshopapp_login_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_shop_table` */

insert  into `localshopapp_shop_table`(`id`,`shopname`,`place`,`ownername`,`phone`,`email`,`latitude`,`longitude`,`LOGIN_id`) values 
(1,'Shop','Calicut','run',9876543212,'shop@gmail.com',75.98,11.267,2),
(2,'marias','kannur','maria',9809876534,'maria@gmail.com',56,87,5),
(3,'amru','kannur','amritha',9807757633,'ammu@gmail.com',34,56,6),
(4,'elcitas','kasaragod','elcita',7689765643,'el@gmail.com',67,65,7),
(5,'Anjus','Panamkutty','Anju',9961358802,'anju@gmail.com',57,34,14),
(6,'Frutopia','Kannur','Francis',9874645586,'francis@gmail.com',67,87,15),
(7,'Veggopia','Thrissur','Venu',9768435623,'venu@gmail.com',98,67,16);

/*Table structure for table `localshopapp_user_table` */

DROP TABLE IF EXISTS `localshopapp_user_table`;

CREATE TABLE `localshopapp_user_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(60) NOT NULL,
  `age` bigint NOT NULL,
  `gender` varchar(60) NOT NULL,
  `address` varchar(60) NOT NULL,
  `email` varchar(60) NOT NULL,
  `phone` bigint NOT NULL,
  `LOGIN_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `localshopApp_user_ta_LOGIN_id_b69f0090_fk_localshop` (`LOGIN_id`),
  CONSTRAINT `localshopApp_user_ta_LOGIN_id_b69f0090_fk_localshop` FOREIGN KEY (`LOGIN_id`) REFERENCES `localshopapp_login_table` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `localshopapp_user_table` */

insert  into `localshopapp_user_table`(`id`,`first_name`,`last_name`,`age`,`gender`,`address`,`email`,`phone`,`LOGIN_id`) values 
(1,'Amritha','P',22,'Female','abc','abc@gmail.com',7356789260,3),
(2,'anu','p',22,'Female','calicut','anu@gmail.com',9764318523,4),
(3,'aa','bb',22,'Male','aaa','anj22@gmail.com',9685742356,9),
(4,'Christy','Joseph',21,'Male','Rose Villa  ','christy@gmail.com ',9638527410,11),
(5,'Abin ','Devasia',28,'Male','Abin villa','abin@gmail.com ',9365821470,12),
(6,'Ann ','Maria',22,'Female','Vazhakkatt','ann@gmail.com ',9874563210,13);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
