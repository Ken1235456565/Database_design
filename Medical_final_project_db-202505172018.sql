-- MySQL dump 10.13  Distrib 9.2.0, for macos14.7 (arm64)
--
-- Host: localhost    Database: final_project_db
-- ------------------------------------------------------
-- Server version	9.2.0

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
-- Table structure for table `Appointment`
--

DROP TABLE IF EXISTS `Appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Appointment` (
  `appointmentId` int unsigned NOT NULL AUTO_INCREMENT,
  `patientId` int unsigned DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  `doctorId` int unsigned DEFAULT NULL,
  `appointmentDate` date DEFAULT NULL,
  `appointmentTime` time DEFAULT NULL,
  PRIMARY KEY (`appointmentId`),
  KEY `patientId` (`patientId`),
  KEY `organizationId` (`organizationId`),
  KEY `doctorId` (`doctorId`),
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`patientId`) REFERENCES `Patient` (`patientId`),
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`),
  CONSTRAINT `appointment_ibfk_3` FOREIGN KEY (`doctorId`) REFERENCES `Employee` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Appointment`
--

LOCK TABLES `Appointment` WRITE;
/*!40000 ALTER TABLE `Appointment` DISABLE KEYS */;
INSERT INTO `Appointment` VALUES (1,1,101,201,'2024-06-01','10:00:00'),(2,2,102,202,'2024-06-02','11:00:00'),(3,3,101,203,'2024-06-03','14:00:00');
/*!40000 ALTER TABLE `Appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `AuditLog`
--

DROP TABLE IF EXISTS `AuditLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AuditLog` (
  `logId` int NOT NULL AUTO_INCREMENT,
  `tableName` varchar(100) DEFAULT NULL,
  `recordId` int DEFAULT NULL,
  `changeTime` datetime DEFAULT NULL,
  `user` varchar(100) DEFAULT NULL,
  `oldValues` json DEFAULT NULL,
  `newValues` json DEFAULT NULL,
  PRIMARY KEY (`logId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AuditLog`
--

LOCK TABLES `AuditLog` WRITE;
/*!40000 ALTER TABLE `AuditLog` DISABLE KEYS */;
/*!40000 ALTER TABLE `AuditLog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ContactInfo`
--

DROP TABLE IF EXISTS `ContactInfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContactInfo` (
  `contactInfoId` int unsigned NOT NULL AUTO_INCREMENT,
  `location` varchar(255) DEFAULT NULL,
  `contactNumber` varchar(20) DEFAULT NULL,
  `contactEmail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`contactInfoId`),
  UNIQUE KEY `unique_email` (`contactEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ContactInfo`
--

LOCK TABLES `ContactInfo` WRITE;
/*!40000 ALTER TABLE `ContactInfo` DISABLE KEYS */;
INSERT INTO `ContactInfo` VALUES (101,'123 Main St, Anytown','555-1234','info@example.com'),(102,'456 Oak Ave, Othercity','555-5678','contact@hospital.org'),(103,'789 Pine Ln, Someplace','555-9012','admin@healthcare.net');
/*!40000 ALTER TABLE `ContactInfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Delivery`
--

DROP TABLE IF EXISTS `Delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Delivery` (
  `deliveryId` int unsigned NOT NULL AUTO_INCREMENT,
  `destination` varchar(255) DEFAULT NULL,
  `deliveryDate` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `notes` text,
  `driverAssignmentId` int unsigned DEFAULT NULL,
  `destinationContactId` int unsigned DEFAULT NULL,
  `destinationOrgId` int unsigned DEFAULT NULL,
  `enterpriseId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`deliveryId`),
  KEY `idx_delivery_id` (`deliveryId`),
  KEY `fk_delivery_destination_contact` (`destinationContactId`),
  KEY `fk_delivery_destination_org` (`destinationOrgId`),
  KEY `fk_delivery_enterprise` (`enterpriseId`),
  CONSTRAINT `fk_delivery_destination_contact` FOREIGN KEY (`destinationContactId`) REFERENCES `ContactInfo` (`contactInfoId`) ON DELETE SET NULL,
  CONSTRAINT `fk_delivery_destination_org` FOREIGN KEY (`destinationOrgId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL,
  CONSTRAINT `fk_delivery_enterprise` FOREIGN KEY (`enterpriseId`) REFERENCES `Enterprise` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Delivery`
--

LOCK TABLES `Delivery` WRITE;
/*!40000 ALTER TABLE `Delivery` DISABLE KEYS */;
INSERT INTO `Delivery` VALUES (1,'General Hospital','2024-06-10','In Transit','Fragile items',201,102,102,301),(2,'Clinic A','2024-06-12','Delivered','Urgent supplies',202,103,103,302),(3,'Research Lab','2024-06-15','Pending','Temperature sensitive',203,101,101,301);
/*!40000 ALTER TABLE `Delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DonatedItem`
--

DROP TABLE IF EXISTS `DonatedItem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DonatedItem` (
  `itemId` int unsigned NOT NULL AUTO_INCREMENT,
  `donationId` int unsigned DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `unitPrice` decimal(10,2) DEFAULT NULL,
  `supplyId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`itemId`),
  KEY `fk_donateditem_supply` (`supplyId`),
  CONSTRAINT `fk_donateditem_supply` FOREIGN KEY (`supplyId`) REFERENCES `SupplyItem` (`supplyId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DonatedItem`
--

LOCK TABLES `DonatedItem` WRITE;
/*!40000 ALTER TABLE `DonatedItem` DISABLE KEYS */;
INSERT INTO `DonatedItem` VALUES (1,401,'Masks',500,1.00,501),(2,401,'Gloves',1000,0.50,502),(3,402,'Sanitizer',200,2.50,503);
/*!40000 ALTER TABLE `DonatedItem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Donation`
--

DROP TABLE IF EXISTS `Donation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Donation` (
  `donationId` int unsigned NOT NULL AUTO_INCREMENT,
  `donorId` int unsigned DEFAULT NULL,
  `donationDate` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `purpose` varchar(255) DEFAULT NULL,
  `notes` text,
  `status` varchar(50) DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`donationId`),
  KEY `fk_donation_org` (`organizationId`),
  CONSTRAINT `fk_donation_org` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=404 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Donation`
--

LOCK TABLES `Donation` WRITE;
/*!40000 ALTER TABLE `Donation` DISABLE KEYS */;
INSERT INTO `Donation` VALUES (401,601,'2024-05-20',10000.00,'Medical Supplies','In support of COVID relief','Completed',102),(402,602,'2024-05-25',5000.00,'Equipment Upgrade','For new hospital wing','Pending',101),(403,603,'2024-05-30',2000.00,'Research Grant','Cancer research','Approved',103);
/*!40000 ALTER TABLE `Donation` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `before_donation_update` BEFORE UPDATE ON `donation` FOR EACH ROW BEGIN
    IF NEW.amount >= 1000 THEN
        SET NEW.status = '高价值捐赠';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Donor`
--

DROP TABLE IF EXISTS `Donor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Donor` (
  `donorId` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contactInfoId` int unsigned DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`donorId`),
  KEY `fk_donor_organization` (`organizationId`),
  CONSTRAINT `fk_donor_organization` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=604 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Donor`
--

LOCK TABLES `Donor` WRITE;
/*!40000 ALTER TABLE `Donor` DISABLE KEYS */;
INSERT INTO `Donor` VALUES (601,'ABC Foundation',101,102),(602,'XYZ Corporation',102,101),(603,'Individual Donor',103,103);
/*!40000 ALTER TABLE `Donor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DriverAssignment`
--

DROP TABLE IF EXISTS `DriverAssignment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DriverAssignment` (
  `assignmentId` int unsigned NOT NULL AUTO_INCREMENT,
  `driverName` varchar(100) DEFAULT NULL,
  `vehicleUsed` varchar(50) DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`assignmentId`),
  KEY `fk_driver_org` (`organizationId`),
  CONSTRAINT `fk_driver_org` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DriverAssignment`
--

LOCK TABLES `DriverAssignment` WRITE;
/*!40000 ALTER TABLE `DriverAssignment` DISABLE KEYS */;
INSERT INTO `DriverAssignment` VALUES (201,'John Smith','Truck A',102),(202,'Jane Doe','Van B',103),(203,'Robert Jones','Truck C',101);
/*!40000 ALTER TABLE `DriverAssignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DriverAssignment_SupplyItem`
--

DROP TABLE IF EXISTS `DriverAssignment_SupplyItem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DriverAssignment_SupplyItem` (
  `assignmentId` int unsigned NOT NULL,
  `supplyId` int unsigned NOT NULL,
  PRIMARY KEY (`assignmentId`,`supplyId`),
  KEY `fk_da_supply_supply` (`supplyId`),
  CONSTRAINT `fk_da_supply_assignment` FOREIGN KEY (`assignmentId`) REFERENCES `DriverAssignment` (`assignmentId`) ON DELETE CASCADE,
  CONSTRAINT `fk_da_supply_supply` FOREIGN KEY (`supplyId`) REFERENCES `SupplyItem` (`supplyId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DriverAssignment_SupplyItem`
--

LOCK TABLES `DriverAssignment_SupplyItem` WRITE;
/*!40000 ALTER TABLE `DriverAssignment_SupplyItem` DISABLE KEYS */;
INSERT INTO `DriverAssignment_SupplyItem` VALUES (201,501),(201,502),(202,503),(203,504);
/*!40000 ALTER TABLE `DriverAssignment_SupplyItem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `EmergencyWorkRequest`
--

DROP TABLE IF EXISTS `EmergencyWorkRequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EmergencyWorkRequest` (
  `requestId` int unsigned NOT NULL AUTO_INCREMENT,
  `requestType` varchar(100) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `priority` varchar(50) DEFAULT NULL,
  `requestDate` datetime DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `requestingOrganizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`requestId`),
  KEY `requestingOrganizationId` (`requestingOrganizationId`),
  CONSTRAINT `emergencyworkrequest_ibfk_1` FOREIGN KEY (`requestingOrganizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=704 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `EmergencyWorkRequest`
--

LOCK TABLES `EmergencyWorkRequest` WRITE;
/*!40000 ALTER TABLE `EmergencyWorkRequest` DISABLE KEYS */;
INSERT INTO `EmergencyWorkRequest` VALUES (701,'Ambulance Request','Accident Site','High','2024-06-10 08:00:00','Dispatched',101),(702,'Fire Emergency','Building Fire','Critical','2024-06-10 09:00:00','Resolved',102),(703,'Search and Rescue','Mountain Area','Medium','2024-06-10 10:00:00','Pending',103);
/*!40000 ALTER TABLE `EmergencyWorkRequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Employee`
--

DROP TABLE IF EXISTS `Employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Employee` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `phoneNumber` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Employee`
--

LOCK TABLES `Employee` WRITE;
/*!40000 ALTER TABLE `Employee` DISABLE KEYS */;
INSERT INTO `Employee` VALUES (201,'Dr. Alice Johnson','Senior Physician','Cardiology','555-1111','alice.j@hospital.org',1),(202,'Dr. Bob Williams','Surgeon','Surgery','555-2222','bob.w@hospital.org',1),(203,'Nurse Carol Davis','Registered Nurse','Emergency','555-3333','carol.d@hospital.org',1),(204,'Admin David Lee','Administrator','Management','555-4444','david.l@hospital.org',1),(205,'Tech Emily White','Technician','IT','555-5555','emily.w@hospital.org',1);
/*!40000 ALTER TABLE `Employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Enterprise`
--

DROP TABLE IF EXISTS `Enterprise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Enterprise` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` enum('Hospital','Emergency','Logistics','PublicHealth') NOT NULL,
  `description` text,
  `manager` varchar(100) DEFAULT NULL,
  `contactInfoId` int unsigned DEFAULT NULL,
  `networkBelong` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contactInfoId` (`contactInfoId`),
  KEY `networkBelong` (`networkBelong`),
  KEY `idx_enterprise_name` (`name`),
  KEY `idx_enterprise_type` (`type`),
  CONSTRAINT `enterprise_ibfk_2` FOREIGN KEY (`networkBelong`) REFERENCES `Network` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=305 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Enterprise`
--

LOCK TABLES `Enterprise` WRITE;
/*!40000 ALTER TABLE `Enterprise` DISABLE KEYS */;
INSERT INTO `Enterprise` VALUES (301,'City General Hospital','Hospital','Large city hospital','Dr. Smith',102,401),(302,'County Emergency Services','Emergency','County-wide emergency response','Chief Miller',103,402),(303,'Regional Logistics Hub','Logistics','Regional medical supply distribution','Manager Brown',101,403),(304,'State Public Health Dept','PublicHealth','State health department','Director Taylor',102,401);
/*!40000 ALTER TABLE `Enterprise` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Equipments`
--

DROP TABLE IF EXISTS `Equipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Equipments` (
  `equipmentId` int unsigned NOT NULL AUTO_INCREMENT,
  `model` varchar(100) DEFAULT NULL,
  `lifecycleInfoId` int unsigned DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`equipmentId`),
  KEY `fk_equipment_organization` (`organizationId`),
  CONSTRAINT `fk_equipment_organization` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Equipments`
--

LOCK TABLES `Equipments` WRITE;
/*!40000 ALTER TABLE `Equipments` DISABLE KEYS */;
/*!40000 ALTER TABLE `Equipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ICUbed`
--

DROP TABLE IF EXISTS `ICUbed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ICUbed` (
  `bedId` int unsigned NOT NULL AUTO_INCREMENT,
  `occupied` tinyint(1) DEFAULT '0',
  `patientId` int unsigned DEFAULT NULL,
  `admissionDate` datetime DEFAULT NULL,
  `dischargeDate` datetime DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`bedId`),
  KEY `idx_icubed_patient` (`patientId`),
  KEY `idx_icubed_id` (`bedId`),
  KEY `idx_icubed_org` (`organizationId`),
  CONSTRAINT `fk_icubed_organization` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1006 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ICUbed`
--

LOCK TABLES `ICUbed` WRITE;
/*!40000 ALTER TABLE `ICUbed` DISABLE KEYS */;
INSERT INTO `ICUbed` VALUES (1001,0,NULL,NULL,NULL,101),(1002,1,1,'2024-06-10 12:00:00',NULL,101),(1003,0,NULL,NULL,NULL,101),(1004,1,2,'2024-06-11 14:00:00','2024-06-15 10:00:00',101),(1005,0,NULL,NULL,NULL,101);
/*!40000 ALTER TABLE `ICUbed` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `before_icubed_insert` BEFORE INSERT ON `icubed` FOR EACH ROW BEGIN
    IF NEW.patientId IS NOT NULL THEN
        SET NEW.occupied = TRUE;
    ELSE
        SET NEW.occupied = FALSE;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `LifecycleInfo`
--

DROP TABLE IF EXISTS `LifecycleInfo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LifecycleInfo` (
  `lifecycleInfoId` int unsigned NOT NULL AUTO_INCREMENT,
  `purchaseDate` date DEFAULT NULL,
  `maintenanceDate` date DEFAULT NULL,
  `warrantyInformation` text,
  PRIMARY KEY (`lifecycleInfoId`)
) ENGINE=InnoDB AUTO_INCREMENT=906 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `LifecycleInfo`
--

LOCK TABLES `LifecycleInfo` WRITE;
/*!40000 ALTER TABLE `LifecycleInfo` DISABLE KEYS */;
INSERT INTO `LifecycleInfo` VALUES (901,'2020-01-15','2024-01-15','5 years warranty'),(902,'2019-05-20','2023-05-20','10 years warranty'),(903,'2021-03-10','2025-03-10','3 years warranty'),(904,'2022-07-01','2024-07-01','2 years warranty'),(905,'2023-09-25',NULL,'1 year warranty');
/*!40000 ALTER TABLE `LifecycleInfo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MedicalEntry`
--

DROP TABLE IF EXISTS `MedicalEntry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MedicalEntry` (
  `entryId` int unsigned NOT NULL AUTO_INCREMENT,
  `recordId` int unsigned DEFAULT NULL,
  `dateCreated` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `diagnosis` text,
  `treatment` text,
  `createdBy` int unsigned DEFAULT NULL,
  PRIMARY KEY (`entryId`),
  KEY `fk_medicalentry_creator` (`createdBy`),
  CONSTRAINT `fk_medicalentry_creator` FOREIGN KEY (`createdBy`) REFERENCES `UserAccount` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MedicalEntry`
--

LOCK TABLES `MedicalEntry` WRITE;
/*!40000 ALTER TABLE `MedicalEntry` DISABLE KEYS */;
INSERT INTO `MedicalEntry` VALUES (1101,1201,'2024-06-10 14:00:00','Flu symptoms','Rest and fluids',1301),(1102,1201,'2024-06-12 18:00:00','Follow-up, improved','Continue rest',1302),(1103,1202,'2024-06-11 13:00:00','Broken leg','Cast and pain medication',1303),(1104,1203,'2024-06-13 15:00:00','High fever','Antibiotics',1301),(1105,1202,'2024-06-15 20:00:00','Physical therapy','Rehab exercises',1304);
/*!40000 ALTER TABLE `MedicalEntry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MedicalRecord`
--

DROP TABLE IF EXISTS `MedicalRecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MedicalRecord` (
  `recordId` int unsigned NOT NULL AUTO_INCREMENT,
  `medicalHistory` text,
  `patientId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`recordId`),
  UNIQUE KEY `uq_medicalrecord_patient` (`patientId`),
  CONSTRAINT `fk_medicalrecord_patient` FOREIGN KEY (`patientId`) REFERENCES `Patient` (`patientId`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1206 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MedicalRecord`
--

LOCK TABLES `MedicalRecord` WRITE;
/*!40000 ALTER TABLE `MedicalRecord` DISABLE KEYS */;
INSERT INTO `MedicalRecord` VALUES (1201,'No major illnesses',1),(1202,'Childhood asthma',2),(1203,'Allergic to penicillin',3),(1204,'Hypertension',4),(1205,'Diabetes',5);
/*!40000 ALTER TABLE `MedicalRecord` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `after_medical_record_update` AFTER UPDATE ON `medicalrecord` FOR EACH ROW BEGIN
    INSERT INTO `AuditLog` (`tableName`, `recordId`, `changeTime`, `user`, `oldValues`, `newValues`)
    VALUES ('MedicalRecord', NEW.recordId, NOW(), USER(),
            JSON_OBJECT('medicalHistory', OLD.medicalHistory),
            JSON_OBJECT('medicalHistory', NEW.medicalHistory));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Network`
--

DROP TABLE IF EXISTS `Network`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Network` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` varchar(50) DEFAULT NULL,
  `description` text,
  `manager` varchar(100) DEFAULT NULL,
  `contactInfoId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contactInfoId` (`contactInfoId`),
  KEY `idx_network_name` (`name`),
  CONSTRAINT `network_ibfk_1` FOREIGN KEY (`contactInfoId`) REFERENCES `ContactInfo` (`contactInfoId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=405 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Network`
--

LOCK TABLES `Network` WRITE;
/*!40000 ALTER TABLE `Network` DISABLE KEYS */;
INSERT INTO `Network` VALUES (401,'Metro Health Network','Hospital System','Hospitals in the metro area','Dr. Lee',102),(402,'County Emergency Network','Emergency Services','Emergency services in the county','Chief Davis',103),(403,'Regional Supply Network','Logistics','Supply distribution in the region','Manager Wilson',101),(404,'State Health Network','Public Health','Public health departments in the state','Director Thomas',102);
/*!40000 ALTER TABLE `Network` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Organization`
--

DROP TABLE IF EXISTS `Organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Organization` (
  `organizationId` int unsigned NOT NULL AUTO_INCREMENT,
  `organizationName` varchar(100) NOT NULL,
  `adminEmployeeId` int unsigned DEFAULT NULL,
  `contactInfoId` int unsigned DEFAULT NULL,
  `enterpriseId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`organizationId`),
  KEY `contactInfoId` (`contactInfoId`),
  KEY `idx_organization_enterprise` (`enterpriseId`),
  KEY `fk_organization_admin` (`adminEmployeeId`),
  CONSTRAINT `fk_organization_admin` FOREIGN KEY (`adminEmployeeId`) REFERENCES `Employee` (`id`) ON DELETE SET NULL,
  CONSTRAINT `organization_ibfk_1` FOREIGN KEY (`contactInfoId`) REFERENCES `ContactInfo` (`contactInfoId`) ON DELETE SET NULL,
  CONSTRAINT `organization_ibfk_2` FOREIGN KEY (`enterpriseId`) REFERENCES `Enterprise` (`id`) ON DELETE CASCADE,
  CONSTRAINT `organization_ibfk_3` FOREIGN KEY (`adminEmployeeId`) REFERENCES `Employee` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Organization`
--

LOCK TABLES `Organization` WRITE;
/*!40000 ALTER TABLE `Organization` DISABLE KEYS */;
INSERT INTO `Organization` VALUES (101,'Central Supply Depot',204,101,303),(102,'City Medical Center',204,102,301),(103,'County Ambulance Service',204,103,302),(104,'State Health Agency',204,102,304);
/*!40000 ALTER TABLE `Organization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Patient`
--

DROP TABLE IF EXISTS `Patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Patient` (
  `patientId` int unsigned NOT NULL AUTO_INCREMENT,
  `useraccount` int unsigned DEFAULT NULL,
  `medicalRecordId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`patientId`),
  KEY `fk_patient_user` (`useraccount`),
  CONSTRAINT `fk_patient_user` FOREIGN KEY (`useraccount`) REFERENCES `UserAccount` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Patient`
--

LOCK TABLES `Patient` WRITE;
/*!40000 ALTER TABLE `Patient` DISABLE KEYS */;
INSERT INTO `Patient` VALUES (1,1301,1201),(2,1302,1202),(3,1303,1203),(4,1304,1204),(5,1305,1205);
/*!40000 ALTER TABLE `Patient` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `after_patient_insert` AFTER INSERT ON `patient` FOR EACH ROW BEGIN
    INSERT INTO `MedicalRecord` (`patientId`, `medicalHistory`) VALUES (NEW.patientId, '');
    UPDATE `Patient` SET `medicalRecordId` = LAST_INSERT_ID() WHERE `patientId` = NEW.patientId;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `Permission`
--

DROP TABLE IF EXISTS `Permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Permission` (
  `permissionId` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  PRIMARY KEY (`permissionId`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Permission`
--

LOCK TABLES `Permission` WRITE;
/*!40000 ALTER TABLE `Permission` DISABLE KEYS */;
INSERT INTO `Permission` VALUES (1,'create_patient','Allow to create new patient records'),(2,'view_medical_record','Allow to view full medical records'),(3,'edit_medical_record','Allow to edit medical records'),(4,'schedule_appointment','Allow to schedule appointments'),(5,'view_appointment_schedule','Allow to view appointment schedule'),(6,'admit_icu_patient','Allow to admit patients to ICU'),(7,'discharge_icu_patient','Allow to discharge patients from ICU'),(8,'create_supply_request','Allow to create supply requests'),(9,'approve_supply_request','Allow to approve supply requests'),(10,'manage_inventory','Allow to manage inventory'),(11,'create_delivery','Allow to create delivery records'),(12,'update_delivery_status','Allow to update delivery status'),(13,'record_donation','Allow to record donation informatio'),(14,'view_donation_history','Allow to view donation history'),(15,'assign_emergency_responder','Allow to assign emergency responders'),(16,'update_emergency_status','Allow to update emergency event status'),(17,'create_user_account','Allow to create user accounts'),(18,'assign_user_role','Allow to assign user roles');
/*!40000 ALTER TABLE `Permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role`
--

DROP TABLE IF EXISTS `Role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `isAdmin` tinyint(1) DEFAULT '0',
  `description` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role`
--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` VALUES (1,'Admin',1,'System administrator'),(2,'Doctor',0,'Medical doctor'),(3,'Nurse',0,'Registered nurse'),(4,'Staff',0,'General staff'),(5,'Manager',0,'Department manager');
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role_Permission`
--

DROP TABLE IF EXISTS `Role_Permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role_Permission` (
  `roleId` int unsigned NOT NULL,
  `permissionId` int unsigned NOT NULL,
  PRIMARY KEY (`roleId`,`permissionId`),
  KEY `fk_rolepermission_permission` (`permissionId`),
  CONSTRAINT `fk_rolepermission_permission` FOREIGN KEY (`permissionId`) REFERENCES `Permission` (`permissionId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role_Permission`
--

LOCK TABLES `Role_Permission` WRITE;
/*!40000 ALTER TABLE `Role_Permission` DISABLE KEYS */;
INSERT INTO `Role_Permission` VALUES (1,1),(1,2),(2,2),(3,2),(1,3),(2,3),(1,4),(2,4),(3,4),(1,5),(2,5),(3,5),(1,6),(2,6),(3,6),(1,7),(2,7),(3,7),(1,8),(4,8),(5,8),(1,9),(5,9),(1,10),(4,10),(5,10),(1,11),(4,11),(5,11),(1,12),(4,12),(5,12),(1,13),(1,14),(1,15),(1,16),(1,17),(1,18);
/*!40000 ALTER TABLE `Role_Permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SupplyItem`
--

DROP TABLE IF EXISTS `SupplyItem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SupplyItem` (
  `supplyId` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `type` varchar(50) DEFAULT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `unitPrice` decimal(10,2) DEFAULT NULL,
  `expirationDate` date DEFAULT NULL,
  `manufacturer` varchar(100) DEFAULT NULL,
  `vendor` varchar(100) DEFAULT NULL,
  `enterpriseId` int unsigned DEFAULT NULL,
  `lifecycleInfoId` int unsigned DEFAULT NULL,
  `itemThresholds` int unsigned DEFAULT '0',
  PRIMARY KEY (`supplyId`),
  KEY `fk_supply_enterprise` (`enterpriseId`),
  KEY `fk_supply_lifecycle` (`lifecycleInfoId`),
  CONSTRAINT `fk_supply_enterprise` FOREIGN KEY (`enterpriseId`) REFERENCES `Enterprise` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_supply_lifecycle` FOREIGN KEY (`lifecycleInfoId`) REFERENCES `LifecycleInfo` (`lifecycleInfoId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=506 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SupplyItem`
--

LOCK TABLES `SupplyItem` WRITE;
/*!40000 ALTER TABLE `SupplyItem` DISABLE KEYS */;
INSERT INTO `SupplyItem` VALUES (501,'Face Masks','Surgical masks','Medical',1000,0.50,'2025-01-01','Manufacturer A','Vendor X',303,901,100),(502,'Latex Gloves','Examination gloves','Medical',5000,0.20,'2024-12-31','Manufacturer B','Vendor Y',303,902,500),(503,'Hand Sanitizer','Alcohol-based sanitizer','Medical',200,3.00,'2025-06-30','Manufacturer C','Vendor Z',303,903,50),(504,'Bandages','Adhesive bandages','Medical',1000,1.00,'2026-01-01','Manufacturer A','Vendor X',303,904,100),(505,'Ibuprofen','Pain reliever','Pharmacy',500,5.00,'2025-12-31','Manufacturer D','Vendor W',303,905,50);
/*!40000 ALTER TABLE `SupplyItem` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `after_delivery_supply_item_insert` AFTER INSERT ON `supplyitem` FOR EACH ROW BEGIN
    UPDATE `SupplyItem` SET `quantity` = `quantity` - NEW.quantity
    WHERE `supplyId` = NEW.supplyId;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `before_delivery_supply_item_delete` BEFORE DELETE ON `supplyitem` FOR EACH ROW BEGIN
    UPDATE `SupplyItem` SET `quantity` = `quantity` + OLD.quantity
    WHERE `supplyId` = OLD.supplyId;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `UserAccount`
--

DROP TABLE IF EXISTS `UserAccount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserAccount` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `roleId` int unsigned DEFAULT NULL,
  `organizationId` int unsigned DEFAULT NULL,
  `contactInfoId` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `roleId` (`roleId`),
  KEY `organizationId` (`organizationId`),
  KEY `contactInfoId` (`contactInfoId`),
  KEY `idx_user_username` (`username`),
  CONSTRAINT `useraccount_ibfk_1` FOREIGN KEY (`roleId`) REFERENCES `Role` (`id`) ON DELETE SET NULL,
  CONSTRAINT `useraccount_ibfk_2` FOREIGN KEY (`organizationId`) REFERENCES `Organization` (`organizationId`) ON DELETE SET NULL,
  CONSTRAINT `useraccount_ibfk_3` FOREIGN KEY (`contactInfoId`) REFERENCES `ContactInfo` (`contactInfoId`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1306 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `UserAccount`
--

LOCK TABLES `UserAccount` WRITE;
/*!40000 ALTER TABLE `UserAccount` DISABLE KEYS */;
INSERT INTO `UserAccount` VALUES (1301,'john.doe','password123',2,102,101),(1302,'jane.smith','password456',3,102,102),(1303,'robert.jones','password789',2,101,103),(1304,'alice.williams','password101',3,103,101),(1305,'david.brown','password202',4,104,102);
/*!40000 ALTER TABLE `UserAccount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_activeemergencyrequests`
--

DROP TABLE IF EXISTS `vw_activeemergencyrequests`;
/*!50001 DROP VIEW IF EXISTS `vw_activeemergencyrequests`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_activeemergencyrequests` AS SELECT 
 1 AS `requestId`,
 1 AS `requestType`,
 1 AS `location`,
 1 AS `priority`,
 1 AS `requestDate`,
 1 AS `status`,
 1 AS `requestingOrganization`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_lowstocksupplies`
--

DROP TABLE IF EXISTS `vw_lowstocksupplies`;
/*!50001 DROP VIEW IF EXISTS `vw_lowstocksupplies`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_lowstocksupplies` AS SELECT 
 1 AS `supplyId`,
 1 AS `name`,
 1 AS `quantity`,
 1 AS `itemThresholds`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_patientappointmentstoday`
--

DROP TABLE IF EXISTS `vw_patientappointmentstoday`;
/*!50001 DROP VIEW IF EXISTS `vw_patientappointmentstoday`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_patientappointmentstoday` AS SELECT 
 1 AS `patientId`,
 1 AS `recordId`,
 1 AS `department`,
 1 AS `appointmentDate`,
 1 AS `appointmentTime`,
 1 AS `doctorEmployeeId`,
 1 AS `doctorPosition`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_activeemergencyrequests`
--

/*!50001 DROP VIEW IF EXISTS `vw_activeemergencyrequests`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `vw_activeemergencyrequests` AS select `ewr`.`requestId` AS `requestId`,`ewr`.`requestType` AS `requestType`,`ewr`.`location` AS `location`,`ewr`.`priority` AS `priority`,`ewr`.`requestDate` AS `requestDate`,`ewr`.`status` AS `status`,`o`.`organizationName` AS `requestingOrganization` from (`emergencyworkrequest` `ewr` join `organization` `o` on((`ewr`.`requestingOrganizationId` = `o`.`organizationId`))) where (`ewr`.`status` not in ('Completed','Cancelled')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_lowstocksupplies`
--

/*!50001 DROP VIEW IF EXISTS `vw_lowstocksupplies`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `vw_lowstocksupplies` AS select `si`.`supplyId` AS `supplyId`,`si`.`name` AS `name`,`si`.`quantity` AS `quantity`,`si`.`itemThresholds` AS `itemThresholds` from `supplyitem` `si` where (`si`.`quantity` < `si`.`itemThresholds`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_patientappointmentstoday`
--

/*!50001 DROP VIEW IF EXISTS `vw_patientappointmentstoday`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013  SQL SECURITY DEFINER */
/*!50001 VIEW `vw_patientappointmentstoday` AS select `p`.`patientId` AS `patientId`,`mr`.`recordId` AS `recordId`,`o`.`organizationName` AS `department`,`a`.`appointmentDate` AS `appointmentDate`,`a`.`appointmentTime` AS `appointmentTime`,`e`.`id` AS `doctorEmployeeId`,`e`.`position` AS `doctorPosition` from ((((`patient` `p` join `medicalrecord` `mr` on((`p`.`medicalRecordId` = `mr`.`recordId`))) join `appointment` `a` on((`p`.`patientId` = `a`.`patientId`))) join `organization` `o` on((`a`.`organizationId` = `o`.`organizationId`))) join `employee` `e` on((`a`.`doctorId` = `e`.`id`))) where (cast(`a`.`appointmentDate` as date) = curdate()) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-17 20:18:10
