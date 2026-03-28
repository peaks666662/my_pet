-- MySQL dump 10.13  Distrib 5.6.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: campus_animal_db
-- ------------------------------------------------------
-- Server version	5.6.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `adopt_agreement`
--

DROP TABLE IF EXISTS `adopt_agreement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `adopt_agreement` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '协议ID',
  `adopt_apply_id` int(11) NOT NULL COMMENT '关联领养申请ID',
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `adopter_id` int(11) NOT NULL COMMENT '领养人ID',
  `agreement_no` varchar(50) NOT NULL COMMENT '协议编号',
  `agreement_content` text COMMENT '协议内容',
  `adopter_name` varchar(50) DEFAULT NULL COMMENT '领养人姓名',
  `adopter_id_card` varchar(20) DEFAULT NULL COMMENT '领养人身份证号',
  `adopter_phone` varchar(20) DEFAULT NULL COMMENT '领养人电话',
  `adopter_address` varchar(200) DEFAULT NULL COMMENT '领养人地址',
  `station_id` int(11) DEFAULT NULL COMMENT '救助站ID',
  `station_name` varchar(100) DEFAULT NULL COMMENT '救助站名称',
  `station_contact` varchar(50) DEFAULT NULL COMMENT '救助站联系人',
  `adopter_signature` varchar(500) DEFAULT NULL COMMENT '领养人签名路径',
  `adopter_sign_time` datetime DEFAULT NULL COMMENT '领养人签署时间',
  `station_signature` varchar(500) DEFAULT NULL COMMENT '救助站签章路径',
  `station_sign_time` datetime DEFAULT NULL COMMENT '救助站签署时间',
  `agreement_status` varchar(20) DEFAULT 'DRAFT' COMMENT '协议状态：DRAFT/PENDING_SIGN/SIGNED/CANCELLED',
  `attachment_path` varchar(500) DEFAULT NULL COMMENT '附件路径',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `agreement_no` (`agreement_no`),
  KEY `idx_apply_id` (`adopt_apply_id`),
  KEY `idx_agreement_no` (`agreement_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='领养协议表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adopt_agreement`
--

LOCK TABLES `adopt_agreement` WRITE;
/*!40000 ALTER TABLE `adopt_agreement` DISABLE KEYS */;
/*!40000 ALTER TABLE `adopt_agreement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adopt_apply`
--

DROP TABLE IF EXISTS `adopt_apply`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `adopt_apply` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '申请ID',
  `user_id` int(11) NOT NULL COMMENT '申请人ID',
  `animal_id` int(11) NOT NULL COMMENT '申请领养的动物ID',
  `animal_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '动物名称',
  `apply_reason` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '领养理由',
  `apply_status` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '申请状态（待审核/已通过/已拒绝）',
  `review_opinion` text COLLATE utf8mb4_unicode_ci COMMENT '审核意见',
  `apply_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  `review_time` datetime DEFAULT NULL COMMENT '审核时间',
  `applicant_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '申请人姓名',
  `student_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学号',
  `contact_phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `contact_wechat` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信号',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '居住地址',
  `adopt_commitment` text COLLATE utf8mb4_unicode_ci COMMENT '领养承诺',
  `reviewer_id` int(11) DEFAULT NULL COMMENT '审核人ID',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_animal_id` (`animal_id`),
  KEY `idx_apply_status` (`apply_status`),
  CONSTRAINT `adopt_apply_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `adopt_apply_ibfk_2` FOREIGN KEY (`animal_id`) REFERENCES `animal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1507512322 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='领养申请表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adopt_apply`
--

LOCK TABLES `adopt_apply` WRITE;
/*!40000 ALTER TABLE `adopt_apply` DISABLE KEYS */;
INSERT INTO `adopt_apply` VALUES (-1881485311,924524545,8,NULL,'123','待审核',NULL,'2025-12-08 18:51:51',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(-1160040447,924524545,8,'收费','123','待审核',NULL,'2025-12-08 18:55:35',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(286969857,924524545,8,NULL,'123','待审核',NULL,'2025-12-08 18:52:02',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(618311682,924524545,8,'收费','123','待审核',NULL,'2025-12-09 15:41:56',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(1507512321,924524545,8,NULL,'123','待审核',NULL,'2025-12-08 18:51:45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `adopt_apply` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adopt_follow_up`
--

DROP TABLE IF EXISTS `adopt_follow_up`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `adopt_follow_up` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '回访ID',
  `adopt_apply_id` int(11) NOT NULL COMMENT '关联领养申请ID',
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `user_id` int(11) NOT NULL COMMENT '领养人ID',
  `follow_up_type` varchar(20) NOT NULL COMMENT '回访类型：ONE_WEEK/ONE_MONTH/THREE_MONTH/CUSTOM',
  `scheduled_date` date NOT NULL COMMENT '计划回访日期',
  `actual_date` date DEFAULT NULL COMMENT '实际回访日期',
  `follow_up_status` varchar(20) DEFAULT 'PENDING' COMMENT '回访状态：PENDING/COMPLETED/OVERDUE',
  `health_status` varchar(20) DEFAULT NULL COMMENT '动物健康状况：GOOD/NORMAL/POOR',
  `feeding_status` varchar(20) DEFAULT NULL COMMENT '饲养情况：EXCELLENT/GOOD/NORMAL/POOR',
  `living_environment` varchar(500) DEFAULT NULL COMMENT '居住环境描述',
  `follow_up_note` text COMMENT '回访备注',
  `photo_path` varchar(500) DEFAULT NULL COMMENT '回访照片路径',
  `operator_id` int(11) DEFAULT NULL COMMENT '操作人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_apply_id` (`adopt_apply_id`),
  KEY `idx_animal_id` (`animal_id`),
  KEY `idx_scheduled_date` (`scheduled_date`),
  KEY `idx_status` (`follow_up_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='领养回访记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adopt_follow_up`
--

LOCK TABLES `adopt_follow_up` WRITE;
/*!40000 ALTER TABLE `adopt_follow_up` DISABLE KEYS */;
/*!40000 ALTER TABLE `adopt_follow_up` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `animal` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '动物ID',
  `animal_name` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '动物昵称',
  `animal_type` varchar(10) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '动物类型（猫/狗等）',
  `breed` varchar(20) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '品种',
  `age` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄（如：3个月/2岁）',
  `gender` enum('male','female','unknown') COLLATE utf8mb4_unicode_ci DEFAULT 'unknown' COMMENT '性别：公/母/未知',
  `sterilization_status` varchar(10) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '绝育状态',
  `vaccine_status` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '疫苗情况',
  `health_status` varchar(20) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '健康状态',
  `station_id` int(11) DEFAULT NULL COMMENT '所属救助站ID（允许为空）',
  `adopt_status` varchar(10) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '领养状态',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '动物描述',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `adoption_status` int(11) DEFAULT NULL,
  `photo_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图片路径',
  `remark` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_adopt_status` (`adopt_status`),
  CONSTRAINT `animal_ibfk_1` FOREIGN KEY (`station_id`) REFERENCES `rescue_station` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='流浪动物信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'小黑','狗','中华田园猫','6个月','female','已绝育',NULL,'健康',1,'已领养','性格温顺，亲人','2025-12-05 15:38:47','2025-12-08 18:25:05',NULL,'/upload/64b760df-829e-4e55-81c1-81ec3df1a159_1595320481802616833.jpg',NULL),(2,'小白','狗','中华田园猫','6个月','female','已绝育',NULL,'健康',1,'待领养','性格温顺，亲人','2025-12-05 16:02:08','2025-12-08 18:24:37',NULL,'/upload/fe317352-c727-4479-8f9b-b30f3732b2eb_1574657200490545153.jpg',NULL),(5,'小贾','猫',NULL,'22',NULL,'已绝育',NULL,'健康',NULL,'已领养','1233','2025-12-06 13:12:05','2025-12-07 15:50:12',NULL,'/upload/3b5c23c3-cd3e-4dfb-9364-adbcfdd399d0_1574658080266780672.jpg',NULL),(6,'小贾','狗',NULL,'6个月',NULL,'已绝育',NULL,'健康',NULL,'待领养','','2025-12-08 18:26:25','2025-12-08 18:26:42',NULL,'/upload/b9336e6f-4d93-4372-b98b-c9384dfefd98_1735662234052329472.jpg',NULL),(7,'小白','猫',NULL,'6个月',NULL,'未绝育',NULL,'健康',NULL,'已领养','','2025-12-08 18:27:07','2025-12-08 18:28:20',NULL,'/upload/817a3b20-25e5-4bd9-b23f-941f98b72920_1595319959355916288.jpg',NULL),(8,'收费','猫',NULL,'22',NULL,'已绝育',NULL,'健康',NULL,'待领养','','2025-12-08 18:28:07','2025-12-08 18:28:14',NULL,'/upload/28470e79-d591-44ca-9228-be664d162d35_1595320185030443008 - 副本.jpg',NULL);
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal_medical`
--

DROP TABLE IF EXISTS `animal_medical`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `animal_medical` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `vaccine_time` datetime DEFAULT NULL COMMENT '疫苗接种时间',
  `sterilization_time` datetime DEFAULT NULL COMMENT '绝育时间',
  `illness_record` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '看病记录',
  `medicine` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用药情况',
  `diagnosis_url` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '诊断单URL',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user_id` int(11) DEFAULT NULL COMMENT '录入人ID',
  PRIMARY KEY (`id`),
  KEY `animal_id` (`animal_id`),
  CONSTRAINT `animal_medical_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal_medical`
--

LOCK TABLES `animal_medical` WRITE;
/*!40000 ALTER TABLE `animal_medical` DISABLE KEYS */;
/*!40000 ALTER TABLE `animal_medical` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal_rescue`
--

DROP TABLE IF EXISTS `animal_rescue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `animal_rescue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `finder_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发现人',
  `finder_phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发现人联系方式',
  `find_time` datetime DEFAULT NULL COMMENT '发现时间',
  `find_address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发现地点',
  `rescue_process` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '救助过程',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `create_user_id` int(11) DEFAULT NULL COMMENT '录入人ID',
  PRIMARY KEY (`id`),
  KEY `animal_id` (`animal_id`),
  CONSTRAINT `animal_rescue_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal_rescue`
--

LOCK TABLES `animal_rescue` WRITE;
/*!40000 ALTER TABLE `animal_rescue` DISABLE KEYS */;
/*!40000 ALTER TABLE `animal_rescue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal_status_log`
--

DROP TABLE IF EXISTS `animal_status_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `animal_status_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `before_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '变更前状态',
  `after_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '变更后状态',
  `change_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '变更类型：ADOPT(领养)/HEALTH(健康)/STERILIZATION(绝育)',
  `change_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `operate_user_id` int(11) DEFAULT NULL COMMENT '操作人ID',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`),
  KEY `animal_id` (`animal_id`),
  CONSTRAINT `animal_status_log_ibfk_1` FOREIGN KEY (`animal_id`) REFERENCES `animal` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal_status_log`
--

LOCK TABLES `animal_status_log` WRITE;
/*!40000 ALTER TABLE `animal_status_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `animal_status_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medical_record`
--

DROP TABLE IF EXISTS `medical_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `medical_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '医疗记录ID',
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `record_type` varchar(20) NOT NULL COMMENT '记录类型：VACCINE/TREATMENT/STERILIZATION/MEDICATION/CHECKUP',
  `record_title` varchar(100) NOT NULL COMMENT '记录标题',
  `record_date` date NOT NULL COMMENT '记录日期',
  `hospital` varchar(100) DEFAULT NULL COMMENT '医院/诊所名称',
  `doctor` varchar(50) DEFAULT NULL COMMENT '医生姓名',
  `diagnosis` text COMMENT '诊断结果',
  `treatment` text COMMENT '治疗方案',
  `medication` text COMMENT '用药情况',
  `expense` varchar(50) DEFAULT NULL COMMENT '费用',
  `prescription_path` varchar(500) DEFAULT NULL COMMENT '处方单照片路径',
  `report_path` varchar(500) DEFAULT NULL COMMENT '诊断报告路径',
  `attachment_path` varchar(500) DEFAULT NULL COMMENT '其他附件路径',
  `remark` text COMMENT '备注',
  `next_follow_up` varchar(200) DEFAULT NULL COMMENT '下次复查说明',
  `next_follow_up_date` date DEFAULT NULL COMMENT '下次复查日期',
  `operator_id` int(11) DEFAULT NULL COMMENT '记录人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_animal_id` (`animal_id`),
  KEY `idx_record_type` (`record_type`),
  KEY `idx_record_date` (`record_date`),
  KEY `idx_next_follow_up_date` (`next_follow_up_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1641787394 DEFAULT CHARSET=utf8mb4 COMMENT='医疗记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medical_record`
--

LOCK TABLES `medical_record` WRITE;
/*!40000 ALTER TABLE `medical_record` DISABLE KEYS */;
INSERT INTO `medical_record` VALUES (-967135231,8,'TREATMENT','1233221','2025-12-10','3131','3131','dddddd','aaa','aaa','313','/upload/medical/54ec0d67-fcc0-42f4-9cd2-995b6defda78_1595319959355916288.jpg','/upload/medical/7635d880-b7a5-4ea6-bbeb-18f49c1c7ed5_1595320185030443008.jpg',NULL,'aaaaaa',NULL,'2025-12-17',1243295745,'2025-12-08 20:04:36','2025-12-08 20:04:36'),(-619036670,8,'VACCINE','1233221','2025-12-05','3131','3131','','','','313',NULL,NULL,NULL,'',NULL,'2025-12-17',1243295745,'2025-12-09 15:31:11','2025-12-09 15:31:11'),(-342126591,8,'TREATMENT','1233221','2025-12-11','3131','3131','aaa','aa','aaa','313','/upload/medical/73dd4f20-8057-4ea6-b873-043e649e13c4_1595319959355916288.jpg','/upload/medical/7b0a3743-c7ed-4f09-bc14-a24a6e49bfc1_1595320185030443008 - 副本.jpg',NULL,'aaaa',NULL,'2025-12-17',1243295745,'2025-12-08 20:12:28','2025-12-08 20:12:28'),(1490698241,8,'VACCINE','aagag ','2025-12-06','3131','3131','','','','313',NULL,NULL,NULL,'',NULL,'2025-12-17',1243295745,'2025-12-09 15:32:02','2025-12-09 15:32:02'),(1494929410,8,'VACCINE','1233221','2025-12-03','3131','3131','aaa','aa','aa','313','/upload/medical/1a529a43-bbca-482b-8265-1ed1da9545a7_1595319959355916288.jpg','/upload/medical/44d2fe31-63ce-4c68-bc91-d2155ebc8d4a_1595320226969288704.jpg',NULL,'aaaa',NULL,'2025-12-17',1243295745,'2025-12-08 20:10:21','2025-12-08 20:10:21'),(1532669953,8,'TREATMENT','1233221','2025-12-02','3131','3131','','','','313',NULL,NULL,NULL,'',NULL,'2025-12-17',1243295745,'2025-12-09 15:12:49','2025-12-09 15:12:49'),(1532678145,8,'VACCINE','1233221','2025-12-03','3131','3131','aaa','aa','aa','313','/upload/medical/c97f0895-2643-445b-9381-7114f8276190_1595319959355916288.jpg','/upload/medical/6fd126de-0955-4ef0-b34c-f61b259bc0bd_1595320226969288704.jpg',NULL,'aaaa',NULL,'2025-12-17',1243295745,'2025-12-08 20:10:34','2025-12-08 20:10:34');
/*!40000 ALTER TABLE `medical_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `message`
--

DROP TABLE IF EXISTS `message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `message` (
  `user_id` int(11) DEFAULT NULL,
  `is_read` int(11) DEFAULT NULL,
  `content` int(11) DEFAULT NULL,
  `create_time` int(11) DEFAULT NULL,
  `id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `message`
--

LOCK TABLES `message` WRITE;
/*!40000 ALTER TABLE `message` DISABLE KEYS */;
/*!40000 ALTER TABLE `message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_record`
--

DROP TABLE IF EXISTS `rescue_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rescue_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '救助记录ID',
  `animal_id` int(11) DEFAULT NULL COMMENT '动物ID（救助后录入系统的动物）',
  `finder_name` varchar(50) DEFAULT NULL COMMENT '发现人姓名',
  `finder_phone` varchar(20) DEFAULT NULL COMMENT '发现人联系方式',
  `finder_student_id` varchar(20) DEFAULT NULL COMMENT '发现人学号',
  `find_time` datetime DEFAULT NULL COMMENT '发现时间',
  `find_location` varchar(200) DEFAULT NULL COMMENT '发现地点',
  `find_description` text COMMENT '发现时动物状况描述',
  `rescuer_name` varchar(50) DEFAULT NULL COMMENT '救助人姓名',
  `rescuer_phone` varchar(20) DEFAULT NULL COMMENT '救助人联系方式',
  `rescue_time` datetime DEFAULT NULL COMMENT '救助时间',
  `rescue_process` text COMMENT '救助过程描述',
  `initial_condition` varchar(200) DEFAULT NULL COMMENT '初始健康状况',
  `emergency_treatment` text COMMENT '紧急处理措施',
  `station_id` int(11) DEFAULT NULL COMMENT '送达救助站ID',
  `delivery_time` datetime DEFAULT NULL COMMENT '送达救助站时间',
  `delivery_note` varchar(500) DEFAULT NULL COMMENT '送达备注',
  `photo_path` varchar(1000) DEFAULT NULL COMMENT '救助照片路径（多个用逗号分隔）',
  `rescue_status` varchar(20) DEFAULT 'FOUND' COMMENT '救助状态：FOUND/RESCUING/DELIVERED/COMPLETED',
  `operator_id` int(11) DEFAULT NULL COMMENT '记录人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_animal_id` (`animal_id`),
  KEY `idx_station_id` (`station_id`),
  KEY `idx_rescue_status` (`rescue_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='救助记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_record`
--

LOCK TABLES `rescue_record` WRITE;
/*!40000 ALTER TABLE `rescue_record` DISABLE KEYS */;
/*!40000 ALTER TABLE `rescue_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue_station`
--

DROP TABLE IF EXISTS `rescue_station`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rescue_station` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '救助站ID',
  `station_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '救助站名称',
  `contact_person` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系人',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系电话',
  `address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '救助站地址',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='救助站信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue_station`
--

LOCK TABLES `rescue_station` WRITE;
/*!40000 ALTER TABLE `rescue_station` DISABLE KEYS */;
INSERT INTO `rescue_station` VALUES (1,'校园流浪猫救助站','李老师','13800138000','学校后勤楼101室','2025-12-05 16:02:08','2025-12-05 16:02:08');
/*!40000 ALTER TABLE `rescue_station` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_change_log`
--

DROP TABLE IF EXISTS `status_change_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `status_change_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `animal_id` int(11) NOT NULL COMMENT '动物ID',
  `change_type` varchar(20) NOT NULL COMMENT '变更类型：ADOPT_STATUS/HEALTH_STATUS/LOCATION/OTHER',
  `field_name` varchar(50) DEFAULT NULL COMMENT '变更字段名',
  `old_value` varchar(200) DEFAULT NULL COMMENT '变更前的值',
  `new_value` varchar(200) DEFAULT NULL COMMENT '变更后的值',
  `change_reason` varchar(500) DEFAULT NULL COMMENT '变更原因',
  `operator_id` int(11) DEFAULT NULL COMMENT '操作人ID',
  `operator_name` varchar(50) DEFAULT NULL COMMENT '操作人姓名',
  `operator_role` varchar(20) DEFAULT NULL COMMENT '操作人角色',
  `operator_ip` varchar(50) DEFAULT NULL COMMENT '操作人IP地址',
  `change_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '变更时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`),
  KEY `idx_animal_id` (`animal_id`),
  KEY `idx_change_type` (`change_type`),
  KEY `idx_operator_id` (`operator_id`),
  KEY `idx_change_time` (`change_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='状态变更日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_change_log`
--

LOCK TABLES `status_change_log` WRITE;
/*!40000 ALTER TABLE `status_change_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `status_change_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'visitor' COMMENT '角色：visitor/volunteer/admin/super_admin',
  `student_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学号（学生用户必填）',
  `username` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码（建议加密存储）',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `wechat` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信号',
  `station_id` int(11) DEFAULT NULL COMMENT '关联救助站ID（仅station_admin有值）',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `user_role` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'guest' COMMENT '角色：super_admin/admin/volunteer/guest',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `station_id` (`station_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`station_id`) REFERENCES `rescue_station` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2145054723 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (-1386532863,'guest','','123','123456',NULL,NULL,NULL,'2025-12-08 16:38:25','2025-12-08 16:38:25','super_admin'),(1,'student','2023001','test','123456','13800138000','test_wechat',NULL,'2025-12-05 17:37:50','2025-12-08 18:01:56','super_admin'),(2,'station_admin','admin001','admin','123456','13800138001','admin_wechat',NULL,'2025-12-05 17:37:50','2025-12-08 18:34:49','super_admin'),(656093185,'guest','','123456','123456',NULL,NULL,NULL,'2025-12-08 16:37:53','2025-12-08 16:37:53','super_admin'),(924524545,'visitor','','asd','123456',NULL,NULL,NULL,'2025-12-08 17:02:42','2025-12-08 17:02:42','guest'),(1243295745,'visitor','','qwe','123456',NULL,NULL,NULL,'2025-12-08 19:00:14','2025-12-08 19:00:14','volunteer'),(2145054722,'super_admin','','jjj','123456',NULL,NULL,NULL,'2025-12-07 15:14:12','2025-12-07 15:32:25','super_admin');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_role` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `role_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色编码：SUPER_ADMIN/ADMIN/VOLUNTEER/GUEST',
  `role_name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称：超级管理员/普通管理员/志愿者/游客',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_role_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-09 16:21:11
