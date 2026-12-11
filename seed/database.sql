/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: wordpress
-- ------------------------------------------------------
-- Server version	11.8.10-MariaDB-ubu2404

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
-- Table structure for table `wp_commentmeta`
--

DROP TABLE IF EXISTS `wp_commentmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `comment_id` (`comment_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_commentmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_commentmeta` WRITE;
/*!40000 ALTER TABLE `wp_commentmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_commentmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_comments`
--

DROP TABLE IF EXISTS `wp_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `comment_post_ID` bigint(20) unsigned NOT NULL DEFAULT 0,
  `comment_author` tinytext NOT NULL,
  `comment_author_email` varchar(100) NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) NOT NULL DEFAULT '',
  `comment_type` varchar(20) NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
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

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_comments` WRITE;
/*!40000 ALTER TABLE `wp_comments` DISABLE KEYS */;
INSERT INTO `wp_comments` VALUES
(1,1,'A WordPress Commenter','wapuu@wordpress.example','https://wordpress.org/','','2023-05-02 09:03:13','2023-05-02 09:03:13','Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://en.gravatar.com/\">Gravatar</a>.',0,'post-trashed','','comment',0,0);
/*!40000 ALTER TABLE `wp_comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_links`
--

DROP TABLE IF EXISTS `wp_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_image` varchar(255) NOT NULL DEFAULT '',
  `link_target` varchar(25) NOT NULL DEFAULT '',
  `link_description` varchar(255) NOT NULL DEFAULT '',
  `link_visible` varchar(20) NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) unsigned NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) NOT NULL DEFAULT '',
  `link_notes` mediumtext NOT NULL,
  `link_rss` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_visible`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_links`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_links` WRITE;
/*!40000 ALTER TABLE `wp_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_links` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_options`
--

DROP TABLE IF EXISTS `wp_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(191) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` varchar(20) NOT NULL DEFAULT 'yes',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`),
  KEY `autoload` (`autoload`)
) ENGINE=InnoDB AUTO_INCREMENT=326 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_options`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_options` WRITE;
/*!40000 ALTER TABLE `wp_options` DISABLE KEYS */;
INSERT INTO `wp_options` VALUES
(1,'siteurl','http://localhost:8080','yes'),
(2,'home','http://localhost:8080','yes'),
(3,'blogname','Elvinci Journal','yes'),
(4,'blogdescription','Stories about home, travel and calm work','yes'),
(5,'users_can_register','0','yes'),
(6,'admin_email','admin@example.com','yes'),
(7,'start_of_week','1','yes'),
(8,'use_balanceTags','0','yes'),
(9,'use_smilies','1','yes'),
(10,'require_name_email','1','yes'),
(11,'comments_notify','1','yes'),
(12,'posts_per_rss','10','yes'),
(13,'rss_use_excerpt','0','yes'),
(14,'mailserver_url','mail.example.com','yes'),
(15,'mailserver_login','login@example.com','yes'),
(16,'mailserver_pass','password','yes'),
(17,'mailserver_port','110','yes'),
(18,'default_category','3','yes'),
(19,'default_comment_status','open','yes'),
(20,'default_ping_status','open','yes'),
(21,'default_pingback_flag','0','yes'),
(22,'posts_per_page','10','yes'),
(23,'date_format','F j, Y','yes'),
(24,'time_format','g:i a','yes'),
(25,'links_updated_date_format','F j, Y g:i a','yes'),
(26,'comment_moderation','0','yes'),
(27,'moderation_notify','1','yes'),
(28,'permalink_structure','/%postname%/','yes'),
(29,'rewrite_rules','a:98:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:12:\"robots\\.txt$\";s:18:\"index.php?robots=1\";s:13:\"favicon\\.ico$\";s:19:\"index.php?favicon=1\";s:12:\"sitemap\\.xml\";s:23:\"index.php?sitemap=index\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:9:\"random/?$\";s:18:\"index.php?random=1\";s:24:\"random/author/([^/]+)/?$\";s:42:\"index.php?author_name=$matches[1]&random=1\";s:24:\"random/category/(.+?)/?$\";s:44:\"index.php?category_name=$matches[1]&random=1\";s:21:\"random/tag/([^/]+)/?$\";s:34:\"index.php?tag=$matches[1]&random=1\";s:22:\"random/type/([^/]+)/?$\";s:42:\"index.php?post_format=$matches[1]&random=1\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=15&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}','yes'),
(30,'hack_file','0','yes'),
(31,'blog_charset','UTF-8','yes'),
(32,'moderation_keys','','no'),
(33,'active_plugins','a:3:{i:0;s:34:\"advanced-custom-fields-pro/acf.php\";i:1;s:25:\"duplicator/duplicator.php\";i:2;s:27:\"svg-support/svg-support.php\";}','yes'),
(34,'category_base','','yes'),
(35,'ping_sites','http://rpc.pingomatic.com/','yes'),
(36,'comment_max_links','2','yes'),
(37,'gmt_offset','0','yes'),
(38,'default_email_category','1','yes'),
(39,'recently_edited','','no'),
(40,'template','elvinci','yes'),
(41,'stylesheet','elvinci','yes'),
(42,'comment_registration','0','yes'),
(43,'html_type','text/html','yes'),
(44,'use_trackback','0','yes'),
(45,'default_role','subscriber','yes'),
(46,'db_version','64486','yes'),
(47,'uploads_use_yearmonth_folders','1','yes'),
(48,'upload_path','','yes'),
(49,'blog_public','0','yes'),
(50,'default_link_category','0','yes'),
(51,'show_on_front','page','yes'),
(52,'tag_base','','yes'),
(53,'show_avatars','1','yes'),
(54,'avatar_rating','G','yes'),
(55,'upload_url_path','','yes'),
(56,'thumbnail_size_w','150','yes'),
(57,'thumbnail_size_h','150','yes'),
(58,'thumbnail_crop','1','yes'),
(59,'medium_size_w','300','yes'),
(60,'medium_size_h','300','yes'),
(61,'avatar_default','mystery','yes'),
(62,'large_size_w','1024','yes'),
(63,'large_size_h','1024','yes'),
(64,'image_default_link_type','none','yes'),
(65,'image_default_size','','yes'),
(66,'image_default_align','','yes'),
(67,'close_comments_for_old_posts','0','yes'),
(68,'close_comments_days_old','14','yes'),
(69,'thread_comments','1','yes'),
(70,'thread_comments_depth','5','yes'),
(71,'page_comments','0','yes'),
(72,'comments_per_page','50','yes'),
(73,'default_comments_page','newest','yes'),
(74,'comment_order','asc','yes'),
(75,'sticky_posts','a:0:{}','yes'),
(76,'widget_categories','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(77,'widget_text','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(78,'widget_rss','a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}','yes'),
(79,'uninstall_plugins','a:0:{}','no'),
(80,'timezone_string','','yes'),
(81,'page_for_posts','0','yes'),
(82,'page_on_front','15','yes'),
(83,'default_post_format','0','yes'),
(84,'link_manager_enabled','0','yes'),
(85,'finished_splitting_shared_terms','1','yes'),
(86,'site_icon','0','yes'),
(87,'medium_large_size_w','768','yes'),
(88,'medium_large_size_h','0','yes'),
(89,'wp_page_for_privacy_policy','3','yes'),
(90,'show_comments_cookies_opt_in','1','yes'),
(91,'admin_email_lifespan','1698570193','yes'),
(92,'disallowed_keys','','no'),
(93,'comment_previously_approved','1','yes'),
(94,'auto_plugin_theme_update_emails','a:0:{}','no'),
(95,'auto_update_core_dev','enabled','yes'),
(96,'auto_update_core_minor','enabled','yes'),
(97,'auto_update_core_major','enabled','yes'),
(98,'wp_force_deactivated_plugins','a:0:{}','off'),
(99,'initial_db_version','53496','yes'),
(100,'wp_user_roles','a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}','yes'),
(101,'fresh_site','0','off'),
(102,'user_count','1','no'),
(103,'widget_block','a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}','yes'),
(104,'sidebars_widgets','a:2:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:13:\"array_version\";i:3;}','yes'),
(105,'cron','a:10:{i:1683115393;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1683147793;a:3:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1683147802;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1683190993;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1683191002;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1683191003;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1683709393;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1796907829;a:1:{s:41:\"wp_privacy_personal_data_cleanup_requests\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1796972126;a:1:{s:8:\"do_pings\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:2:{s:8:\"schedule\";b:0;s:4:\"args\";a:0:{}}}}s:7:\"version\";i:2;}','on'),
(106,'widget_pages','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(107,'widget_calendar','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(108,'widget_archives','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(109,'widget_media_audio','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(110,'widget_media_image','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(111,'widget_media_gallery','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(112,'widget_media_video','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(113,'widget_meta','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(114,'widget_search','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(117,'widget_recent-posts','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(118,'widget_recent-comments','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(119,'widget_tag_cloud','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(120,'widget_nav_menu','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(121,'widget_custom_html','a:1:{s:12:\"_multiwidget\";i:1;}','yes'),
(124,'theme_mods_twentytwentythree','a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1683018297;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}','off'),
(125,'https_detection_errors','a:1:{s:23:\"ssl_verification_failed\";a:1:{i:0;s:24:\"SSL verification failed.\";}}','off'),
(157,'finished_updating_comment_type','1','yes'),
(158,'current_theme','Elvinci test theme','yes'),
(159,'theme_mods_elvinci','a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:12:\"primary-menu\";i:2;}s:18:\"custom_css_post_id\";i:-1;}','yes'),
(160,'theme_switched','','yes'),
(161,'recovery_mode_email_last_sent','1683018297','yes'),
(164,'nav_menu_options','a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}','off'),
(168,'site_logo','0','yes'),
(184,'recently_activated','a:0:{}','off'),
(185,'acf_version','5.8.1','yes'),
(194,'wp_calendar_block_has_published_posts','1','yes'),
(266,'options_footer_excerpt','Orci varius natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Nulla mattis purus eget gravida aliquet. Suspendisse potenti. Integer sit amet blandit ante.  Suspendisse potenti. Integer...','no'),
(267,'_options_footer_excerpt','field_6451307996de5','no'),
(268,'options_socials','3','no'),
(269,'_options_socials','field_6452310ae4e0f','no'),
(276,'bodhi_svgs_plugin_version','2.5.5','yes'),
(277,'bodhi_svgs_settings','a:4:{s:22:\"sanitize_svg_front_end\";s:2:\"on\";s:8:\"restrict\";a:1:{i:0;s:13:\"administrator\";}s:12:\"sanitize_svg\";s:2:\"on\";s:24:\"sanitize_on_upload_roles\";a:2:{i:0;s:13:\"administrator\";i:1;s:6:\"editor\";}}','yes'),
(278,'options_socials_0_icon','76','no'),
(279,'_options_socials_0_icon','field_6452311ae4e10','no'),
(280,'options_socials_0_link','a:3:{s:5:\"title\";s:7:\"Twitter\";s:3:\"url\";s:20:\"https://twitter.com/\";s:6:\"target\";s:6:\"_blank\";}','no'),
(281,'_options_socials_0_link','field_6452313fe4e11','no'),
(282,'options_socials_1_icon','78','no'),
(283,'_options_socials_1_icon','field_6452311ae4e10','no'),
(284,'options_socials_1_link','a:3:{s:5:\"title\";s:9:\"Instagram\";s:3:\"url\";s:26:\"https://www.instagram.com/\";s:6:\"target\";s:6:\"_blank\";}','no'),
(285,'_options_socials_1_link','field_6452313fe4e11','no'),
(286,'options_socials_2_icon','77','no'),
(287,'_options_socials_2_icon','field_6452311ae4e10','no'),
(288,'options_socials_2_link','a:3:{s:5:\"title\";s:8:\"Facebook\";s:3:\"url\";s:25:\"https://www.facebook.com/\";s:6:\"target\";s:6:\"_blank\";}','no'),
(289,'_options_socials_2_link','field_6452313fe4e11','no'),
(293,'category_children','a:0:{}','yes'),
(313,'_site_transient_timeout_wp_theme_files_patterns-c9bbd6556bb4f673ece755db8d544167','1796973540','off'),
(314,'_site_transient_wp_theme_files_patterns-c9bbd6556bb4f673ece755db8d544167','a:2:{s:7:\"version\";s:5:\"2.0.0\";s:8:\"patterns\";a:0:{}}','off'),
(315,'_site_transient_update_core','O:8:\"stdClass\":3:{s:7:\"updates\";a:0:{}s:15:\"version_checked\";s:3:\"7.2\";s:12:\"last_checked\";i:1796971743;}','off'),
(316,'_site_transient_update_plugins','O:8:\"stdClass\":1:{s:12:\"last_checked\";i:1796971743;}','off'),
(317,'_site_transient_timeout_theme_roots','1796973543','off'),
(318,'_site_transient_theme_roots','a:5:{s:7:\"elvinci\";s:7:\"/themes\";s:5:\"ipsum\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";s:17:\"twentytwentythree\";s:7:\"/themes\";}','off'),
(319,'_site_transient_update_themes','O:8:\"stdClass\":1:{s:12:\"last_checked\";i:1796971746;}','off'),
(320,'wp_attachment_pages_enabled','1','on'),
(321,'wp_notes_notify','1','on'),
(322,'wp_random_base','','on'),
(323,'db_upgraded','','on'),
(325,'_transient_doing_cron','1796972194.8464210033416748046875','on');
/*!40000 ALTER TABLE `wp_options` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_postmeta`
--

DROP TABLE IF EXISTS `wp_postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `post_id` (`post_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_postmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_postmeta` WRITE;
/*!40000 ALTER TABLE `wp_postmeta` DISABLE KEYS */;
INSERT INTO `wp_postmeta` VALUES
(1,2,'_wp_page_template','default'),
(2,3,'_wp_page_template','default'),
(3,5,'_menu_item_type','custom'),
(4,5,'_menu_item_menu_item_parent','0'),
(5,5,'_menu_item_object_id','5'),
(6,5,'_menu_item_object','custom'),
(7,5,'_menu_item_target',''),
(8,5,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(9,5,'_menu_item_xfn',''),
(10,5,'_menu_item_url','http://localhost:8080/'),
(12,6,'_menu_item_type','custom'),
(13,6,'_menu_item_menu_item_parent','0'),
(14,6,'_menu_item_object_id','6'),
(15,6,'_menu_item_object','custom'),
(16,6,'_menu_item_target',''),
(17,6,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(18,6,'_menu_item_xfn',''),
(19,6,'_menu_item_url','http://localhost:8080/category/home-living/'),
(21,7,'_menu_item_type','custom'),
(22,7,'_menu_item_menu_item_parent','0'),
(23,7,'_menu_item_object_id','7'),
(24,7,'_menu_item_object','custom'),
(25,7,'_menu_item_target',''),
(26,7,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(27,7,'_menu_item_xfn',''),
(28,7,'_menu_item_url','http://localhost:8080/category/travel/'),
(30,8,'_menu_item_type','custom'),
(31,8,'_menu_item_menu_item_parent','0'),
(32,8,'_menu_item_object_id','8'),
(33,8,'_menu_item_object','custom'),
(34,8,'_menu_item_target',''),
(35,8,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(36,8,'_menu_item_xfn',''),
(37,8,'_menu_item_url','http://localhost:8080/category/work/'),
(39,9,'_menu_item_type','custom'),
(40,9,'_menu_item_menu_item_parent','0'),
(41,9,'_menu_item_object_id','9'),
(42,9,'_menu_item_object','custom'),
(43,9,'_menu_item_target',''),
(44,9,'_menu_item_classes','a:1:{i:0;s:0:\"\";}'),
(45,9,'_menu_item_xfn',''),
(46,9,'_menu_item_url','http://localhost:8080/?s='),
(50,11,'_edit_lock','1683030771:1'),
(56,11,'_wp_trash_meta_status','publish'),
(57,11,'_wp_trash_meta_time','1683030775'),
(60,2,'_wp_desired_post_slug','sample-page'),
(61,15,'_edit_lock','1683107958:1'),
(62,18,'_edit_last','1'),
(63,18,'_edit_lock','1683111545:1'),
(64,20,'_edit_last','1'),
(65,20,'_edit_lock','1683042207:1'),
(66,20,'_wp_trash_meta_status','publish'),
(67,20,'_wp_trash_meta_time','1683042397'),
(68,20,'_wp_desired_post_slug','group_6451301caa492'),
(69,21,'_wp_trash_meta_status','publish'),
(70,21,'_wp_trash_meta_time','1683042397'),
(71,21,'_wp_desired_post_slug','field_645130266d573'),
(72,23,'_edit_lock','1683044198:1'),
(73,24,'_wp_attached_file','2023/05/slider-img-1.jpeg'),
(74,24,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:25:\"2023/05/slider-img-1.jpeg\";s:8:\"filesize\";i:147427;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"slider-img-1-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:11252;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"slider-img-1-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:81990;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"slider-img-1-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6088;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"slider-img-1-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:51245;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(75,25,'_wp_attached_file','2023/05/post-img-1.jpeg'),
(76,25,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:23:\"2023/05/post-img-1.jpeg\";s:8:\"filesize\";i:147427;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"post-img-1-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:11252;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"post-img-1-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:81990;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"post-img-1-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6088;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"post-img-1-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:51245;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(78,23,'_thumbnail_id','89'),
(81,1,'_wp_desired_post_slug','hello-world'),
(82,1,'_wp_trash_meta_comments_status','a:1:{i:1;s:1:\"1\";}'),
(83,28,'_edit_lock','1683043768:1'),
(84,29,'_wp_attached_file','2023/05/slider-img-2.jpeg'),
(85,29,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:25:\"2023/05/slider-img-2.jpeg\";s:8:\"filesize\";i:258212;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"slider-img-2-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17523;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"slider-img-2-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:144597;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"slider-img-2-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8579;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"slider-img-2-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:90103;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(86,30,'_wp_attached_file','2023/05/post-img-2.jpeg'),
(87,30,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:23:\"2023/05/post-img-2.jpeg\";s:8:\"filesize\";i:258212;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"post-img-2-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:17523;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"post-img-2-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:144597;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"post-img-2-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8579;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"post-img-2-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:90103;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(89,28,'_thumbnail_id','30'),
(90,32,'_edit_lock','1683043833:1'),
(91,33,'_wp_attached_file','2023/05/slider-img-3.jpeg'),
(92,33,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:25:\"2023/05/slider-img-3.jpeg\";s:8:\"filesize\";i:109073;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"slider-img-3-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9860;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"slider-img-3-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:63269;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"slider-img-3-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5462;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"slider-img-3-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:40546;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(93,34,'_wp_attached_file','2023/05/post-img-3.jpeg'),
(94,34,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:23:\"2023/05/post-img-3.jpeg\";s:8:\"filesize\";i:109073;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"post-img-3-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9860;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"post-img-3-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:63269;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"post-img-3-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5462;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"post-img-3-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:40546;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(96,32,'_thumbnail_id','88'),
(97,36,'_edit_lock','1683043764:1'),
(98,37,'_wp_attached_file','2023/05/slider-img-4.jpeg'),
(99,37,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:25:\"2023/05/slider-img-4.jpeg\";s:8:\"filesize\";i:119922;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:25:\"slider-img-4-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9663;}s:5:\"large\";a:5:{s:4:\"file\";s:26:\"slider-img-4-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:68224;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"slider-img-4-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5064;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:25:\"slider-img-4-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:43094;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(100,38,'_wp_attached_file','2023/05/post-img-4.jpeg'),
(101,38,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1456;s:6:\"height\";i:818;s:4:\"file\";s:23:\"2023/05/post-img-4.jpeg\";s:8:\"filesize\";i:119922;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:23:\"post-img-4-300x169.jpeg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9663;}s:5:\"large\";a:5:{s:4:\"file\";s:24:\"post-img-4-1024x575.jpeg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:68224;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:23:\"post-img-4-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5064;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:23:\"post-img-4-768x431.jpeg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:43094;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(103,36,'_thumbnail_id','87'),
(104,40,'_edit_lock','1683043972:1'),
(108,40,'_thumbnail_id','25'),
(109,43,'_edit_lock','1683044086:1'),
(111,43,'_thumbnail_id','34'),
(112,45,'_edit_lock','1683044214:1'),
(114,45,'_thumbnail_id','38'),
(115,51,'_edit_last','1'),
(116,51,'_edit_lock','1683055652:1'),
(117,59,'_edit_last','1'),
(118,59,'_edit_lock','1683108112:1'),
(125,45,'_encloseme','1'),
(126,45,'_wp_old_date','2023-05-02'),
(127,43,'_encloseme','1'),
(128,43,'_wp_old_date','2023-05-02'),
(129,40,'_encloseme','1'),
(130,40,'_wp_old_date','2023-05-02'),
(131,36,'_encloseme','1'),
(132,36,'_wp_old_date','2023-05-02'),
(133,32,'_encloseme','1'),
(134,32,'_wp_old_date','2023-05-02'),
(135,28,'_encloseme','1'),
(136,28,'_wp_old_date','2023-05-02'),
(137,23,'_encloseme','1'),
(138,23,'_wp_old_date','2023-05-02'),
(139,87,'_wp_attached_file','2023/05/post-img-5.jpg'),
(140,87,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:977;s:6:\"height\";i:549;s:4:\"file\";s:22:\"2023/05/post-img-5.jpg\";s:8:\"filesize\";i:103289;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"post-img-5-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:11078;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"post-img-5-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5242;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"post-img-5-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:54962;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(141,87,'_wp_attachment_image_alt','Misty lake at sunrise with a wooden rowing boat by the reeds'),
(142,88,'_wp_attached_file','2023/05/post-img-6.jpg'),
(143,88,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:1100;s:6:\"height\";i:618;s:4:\"file\";s:22:\"2023/05/post-img-6.jpg\";s:8:\"filesize\";i:85841;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"post-img-6-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9938;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"post-img-6-1024x575.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:575;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:64154;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"post-img-6-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5115;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"post-img-6-768x431.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:41409;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(144,88,'_wp_attachment_image_alt','Oak desk by a window with a laptop on a stand, a notebook and a brass lamp'),
(145,89,'_wp_attached_file','2023/05/post-img-7.jpg'),
(146,89,'_wp_attachment_metadata','a:6:{s:5:\"width\";i:972;s:6:\"height\";i:545;s:4:\"file\";s:22:\"2023/05/post-img-7.jpg\";s:8:\"filesize\";i:94081;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"post-img-7-300x168.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:168;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10405;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"post-img-7-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5593;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"post-img-7-768x431.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:431;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:50081;}}s:10:\"image_meta\";a:13:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}s:3:\"alt\";s:0:\"\";}}'),
(147,89,'_wp_attachment_image_alt','Small living room with a linen sofa, terracotta cushions and a jute rug');
/*!40000 ALTER TABLE `wp_postmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_posts`
--

DROP TABLE IF EXISTS `wp_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_posts` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext NOT NULL,
  `post_title` text NOT NULL,
  `post_excerpt` text NOT NULL,
  `post_status` varchar(20) NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) NOT NULL DEFAULT 'open',
  `post_password` varchar(255) NOT NULL DEFAULT '',
  `post_name` varchar(200) NOT NULL DEFAULT '',
  `to_ping` text NOT NULL,
  `pinged` text NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext NOT NULL,
  `post_parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `guid` varchar(255) NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`),
  KEY `post_name` (`post_name`(191)),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `type_status_author` (`post_type`,`post_status`,`post_author`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_posts`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_posts` WRITE;
/*!40000 ALTER TABLE `wp_posts` DISABLE KEYS */;
INSERT INTO `wp_posts` VALUES
(1,1,'2023-05-02 09:03:13','2023-05-02 09:03:13','<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->','Hello world!','','trash','open','open','','hello-world__trashed','','','2023-05-02 16:05:08','2023-05-02 16:05:08','',0,'http://localhost:8080/?p=1',0,'post','',1),
(2,1,'2023-05-02 09:03:13','2023-05-02 09:03:13','<!-- wp:paragraph -->\n<p>This is an example page. It\'s different from a blog post because it will stay in one place and will show up in your site navigation (in most themes). Most people start with an About page that introduces them to potential site visitors. It might say something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>Hi there! I\'m a bike messenger by day, aspiring actor by night, and this is my website. I live in Los Angeles, have a great dog named Jack, and I like pi&#241;a coladas. (And gettin\' caught in the rain.)</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>...or something like this:</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><p>The XYZ Doohickey Company was founded in 1971, and has been providing quality doohickeys to the public ever since. Located in Gotham City, XYZ employs over 2,000 people and does all kinds of awesome things for the Gotham community.</p></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:paragraph -->\n<p>As a new WordPress user, you should go to <a href=\"http://localhost:8080/wp-admin/\">your dashboard</a> to delete this page and create new pages for your content. Have fun!</p>\n<!-- /wp:paragraph -->','Sample Page','','trash','closed','open','','sample-page__trashed','','','2023-05-02 15:05:53','2023-05-02 15:05:53','',0,'http://localhost:8080/?page_id=2',0,'page','',0),
(3,1,'2023-05-02 09:03:13','2023-05-02 09:03:13','<!-- wp:heading --><h2>Who we are</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://localhost:8080.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Comments</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Media</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Cookies</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Embedded content from other websites</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Who we share your data with</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>How long we retain your data</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p><!-- /wp:paragraph --><!-- wp:paragraph --><p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>What rights you have over your data</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p><!-- /wp:paragraph --><!-- wp:heading --><h2>Where your data is sent</h2><!-- /wp:heading --><!-- wp:paragraph --><p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p><!-- /wp:paragraph -->','Privacy Policy','','draft','closed','open','','privacy-policy','','','2023-05-02 09:03:13','2023-05-02 09:03:13','',0,'http://localhost:8080/?page_id=3',0,'page','',0),
(4,1,'2023-05-02 09:03:23','0000-00-00 00:00:00','','Auto Draft','','auto-draft','open','open','','','','','2023-05-02 09:03:23','0000-00-00 00:00:00','',0,'http://localhost:8080/?p=4',0,'post','',0),
(5,1,'2023-05-02 13:29:52','2023-05-02 12:15:57','','Home','','publish','closed','closed','','kaufen','','','2023-05-02 13:29:52','2023-05-02 13:29:52','',0,'http://localhost:8080/?p=5',1,'nav_menu_item','',0),
(6,1,'2023-05-02 13:29:52','2023-05-02 12:15:57','','Home & Living','','publish','closed','closed','','verkaufen','','','2023-05-02 13:29:52','2023-05-02 13:29:52','',0,'http://localhost:8080/?p=6',2,'nav_menu_item','',0),
(7,1,'2023-05-02 13:29:52','2023-05-02 12:15:57','','Travel','','publish','closed','closed','','uber-uns','','','2023-05-02 13:29:52','2023-05-02 13:29:52','',0,'http://localhost:8080/?p=7',3,'nav_menu_item','',0),
(8,1,'2023-05-02 13:29:52','2023-05-02 12:15:57','','Work','','publish','closed','closed','','neuigkeiten','','','2023-05-02 13:29:52','2023-05-02 13:29:52','',0,'http://localhost:8080/?p=8',4,'nav_menu_item','',0),
(9,1,'2023-05-02 13:29:52','2023-05-02 12:15:57','','All posts','','publish','closed','closed','','kontakt','','','2023-05-02 13:29:52','2023-05-02 13:29:52','',0,'http://localhost:8080/?p=9',5,'nav_menu_item','',0),
(11,1,'2023-05-02 12:32:55','2023-05-02 12:32:55','{\n    \"elvinci::custom_logo\": {\n        \"value\": 10,\n        \"type\": \"theme_mod\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2023-05-02 12:21:10\"\n    },\n    \"site_icon\": {\n        \"value\": 13,\n        \"type\": \"option\",\n        \"user_id\": 1,\n        \"date_modified_gmt\": \"2023-05-02 12:32:51\"\n    }\n}','','','trash','closed','closed','','eb0f7a5b-1620-49e0-ad6c-6bfcfd212c6d','','','2023-05-02 12:32:55','2023-05-02 12:32:55','',0,'http://localhost:8080/?p=11',0,'customize_changeset','',0),
(15,1,'2023-05-02 15:06:39','2023-05-02 15:06:39','<!-- wp:heading {\"level\":1,\"textColor\":\"white\",\"className\":\"mb-0\"} -->\n<h1 class=\"wp-block-heading mb-0 has-white-color has-text-color\">Stories</h1>\n<!-- /wp:heading -->\n\n<!-- wp:acf/slider-block {\"id\":\"block_64514f3a9e528\",\"name\":\"acf/slider-block\",\"data\":{\"field_64514db99b5cb\":{\"64514f479e529\":{\"acf_fc_layout\":\"slide\",\"field_64514e389b5cd\":\"24\",\"field_64514ef39b5ce\":\"Five ways to make a small living room feel calm\",\"field_64514f059b5cf\":\"A small room needs fewer kinds of things, not fewer things.\"},\"64514f539e52a\":{\"acf_fc_layout\":\"slide\",\"field_64514e389b5cd\":\"29\",\"field_64514ef39b5ce\":\"A slow weekend in a Mediterranean old town\",\"field_64514f059b5cf\":\"Two days of narrow streets, long lunches and evening light.\"},\"64514f789e52b\":{\"acf_fc_layout\":\"slide\",\"field_64514e389b5cd\":\"33\",\"field_64514ef39b5ce\":\"The desk setup that helped me focus\",\"field_64514f059b5cf\":\"What I removed from my desk mattered more than what I bought.\"},\"64514f8d9e52c\":{\"acf_fc_layout\":\"slide\",\"field_64514e389b5cd\":\"37\",\"field_64514ef39b5ce\":\"Sunrise at the lake: notes from a quiet morning\",\"field_64514f059b5cf\":\"For an hour the fog, the pier and nobody else.\"}}},\"align\":\"\",\"mode\":\"preview\"} /-->\n\n<!-- wp:acf/posts-grid-layout {\n    \"id\": \"block_6452099b18f7d\",\n    \"name\": \"acf\\/posts-grid-layout\",\n    \"data\": {\n        \"title\": \"Latest posts\",\n        \"_title\": \"field_6452096774326\",\n        \"posts\": [\n            \"23\",\n            \"28\",\n            \"32\",\n            \"36\",\n            \"40\",\n            \"43\",\n            \"45\"\n        ],\n        \"_posts\": \"field_64520a4469323\",\n        \"cta_button_name\": \"Read\",\n        \"_cta_button_name\": \"field_6452137596f13\"\n    },\n    \"align\": \"\",\n    \"mode\": \"preview\"\n} /-->\n\n<!-- wp:paragraph -->\n<p></p>\n<!-- /wp:paragraph -->','Blog','','publish','closed','closed','','blog','','','2023-05-03 07:56:15','2023-05-03 07:56:15','',0,'http://localhost:8080/?page_id=15',0,'page','',0),
(17,1,'2023-05-02 15:15:52','0000-00-00 00:00:00','','Auto Draft','','auto-draft','closed','closed','','','','','2023-05-02 15:15:52','0000-00-00 00:00:00','',0,'http://localhost:8080/?post_type=acf-field-group&p=17',0,'acf-field-group','',0),
(18,1,'2023-05-02 15:45:22','2023-05-02 15:45:22','a:7:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:12:\"options_page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:22:\"theme-general-settings\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";}','Theme Options','theme-options','publish','closed','closed','','group_64512bf3376e4','','','2023-05-03 10:17:07','2023-05-03 10:17:07','',0,'http://localhost:8080/?post_type=acf-field-group&#038;p=18',0,'acf-field-group','',0),
(19,1,'2023-05-02 15:45:22','2023-05-02 15:45:22','a:7:{s:4:\"type\";s:3:\"tab\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"placement\";s:4:\"left\";s:8:\"endpoint\";i:0;}','Footer','options_group_one','publish','closed','closed','','field_64512fea15583','','','2023-05-02 15:47:59','2023-05-02 15:47:59','',18,'http://localhost:8080/?post_type=acf-field&#038;p=19',0,'acf-field','',0),
(20,1,'2023-05-02 15:45:48','2023-05-02 15:45:48','a:7:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:12:\"options_page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:22:\"theme-general-settings\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";}','Header','header','trash','closed','closed','','group_6451301caa492__trashed','','','2023-05-02 15:46:37','2023-05-02 15:46:37','',0,'http://localhost:8080/?post_type=acf-field-group&#038;p=20',0,'acf-field-group','',0),
(21,1,'2023-05-02 15:45:48','2023-05-02 15:45:48','a:10:{s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";}','Options Group 2','options_group_2','trash','closed','closed','','field_645130266d573__trashed','','','2023-05-02 15:46:37','2023-05-02 15:46:37','',20,'http://localhost:8080/?post_type=acf-field&#038;p=21',0,'acf-field','',0),
(22,1,'2023-05-02 15:47:59','2023-05-02 15:47:59','a:10:{s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}','Excerpt','footer_excerpt','publish','closed','closed','','field_6451307996de5','','','2023-05-03 10:04:11','2023-05-03 10:04:11','',18,'http://localhost:8080/?post_type=acf-field&#038;p=22',1,'acf-field','',0),
(23,1,'2026-09-14 09:00:00','2026-09-14 09:00:00','<!-- wp:paragraph -->\n<p>A small room does not need fewer things so much as fewer kinds of things. When every object has its own colour, material and style, the room feels crowded long before it is full.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Here are five changes that made our 14-square-metre living room feel calm, in the order we would do them again.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">1. Choose one wall colour and one accent</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We painted all four walls in a warm off-white and allowed one accent colour, a soft terracotta, in cushions and a vase. Everything else is wood, linen or white.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">2. Lift furniture off the floor</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A sofa on legs, a wall-mounted shelf and a side table with thin legs let you see more floor. Seeing the floor makes a room look bigger than any mirror.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">3. Hide what you do not use every day</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Closed storage for cables, papers and chargers. Open shelves only for things you like to look at: a few books, one plant, one photo.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">4. Use a bigger rug</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A small rug floating in the middle cuts the room into pieces. A rug large enough for the front legs of every seat ties the whole area together.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">5. Light from the side, not from above</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A floor lamp next to the sofa</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A small lamp on a shelf</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>The ceiling light only for cleaning</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The room did not get bigger. It just stopped asking for attention.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->','Five ways to make a small living room feel calm','A small room does not need fewer things so much as fewer kinds of things. Five simple changes that made ours feel twice as quiet.','publish','closed','closed','','five-ways-to-make-a-small-living-room-feel-calm','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=23',0,'post','',0),
(24,1,'2023-05-02 16:03:57','2023-05-02 16:03:57','','slider-img-1','','inherit','open','closed','','slider-img-1','','','2023-05-02 16:03:57','2023-05-02 16:03:57','',23,'http://localhost:8080/wp-content/uploads/2023/05/slider-img-1.jpeg',0,'attachment','image/jpeg',0),
(25,1,'2023-05-02 16:04:06','2023-05-02 16:04:06','','post-img-1','','inherit','open','closed','','post-img-1','','','2023-05-02 16:04:06','2023-05-02 16:04:06','',23,'http://localhost:8080/wp-content/uploads/2023/05/post-img-1.jpeg',0,'attachment','image/jpeg',0),
(28,1,'2026-09-28 11:15:00','2026-09-28 11:15:00','<!-- wp:paragraph -->\n<p>We had no itinerary, no museum queue and no restaurant booked. Just two days of walking narrow streets, sitting in small squares and eating whatever the bakery on the corner had that morning.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Mornings: walk before the heat</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The old town is at its best before ten. Shop owners wash the steps, the cats are still asleep in doorways and the light in the alleys is soft and golden. We walked without a map and only turned back when the street ended at the sea wall.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Afternoons: slow down on purpose</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>From one to four the town is quiet. We followed the locals: a long lunch in the shade, a nap with the shutters closed, then a coffee at a table that we kept for an hour.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Order the dish of the day, not the tourist menu</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Carry a refillable bottle: every square has a fountain</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Leave one afternoon completely empty</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The best moment of the trip was not on any list: an old man playing the accordion on a Sunday evening, and half the street singing along.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Evenings: one good dinner</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We picked one dinner to look forward to and let the other evening be bread, olives and tomatoes from the market on our balcony. It cost less and we remember both equally well.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we would tell a friend</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Stay in the old town itself, even if the room is small. Walk everywhere. Do less than you think you should. The town will do the rest.</p>\n<!-- /wp:paragraph -->','A slow weekend in a Mediterranean old town','No itinerary, no museum queue: two days of walking narrow streets, long lunches and evening light on old stone.','publish','closed','closed','','a-slow-weekend-in-a-mediterranean-old-town','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=28',0,'post','',0),
(29,1,'2023-05-02 16:05:46','2023-05-02 16:05:46','','slider-img-2','','inherit','open','closed','','slider-img-2','','','2023-05-02 16:05:46','2023-05-02 16:05:46','',28,'http://localhost:8080/wp-content/uploads/2023/05/slider-img-2.jpeg',0,'attachment','image/jpeg',0),
(30,1,'2023-05-02 16:06:16','2023-05-02 16:06:16','','post-img-2','','inherit','open','closed','','post-img-2','','','2023-05-02 16:06:16','2023-05-02 16:06:16','',28,'http://localhost:8080/wp-content/uploads/2023/05/post-img-2.jpeg',0,'attachment','image/jpeg',0),
(32,1,'2026-10-12 14:00:00','2026-10-12 14:00:00','<!-- wp:paragraph -->\n<p>For two years I worked at a desk full of things that were all useful once: three notebooks, a second monitor, a lamp with a cable that never reached, a plant I forgot to water. Last spring I cleared everything off and only put back what I used that week.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What stayed</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A plain wooden table, deep enough for a notebook in front of the laptop</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>One laptop on a stand, with a separate keyboard</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A paper notebook and one pen</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A warm desk lamp that reaches the whole surface</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A glass of water</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>That is the whole list. Everything else lives in a drawer or on the shelf behind me.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Light first</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The desk now faces the window from the side, so daylight comes across the table instead of into my eyes or onto the screen. In the evening the lamp takes over. I did not expect it, but this changed more than any piece of furniture.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>A clear desk does not make the work easier. It just removes the excuses.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">The ten-minute reset</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>At the end of each day I take ten minutes to put things back: papers into the tray, cups to the kitchen, the next task written on the first page of the notebook. The next morning starts with an empty table and a clear first step.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What I would change</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>I still miss a second screen for some tasks. When I need one, I plug it in for the afternoon and put it away again. A setup that can change by the day works better than a perfect one.</p>\n<!-- /wp:paragraph -->','The desk setup that helped me focus','A plain wooden table, a paper notebook and a window. What I removed from my desk mattered more than what I bought.','publish','closed','closed','','the-desk-setup-that-helped-me-focus','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=32',0,'post','',0),
(33,1,'2023-05-02 16:09:58','2023-05-02 16:09:58','','slider-img-3','','inherit','open','closed','','slider-img-3','','','2023-05-02 16:09:58','2023-05-02 16:09:58','',32,'http://localhost:8080/wp-content/uploads/2023/05/slider-img-3.jpeg',0,'attachment','image/jpeg',0),
(34,1,'2023-05-02 16:10:34','2023-05-02 16:10:34','','post-img-3','','inherit','open','closed','','post-img-3','','','2023-05-02 16:10:34','2023-05-02 16:10:34','',32,'http://localhost:8080/wp-content/uploads/2023/05/post-img-3.jpeg',0,'attachment','image/jpeg',0),
(36,1,'2026-10-27 07:30:00','2026-10-27 07:30:00','<!-- wp:paragraph -->\n<p>We set an alarm for five and walked down to the water in the dark. The fog had not lifted yet, and for the first half hour there was nothing to see but grey and the outline of the old pier.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Then, slowly, the far shore appeared. First the tops of the pines, then the hills behind them, then a line of pale pink along the ridge.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Why get up so early</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The lake in the morning is a different place from the lake at noon. No boats, no voices from the campsite, only birds and the small sounds of water against the posts. It is the closest thing to silence we have found within two hours of the city.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we brought</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A thermos of coffee and two tin cups</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A blanket to sit on, because the pier is wet</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Warm hats, even in October</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A small camera, which we mostly forgot to use</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>We stayed until the fog was gone and the first fishing boat went out. Then we walked back for breakfast, very hungry and very quiet.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Notes for next time</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Check the sunrise time the night before and arrive twenty minutes earlier: the best colours come before the sun itself. Bring gloves. And do not plan anything for the first hour after you get back.</p>\n<!-- /wp:paragraph -->','Sunrise at the lake: notes from a quiet morning','We set an alarm for five and walked down to the water. The fog lifted slowly, and for an hour nobody else was there.','publish','closed','closed','','sunrise-at-the-lake-notes-from-a-quiet-morning','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=36',0,'post','',0),
(37,1,'2023-05-02 16:11:18','2023-05-02 16:11:18','','slider-img-4','','inherit','open','closed','','slider-img-4','','','2023-05-02 16:11:18','2023-05-02 16:11:18','',36,'http://localhost:8080/wp-content/uploads/2023/05/slider-img-4.jpeg',0,'attachment','image/jpeg',0),
(38,1,'2023-05-02 16:11:30','2023-05-02 16:11:30','','post-img-4','','inherit','open','closed','','post-img-4','','','2023-05-02 16:11:30','2023-05-02 16:11:30','',36,'http://localhost:8080/wp-content/uploads/2023/05/post-img-4.jpeg',0,'attachment','image/jpeg',0),
(40,1,'2026-11-09 10:45:00','2026-11-09 10:45:00','<!-- wp:paragraph -->\n<p>North light is cool and even. Painters love it for exactly that reason, but in a living room it can make white walls look grey and a bright room feel slightly sad, especially in winter.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>The good news: you do not need yellow walls to fix it. You need colours with a little warmth inside them, and a bit of contrast.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Start with warm whites</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pure, cool whites turn bluish-grey in north light. Look for whites with a touch of yellow or red in the base: they read as soft cream on a grey day and as clean white when the sun is out.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Paint large swatches, at least A3, not small samples</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Look at them in the morning, at noon and in the evening</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Compare them against a sheet of printer paper to see the undertone</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Clay, ochre and terracotta</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Earthy colours are made for north-facing rooms. A clay wall behind the sofa or a soft ochre in a reading corner gives the room the warmth the light does not.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>If a colour looks almost too warm on the swatch, it will probably look right on a north wall.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Balance it with texture</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Warm colours can feel heavy if every surface is flat. Linen curtains, a wool throw, a rough ceramic lamp and some wood break up the surfaces and catch what light there is.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Light the room in layers</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Paint is only half the story. Use warm bulbs (2700 K) and at least three light sources at different heights: a ceiling light, a floor lamp and a small table lamp. In December this matters more than any paint card.</p>\n<!-- /wp:paragraph -->','Choosing warm colours for north-facing rooms','North light is cool and even. Warm whites, clay and soft ochre balance it without making the room feel dark.','publish','closed','closed','','choosing-warm-colours-for-north-facing-rooms','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=40',0,'post','',0),
(43,1,'2026-11-24 08:10:00','2026-11-24 08:10:00','<!-- wp:paragraph -->\n<p>For a long time my writing week was a list of good intentions on a Monday and a panic on Friday. What finally worked was not a new app but a page in a notebook and a fixed time every morning.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Sunday: one page, three priorities</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>On Sunday evening I take a fresh page and write down the three pieces I want to move forward this week. Not finish: move forward. A draft from 40% to 70% counts. A new outline counts.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Under each priority I note the very next step, small enough to start without thinking: <em>reread the interview notes</em>, <em>write the opening paragraph</em>, <em>cut the second section by half</em>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Mornings: ninety minutes, phone in another room</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>I write from eight to half past nine, before email. The phone goes on the bookshelf in the hall. Ninety minutes is short enough to protect every day and long enough to get somewhere.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Start with the next step from the Sunday page, not with the inbox</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Stop in the middle of a sentence, so tomorrow starts easily</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Write the next step for tomorrow before closing the laptop</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The goal is not a perfect morning. The goal is to show up at eight again tomorrow.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Afternoons: the rest of the job</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Editing, research, calls and invoices go after lunch, when focus is lower anyway. Splitting the day like this means the hardest part of the work gets the best hours.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Friday: a short review</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>On Friday I look at the Sunday page and mark what moved. Usually two of three priorities did. The third one goes to next week\'s page, or I admit it was not a priority after all. Both are fine.</p>\n<!-- /wp:paragraph -->','How I plan a week of writing','One page on Sunday, three priorities and a fixed time for writing every morning. A simple system that survived a busy year.','publish','closed','closed','','how-i-plan-a-week-of-writing','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=43',0,'post','',0),
(45,1,'2026-12-06 09:20:00','2026-12-06 09:20:00','<!-- wp:paragraph -->\n<p>Mountain weekends are short. You arrive on Friday evening, it is already dark, and on Sunday afternoon you are packing the car again. Every bag you carry up the path is a bag you have to unpack, so we pack light and we pack for the weather we will actually get.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>This is the list we have refined over a dozen cabin trips. It fits into one backpack each and one shared box for the kitchen.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Clothes: layers, not outfits</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A cabin weekend is mostly sitting by the stove, walking for two or three hours and sitting by the stove again. Bring layers you can add and remove instead of separate outfits for each day.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A warm base layer and a spare one for sleeping</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A fleece or wool sweater</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A rain shell, even if the forecast is dry</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Two pairs of thick socks: one stays dry for the evening</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Soft shoes or slippers for inside</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Mornings by the water are colder than you think. The first coffee on the porch is the best part of the trip, and it is much better in a hat.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Kitchen: one box</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Cabins usually have a stove and a few pots, but rarely a good knife or a pan that does not stick. We keep a small box ready at home: a knife in a sleeve, a small pan, a thermos, matches, salt and oil in tiny bottles, coffee and a hand grinder.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Food is simple: soup made at home and frozen in a jar, bread, cheese, eggs and something sweet. Nobody wants to cook a complicated dinner after a walk in the rain.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>Plan one warm meal per evening and let the rest be bread, cheese and whatever is left.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Navigation and safety</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Phone signal in the valley is not something to count on. A paper map of the area, a head torch per person and a small first-aid kit live in the side pocket of one bag. Tell someone where you are going and when you will be back.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we stopped bringing</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Books we never open, a speaker, a second pair of jeans and anything that needs charging every night. The weekend feels longer without them.</p>\n<!-- /wp:paragraph -->','What to pack for a mountain cabin weekend','Layers, a good thermos and a paper map. A short list from someone who forgot each of these at least once.','publish','closed','closed','','what-to-pack-for-a-mountain-cabin-weekend','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',0,'http://localhost:8080/?p=45',0,'post','',0),
(51,1,'2023-05-02 17:57:45','2023-05-02 17:57:45','a:7:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:5:\"block\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:16:\"acf/slider-block\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";}','Slider with text','slider-with-text','publish','closed','closed','','group_64514dadbc8b0','','','2023-05-02 18:52:29','2023-05-02 18:52:29','',0,'http://localhost:8080/?post_type=acf-field-group&#038;p=51',0,'acf-field-group','',0),
(52,1,'2023-05-02 17:57:45','2023-05-02 17:57:45','a:9:{s:4:\"type\";s:16:\"flexible_content\";s:12:\"instructions\";s:42:\"Please select image and write description.\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"layouts\";a:1:{s:20:\"layout_64514dea9d53d\";a:6:{s:3:\"key\";s:20:\"layout_64514dea9d53d\";s:5:\"label\";s:5:\"Slide\";s:4:\"name\";s:5:\"slide\";s:7:\"display\";s:5:\"block\";s:3:\"min\";s:1:\"1\";s:3:\"max\";s:2:\"10\";}}s:12:\"button_label\";s:7:\"Add Row\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";}','Slides','slides','publish','closed','closed','','field_64514db99b5cb','','','2023-05-02 17:57:45','2023-05-02 17:57:45','',51,'http://localhost:8080/?post_type=acf-field&p=52',0,'acf-field','',0),
(53,1,'2023-05-02 17:57:45','2023-05-02 17:57:45','a:16:{s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:47:\"Please upload image with prefer size: 792 x 429\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"parent_layout\";s:20:\"layout_64514dea9d53d\";s:13:\"return_format\";s:5:\"array\";s:12:\"preview_size\";s:6:\"medium\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";i:792;s:10:\"min_height\";i:429;s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";i:1584;s:10:\"max_height\";i:858;s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";}','Image','image','publish','closed','closed','','field_64514e389b5cd','','','2023-05-02 17:57:45','2023-05-02 17:57:45','',52,'http://localhost:8080/?post_type=acf-field&p=53',0,'acf-field','',0),
(54,1,'2023-05-02 17:57:45','2023-05-02 17:57:45','a:11:{s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"parent_layout\";s:20:\"layout_64514dea9d53d\";s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";}','Title','title','publish','closed','closed','','field_64514ef39b5ce','','','2023-05-02 18:52:29','2023-05-02 18:52:29','',52,'http://localhost:8080/?post_type=acf-field&#038;p=54',1,'acf-field','',0),
(55,1,'2023-05-02 17:57:45','2023-05-02 17:57:45','a:11:{s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"parent_layout\";s:20:\"layout_64514dea9d53d\";s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}','Description','description','publish','closed','closed','','field_64514f059b5cf','','','2023-05-02 17:57:45','2023-05-02 17:57:45','',52,'http://localhost:8080/?post_type=acf-field&p=55',2,'acf-field','',0),
(59,1,'2023-05-03 07:11:56','2023-05-03 07:11:56','a:7:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:5:\"block\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:21:\"acf/posts-grid-layout\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";}','Posts Grid Layout Block','posts-grid-layout-block','publish','closed','closed','','group_645208bf6f064','','','2023-05-03 07:56:01','2023-05-03 07:56:01','',0,'http://localhost:8080/?post_type=acf-field-group&#038;p=59',0,'acf-field-group','',0),
(62,1,'2023-05-03 07:13:04','2023-05-03 07:13:04','a:10:{s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";}','Section title','title','publish','closed','closed','','field_6452096774326','','','2023-05-03 07:24:18','2023-05-03 07:24:18','',59,'http://localhost:8080/?post_type=acf-field&#038;p=62',0,'acf-field','',0),
(66,1,'2023-05-03 07:16:50','2023-05-03 07:16:50','a:12:{s:4:\"type\";s:12:\"relationship\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:1;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"post_type\";a:1:{i:0;s:4:\"post\";}s:8:\"taxonomy\";s:0:\"\";s:7:\"filters\";a:3:{i:0;s:6:\"search\";i:1;s:9:\"post_type\";i:2;s:8:\"taxonomy\";}s:8:\"elements\";a:1:{i:0;s:14:\"featured_image\";}s:3:\"min\";i:6;s:3:\"max\";i:12;s:13:\"return_format\";s:6:\"object\";}','Posts Relationship','posts','publish','closed','closed','','field_64520a4469323','','','2023-05-03 07:24:18','2023-05-03 07:24:18','',59,'http://localhost:8080/?post_type=acf-field&#038;p=66',1,'acf-field','',0),
(71,1,'2023-05-03 07:56:01','2023-05-03 07:56:01','a:10:{s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";}','CTA button name','cta_button_name','publish','closed','closed','','field_6452137596f13','','','2023-05-03 07:56:01','2023-05-03 07:56:01','',59,'http://localhost:8080/?post_type=acf-field&p=71',2,'acf-field','',0),
(73,1,'2023-05-03 10:03:01','2023-05-03 10:03:01','a:10:{s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"collapsed\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:6:\"layout\";s:5:\"table\";s:12:\"button_label\";s:0:\"\";}','Socials','socials','publish','closed','closed','','field_6452310ae4e0f','','','2023-05-03 10:10:19','2023-05-03 10:10:19','',18,'http://localhost:8080/?post_type=acf-field&#038;p=73',3,'acf-field','',0),
(74,1,'2023-05-03 10:03:01','2023-05-03 10:03:01','a:15:{s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";s:12:\"preview_size\";s:6:\"medium\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:3:\"svg\";}','Icon','icon','publish','closed','closed','','field_6452311ae4e10','','','2023-05-03 10:17:07','2023-05-03 10:17:07','',73,'http://localhost:8080/?post_type=acf-field&#038;p=74',0,'acf-field','',0),
(75,1,'2023-05-03 10:03:01','2023-05-03 10:03:01','a:6:{s:4:\"type\";s:4:\"link\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";}','Link','link','publish','closed','closed','','field_6452313fe4e11','','','2023-05-03 10:03:01','2023-05-03 10:03:01','',73,'http://localhost:8080/?post_type=acf-field&p=75',1,'acf-field','',0),
(79,1,'2023-05-03 10:10:19','2023-05-03 10:10:19','a:10:{s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";}','Socials block title','socials_title','publish','closed','closed','','field_645232f637a09','','','2023-05-03 10:10:19','2023-05-03 10:10:19','',18,'http://localhost:8080/?post_type=acf-field&p=79',2,'acf-field','',0),
(80,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>Mountain weekends are short. You arrive on Friday evening, it is already dark, and on Sunday afternoon you are packing the car again. Every bag you carry up the path is a bag you have to unpack, so we pack light and we pack for the weather we will actually get.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>This is the list we have refined over a dozen cabin trips. It fits into one backpack each and one shared box for the kitchen.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Clothes: layers, not outfits</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A cabin weekend is mostly sitting by the stove, walking for two or three hours and sitting by the stove again. Bring layers you can add and remove instead of separate outfits for each day.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A warm base layer and a spare one for sleeping</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A fleece or wool sweater</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A rain shell, even if the forecast is dry</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Two pairs of thick socks: one stays dry for the evening</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Soft shoes or slippers for inside</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>Mornings by the water are colder than you think. The first coffee on the porch is the best part of the trip, and it is much better in a hat.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Kitchen: one box</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Cabins usually have a stove and a few pots, but rarely a good knife or a pan that does not stick. We keep a small box ready at home: a knife in a sleeve, a small pan, a thermos, matches, salt and oil in tiny bottles, coffee and a hand grinder.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Food is simple: soup made at home and frozen in a jar, bread, cheese, eggs and something sweet. Nobody wants to cook a complicated dinner after a walk in the rain.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>Plan one warm meal per evening and let the rest be bread, cheese and whatever is left.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Navigation and safety</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Phone signal in the valley is not something to count on. A paper map of the area, a head torch per person and a small first-aid kit live in the side pocket of one bag. Tell someone where you are going and when you will be back.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we stopped bringing</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Books we never open, a speaker, a second pair of jeans and anything that needs charging every night. The weekend feels longer without them.</p>\n<!-- /wp:paragraph -->','What to pack for a mountain cabin weekend','Layers, a good thermos and a paper map. A short list from someone who forgot each of these at least once.','inherit','closed','closed','','45-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',45,'http://localhost:8080/?p=80',0,'revision','',0),
(81,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>For a long time my writing week was a list of good intentions on a Monday and a panic on Friday. What finally worked was not a new app but a page in a notebook and a fixed time every morning.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Sunday: one page, three priorities</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>On Sunday evening I take a fresh page and write down the three pieces I want to move forward this week. Not finish: move forward. A draft from 40% to 70% counts. A new outline counts.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Under each priority I note the very next step, small enough to start without thinking: <em>reread the interview notes</em>, <em>write the opening paragraph</em>, <em>cut the second section by half</em>.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Mornings: ninety minutes, phone in another room</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>I write from eight to half past nine, before email. The phone goes on the bookshelf in the hall. Ninety minutes is short enough to protect every day and long enough to get somewhere.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Start with the next step from the Sunday page, not with the inbox</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Stop in the middle of a sentence, so tomorrow starts easily</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Write the next step for tomorrow before closing the laptop</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The goal is not a perfect morning. The goal is to show up at eight again tomorrow.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Afternoons: the rest of the job</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Editing, research, calls and invoices go after lunch, when focus is lower anyway. Splitting the day like this means the hardest part of the work gets the best hours.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Friday: a short review</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>On Friday I look at the Sunday page and mark what moved. Usually two of three priorities did. The third one goes to next week\'s page, or I admit it was not a priority after all. Both are fine.</p>\n<!-- /wp:paragraph -->','How I plan a week of writing','One page on Sunday, three priorities and a fixed time for writing every morning. A simple system that survived a busy year.','inherit','closed','closed','','43-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',43,'http://localhost:8080/?p=81',0,'revision','',0),
(82,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>North light is cool and even. Painters love it for exactly that reason, but in a living room it can make white walls look grey and a bright room feel slightly sad, especially in winter.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>The good news: you do not need yellow walls to fix it. You need colours with a little warmth inside them, and a bit of contrast.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Start with warm whites</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Pure, cool whites turn bluish-grey in north light. Look for whites with a touch of yellow or red in the base: they read as soft cream on a grey day and as clean white when the sun is out.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Paint large swatches, at least A3, not small samples</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Look at them in the morning, at noon and in the evening</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Compare them against a sheet of printer paper to see the undertone</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Clay, ochre and terracotta</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Earthy colours are made for north-facing rooms. A clay wall behind the sofa or a soft ochre in a reading corner gives the room the warmth the light does not.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>If a colour looks almost too warm on the swatch, it will probably look right on a north wall.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Balance it with texture</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Warm colours can feel heavy if every surface is flat. Linen curtains, a wool throw, a rough ceramic lamp and some wood break up the surfaces and catch what light there is.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Light the room in layers</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Paint is only half the story. Use warm bulbs (2700 K) and at least three light sources at different heights: a ceiling light, a floor lamp and a small table lamp. In December this matters more than any paint card.</p>\n<!-- /wp:paragraph -->','Choosing warm colours for north-facing rooms','North light is cool and even. Warm whites, clay and soft ochre balance it without making the room feel dark.','inherit','closed','closed','','40-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',40,'http://localhost:8080/?p=82',0,'revision','',0),
(83,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>We set an alarm for five and walked down to the water in the dark. The fog had not lifted yet, and for the first half hour there was nothing to see but grey and the outline of the old pier.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Then, slowly, the far shore appeared. First the tops of the pines, then the hills behind them, then a line of pale pink along the ridge.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Why get up so early</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The lake in the morning is a different place from the lake at noon. No boats, no voices from the campsite, only birds and the small sounds of water against the posts. It is the closest thing to silence we have found within two hours of the city.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we brought</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A thermos of coffee and two tin cups</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A blanket to sit on, because the pier is wet</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Warm hats, even in October</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A small camera, which we mostly forgot to use</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>We stayed until the fog was gone and the first fishing boat went out. Then we walked back for breakfast, very hungry and very quiet.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Notes for next time</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Check the sunrise time the night before and arrive twenty minutes earlier: the best colours come before the sun itself. Bring gloves. And do not plan anything for the first hour after you get back.</p>\n<!-- /wp:paragraph -->','Sunrise at the lake: notes from a quiet morning','We set an alarm for five and walked down to the water. The fog lifted slowly, and for an hour nobody else was there.','inherit','closed','closed','','36-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',36,'http://localhost:8080/?p=83',0,'revision','',0),
(84,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>For two years I worked at a desk full of things that were all useful once: three notebooks, a second monitor, a lamp with a cable that never reached, a plant I forgot to water. Last spring I cleared everything off and only put back what I used that week.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What stayed</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A plain wooden table, deep enough for a notebook in front of the laptop</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>One laptop on a stand, with a separate keyboard</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A paper notebook and one pen</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A warm desk lamp that reaches the whole surface</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A glass of water</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:paragraph -->\n<p>That is the whole list. Everything else lives in a drawer or on the shelf behind me.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Light first</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The desk now faces the window from the side, so daylight comes across the table instead of into my eyes or onto the screen. In the evening the lamp takes over. I did not expect it, but this changed more than any piece of furniture.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>A clear desk does not make the work easier. It just removes the excuses.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">The ten-minute reset</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>At the end of each day I take ten minutes to put things back: papers into the tray, cups to the kitchen, the next task written on the first page of the notebook. The next morning starts with an empty table and a clear first step.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What I would change</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>I still miss a second screen for some tasks. When I need one, I plug it in for the afternoon and put it away again. A setup that can change by the day works better than a perfect one.</p>\n<!-- /wp:paragraph -->','The desk setup that helped me focus','A plain wooden table, a paper notebook and a window. What I removed from my desk mattered more than what I bought.','inherit','closed','closed','','32-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',32,'http://localhost:8080/?p=84',0,'revision','',0),
(85,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>We had no itinerary, no museum queue and no restaurant booked. Just two days of walking narrow streets, sitting in small squares and eating whatever the bakery on the corner had that morning.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Mornings: walk before the heat</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>The old town is at its best before ten. Shop owners wash the steps, the cats are still asleep in doorways and the light in the alleys is soft and golden. We walked without a map and only turned back when the street ended at the sea wall.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Afternoons: slow down on purpose</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>From one to four the town is quiet. We followed the locals: a long lunch in the shade, a nap with the shutters closed, then a coffee at a table that we kept for an hour.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>Order the dish of the day, not the tourist menu</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Carry a refillable bottle: every square has a fountain</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>Leave one afternoon completely empty</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The best moment of the trip was not on any list: an old man playing the accordion on a Sunday evening, and half the street singing along.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Evenings: one good dinner</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We picked one dinner to look forward to and let the other evening be bread, olives and tomatoes from the market on our balcony. It cost less and we remember both equally well.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What we would tell a friend</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Stay in the old town itself, even if the room is small. Walk everywhere. Do less than you think you should. The town will do the rest.</p>\n<!-- /wp:paragraph -->','A slow weekend in a Mediterranean old town','No itinerary, no museum queue: two days of walking narrow streets, long lunches and evening light on old stone.','inherit','closed','closed','','28-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',28,'http://localhost:8080/?p=85',0,'revision','',0),
(86,0,'2026-12-11 06:55:26','2026-12-11 06:55:26','<!-- wp:paragraph -->\n<p>A small room does not need fewer things so much as fewer kinds of things. When every object has its own colour, material and style, the room feels crowded long before it is full.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:paragraph -->\n<p>Here are five changes that made our 14-square-metre living room feel calm, in the order we would do them again.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">1. Choose one wall colour and one accent</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>We painted all four walls in a warm off-white and allowed one accent colour, a soft terracotta, in cushions and a vase. Everything else is wood, linen or white.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">2. Lift furniture off the floor</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A sofa on legs, a wall-mounted shelf and a side table with thin legs let you see more floor. Seeing the floor makes a room look bigger than any mirror.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">3. Hide what you do not use every day</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>Closed storage for cables, papers and chargers. Open shelves only for things you like to look at: a few books, one plant, one photo.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">4. Use a bigger rug</h2>\n<!-- /wp:heading -->\n\n<!-- wp:paragraph -->\n<p>A small rug floating in the middle cuts the room into pieces. A rug large enough for the front legs of every seat ties the whole area together.</p>\n<!-- /wp:paragraph -->\n\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">5. Light from the side, not from above</h2>\n<!-- /wp:heading -->\n\n<!-- wp:list -->\n<ul class=\"wp-block-list\"><!-- wp:list-item -->\n<li>A floor lamp next to the sofa</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>A small lamp on a shelf</li>\n<!-- /wp:list-item --><!-- wp:list-item -->\n<li>The ceiling light only for cleaning</li>\n<!-- /wp:list-item --></ul>\n<!-- /wp:list -->\n\n<!-- wp:quote -->\n<blockquote class=\"wp-block-quote\"><!-- wp:paragraph -->\n<p>The room did not get bigger. It just stopped asking for attention.</p>\n<!-- /wp:paragraph --></blockquote>\n<!-- /wp:quote -->','Five ways to make a small living room feel calm','A small room does not need fewer things so much as fewer kinds of things. Five simple changes that made ours feel twice as quiet.','inherit','closed','closed','','23-revision-v1','','','2026-12-11 06:55:26','2026-12-11 06:55:26','',23,'http://localhost:8080/?p=86',0,'revision','',0),
(87,0,'2023-05-02 16:00:00','2023-05-02 16:00:00','','post-img-5','','inherit','open','closed','','post-img-5','','','2023-05-02 16:00:00','2023-05-02 16:00:00','',36,'http://localhost:8080/sunrise-at-the-lake-notes-from-a-quiet-morning/post-img-5/',0,'attachment','image/jpeg',0),
(88,0,'2023-05-02 16:00:00','2023-05-02 16:00:00','','post-img-6','','inherit','open','closed','','post-img-6','','','2023-05-02 16:00:00','2023-05-02 16:00:00','',32,'http://localhost:8080/the-desk-setup-that-helped-me-focus/post-img-6/',0,'attachment','image/jpeg',0),
(89,0,'2023-05-02 16:00:00','2023-05-02 16:00:00','','post-img-7','','inherit','open','closed','','post-img-7','','','2023-05-02 16:00:00','2023-05-02 16:00:00','',23,'http://localhost:8080/five-ways-to-make-a-small-living-room-feel-calm/post-img-7/',0,'attachment','image/jpeg',0);
/*!40000 ALTER TABLE `wp_posts` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_term_relationships`
--

DROP TABLE IF EXISTS `wp_term_relationships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  KEY `term_taxonomy_id` (`term_taxonomy_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_relationships`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_relationships` WRITE;
/*!40000 ALTER TABLE `wp_term_relationships` DISABLE KEYS */;
INSERT INTO `wp_term_relationships` VALUES
(1,3,0),
(5,2,0),
(6,2,0),
(7,2,0),
(8,2,0),
(9,2,0),
(23,3,0),
(23,5,0),
(28,4,0),
(32,10,0),
(36,4,0),
(36,8,0),
(40,3,0),
(40,5,0),
(43,7,0),
(43,10,0),
(45,4,0),
(45,9,0);
/*!40000 ALTER TABLE `wp_term_relationships` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_term_taxonomy`
--

DROP TABLE IF EXISTS `wp_term_taxonomy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) NOT NULL DEFAULT '',
  `description` longtext NOT NULL,
  `parent` bigint(20) unsigned NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_taxonomy_id`),
  UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  KEY `taxonomy` (`taxonomy`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_term_taxonomy`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_term_taxonomy` WRITE;
/*!40000 ALTER TABLE `wp_term_taxonomy` DISABLE KEYS */;
INSERT INTO `wp_term_taxonomy` VALUES
(2,2,'nav_menu','',0,5),
(3,3,'category','',0,3),
(4,4,'category','',0,3),
(5,5,'post_tag','',0,2),
(7,7,'post_tag','',0,1),
(8,8,'post_tag','',0,1),
(9,9,'post_tag','',0,1),
(10,10,'category','',0,2);
/*!40000 ALTER TABLE `wp_term_taxonomy` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_termmeta`
--

DROP TABLE IF EXISTS `wp_termmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `term_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`meta_id`),
  KEY `term_id` (`term_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_termmeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_termmeta` WRITE;
/*!40000 ALTER TABLE `wp_termmeta` DISABLE KEYS */;
/*!40000 ALTER TABLE `wp_termmeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_terms`
--

DROP TABLE IF EXISTS `wp_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL DEFAULT '',
  `slug` varchar(200) NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0,
  PRIMARY KEY (`term_id`),
  KEY `slug` (`slug`(191)),
  KEY `name` (`name`(191))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_terms`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_terms` WRITE;
/*!40000 ALTER TABLE `wp_terms` DISABLE KEYS */;
INSERT INTO `wp_terms` VALUES
(2,'Header','header',0),
(3,'Home & Living','home-living',0),
(4,'Travel','travel',0),
(5,'Interiors','interiors',0),
(7,'Writing','writing',0),
(8,'Mornings','mornings',0),
(9,'Packing lists','packing-lists',0),
(10,'Work','work',0);
/*!40000 ALTER TABLE `wp_terms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_usermeta`
--

DROP TABLE IF EXISTS `wp_usermeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL DEFAULT 0,
  `meta_key` varchar(255) DEFAULT NULL,
  `meta_value` longtext DEFAULT NULL,
  PRIMARY KEY (`umeta_id`),
  KEY `user_id` (`user_id`),
  KEY `meta_key` (`meta_key`(191))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_usermeta`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_usermeta` WRITE;
/*!40000 ALTER TABLE `wp_usermeta` DISABLE KEYS */;
INSERT INTO `wp_usermeta` VALUES
(1,1,'nickname','Mira Holm'),
(2,1,'first_name','Mira'),
(3,1,'last_name','Holm'),
(4,1,'description','Editor of Elvinci Journal. Writes about small homes, slow travel and calm work.'),
(5,1,'rich_editing','true'),
(6,1,'syntax_highlighting','true'),
(7,1,'comment_shortcuts','false'),
(8,1,'admin_color','modern'),
(9,1,'use_ssl','0'),
(10,1,'show_admin_bar_front','true'),
(11,1,'locale',''),
(12,1,'wp_capabilities','a:1:{s:13:\"administrator\";b:1;}'),
(13,1,'wp_user_level','10'),
(14,1,'dismissed_wp_pointers',''),
(15,1,'show_welcome_panel','1'),
(19,1,'managenav-menuscolumnshidden','a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(20,1,'metaboxhidden_nav-menus','a:1:{i:0;s:12:\"add-post_tag\";}'),
(21,1,'wp_user-settings','libraryContent=browse'),
(22,1,'wp_user-settings-time','1683033211'),
(23,1,'nav_menu_recently_edited','2'),
(24,1,'wp_persisted_preferences','a:2:{s:14:\"core/edit-post\";a:3:{s:26:\"isComplementaryAreaVisible\";b:1;s:12:\"welcomeGuide\";b:0;s:10:\"openPanels\";a:6:{i:0;s:11:\"post-status\";i:1;s:14:\"featured-image\";i:2;s:23:\"taxonomy-panel-post_tag\";i:3;s:16:\"discussion-panel\";i:4;s:12:\"post-excerpt\";i:5;s:23:\"taxonomy-panel-category\";}}s:9:\"_modified\";s:24:\"2023-05-03T07:20:12.448Z\";}'),
(25,1,'closedpostboxes_toplevel_page_theme-general-settings','a:0:{}'),
(26,1,'metaboxhidden_toplevel_page_theme-general-settings','a:0:{}'),
(27,1,'meta-box-order_toplevel_page_theme-general-settings','a:2:{s:4:\"side\";s:9:\"submitdiv\";s:6:\"normal\";s:47:\"acf-group_64512bf3376e4,acf-group_6451301caa492\";}'),
(28,1,'screen_layout_toplevel_page_theme-general-settings','2'),
(31,1,'infinite_scrolling','true');
/*!40000 ALTER TABLE `wp_usermeta` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `wp_users`
--

DROP TABLE IF EXISTS `wp_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `wp_users` (
  `ID` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '',
  `user_pass` varchar(255) NOT NULL DEFAULT '',
  `user_nicename` varchar(50) NOT NULL DEFAULT '',
  `user_email` varchar(100) NOT NULL DEFAULT '',
  `user_url` varchar(100) NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) NOT NULL DEFAULT '',
  PRIMARY KEY (`ID`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`),
  KEY `user_email` (`user_email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wp_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `wp_users` WRITE;
/*!40000 ALTER TABLE `wp_users` DISABLE KEYS */;
INSERT INTO `wp_users` VALUES
(1,'admin','b897915c9ddca4d6438210c4f7d01f59','admin','admin@example.com','','2023-05-02 09:03:13','',0,'Mira Holm');
/*!40000 ALTER TABLE `wp_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed
