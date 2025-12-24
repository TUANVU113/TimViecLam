-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: timvieclam
-- ------------------------------------------------------
-- Server version	9.0.1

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
-- Table structure for table `__efmigrationshistory`
--

DROP TABLE IF EXISTS `__efmigrationshistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductVersion` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `__efmigrationshistory`
--

LOCK TABLES `__efmigrationshistory` WRITE;
/*!40000 ALTER TABLE `__efmigrationshistory` DISABLE KEYS */;
INSERT INTO `__efmigrationshistory` VALUES ('20251008201419_initDB','9.0.9'),('20251015102650_TinTuyenDung','8.0.8'),('20251016050124_Addreset','8.0.8'),('20251029083029_UpdateNoiDungHoSo','8.0.8'),('20251030050135_ThemThongTinCN','8.0.8'),('20251111092533_Add_CongViecYeuThich','8.0.8'),('20251112052553_Add_Cluster_Tables','8.0.8'),('20251115090903_Add_ID_Fields_To_NoiDungHoSo','8.0.8'),('20251115164133_AddKyNang','8.0.8'),('20251120102130_AddBangCapUpload_Fixed','8.0.8');
/*!40000 ALTER TABLE `__efmigrationshistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bangcap`
--

DROP TABLE IF EXISTS `bangcap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bangcap` (
  `bcid` int NOT NULL AUTO_INCREMENT,
  `bcName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`bcid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bangcap`
--

LOCK TABLES `bangcap` WRITE;
/*!40000 ALTER TABLE `bangcap` DISABLE KEYS */;
INSERT INTO `bangcap` VALUES (1,'Đại học'),(2,'Cao đẳng'),(3,'Tốt nghiệp THPT'),(4,'Tốt nghiệp THCS'),(5,'Cao đẳng nghề'),(6,'Thạc sĩ'),(7,'Tiến sĩ');
/*!40000 ALTER TABLE `bangcap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bangcap_upload`
--

DROP TABLE IF EXISTS `bangcap_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bangcap_upload` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `hosoID` int NOT NULL,
  `TenBangCap` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Loai` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT (_utf8mb4'BangCap'),
  `FileUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `NgayUpload` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `IX_BangCap_Upload_hosoID` (`hosoID`),
  CONSTRAINT `FK_BangCap_Upload_HoSo_hosoID` FOREIGN KEY (`hosoID`) REFERENCES `hoso` (`hsid`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bangcap_upload`
--

LOCK TABLES `bangcap_upload` WRITE;
/*!40000 ALTER TABLE `bangcap_upload` DISABLE KEYS */;
INSERT INTO `bangcap_upload` VALUES (2,8,'Ngoai Ngu','Chung Chi','/Upload/bangcap/2e768e0e-6c31-49e9-82d7-4056cc5eebab.jpg','2025-11-20 18:24:12.983116'),(3,7,'Ngoai Ngu','Chung Chi','/Upload/bangcap/102b1b0b-4574-4709-abf5-1eee4f3fcc47.jpg','2025-11-20 18:25:09.137781'),(4,5,'Cử Nhân CNTT','Bang Cap','/Upload/bangcap/9217d631-4cfa-4d24-8cff-65197d0c42de.jpg','2025-11-20 22:15:20.655563'),(5,5,'IElS ','Chung Chi','/Upload/bangcap/c22fd7d2-c7a7-4288-8639-4a20ddbdcafa.jpg','2025-11-20 22:24:25.612386'),(6,7,'IElS ','Chung Chi','/Upload/bangcap/244c47e8-7da6-4f09-be3b-e31c4281142d.jpg','2025-11-20 22:26:29.341406'),(8,21,'toeic','Ngoai Ngữ','/Upload/bangcap/c0cd1775-2aa5-4f11-a80d-2e2cd370e7d6.jpg','2025-12-02 20:37:43.162606'),(9,22,'Toeic','Ngoai Ngu','/Upload/bangcap/3bf8f6e2-13b0-4b01-b4a4-85e3d21351c4.jpg','2025-12-02 22:22:36.416945');
/*!40000 ALTER TABLE `bangcap_upload` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `baocao`
--

DROP TABLE IF EXISTS `baocao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `baocao` (
  `bcid` int NOT NULL AUTO_INCREMENT,
  `NoiDungBao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NgayBao` datetime(6) DEFAULT NULL,
  `TrangThai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`bcid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `baocao`
--

LOCK TABLES `baocao` WRITE;
/*!40000 ALTER TABLE `baocao` DISABLE KEYS */;
/*!40000 ALTER TABLE `baocao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chucdanh`
--

DROP TABLE IF EXISTS `chucdanh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chucdanh` (
  `cdid` int NOT NULL AUTO_INCREMENT,
  `cdName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`cdid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chucdanh`
--

LOCK TABLES `chucdanh` WRITE;
/*!40000 ALTER TABLE `chucdanh` DISABLE KEYS */;
INSERT INTO `chucdanh` VALUES (1,'Nhân viên'),(2,'Quản lý'),(3,'Thực tập sinh'),(4,'Mới tốt nghiệp'),(5,'Trưởng phòng'),(6,'Quản lý cấp cao'),(7,'CEO');
/*!40000 ALTER TABLE `chucdanh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `congty`
--

DROP TABLE IF EXISTS `congty`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `congty` (
  `ctid` int NOT NULL AUTO_INCREMENT,
  `ctName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DiaChi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `MieuTa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `MoHinh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `SoNhanVien` int DEFAULT NULL,
  `QuocGia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NguoiLienHe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sdtLienHe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `MaThue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sdtCongTy` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`ctid`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `congty`
--

LOCK TABLES `congty` WRITE;
/*!40000 ALTER TABLE `congty` DISABLE KEYS */;
INSERT INTO `congty` VALUES (1,'ViestunCo','140 Lê Trọng Tấn','/Upload/76ad873d-7b41-43ef-ab6d-489ffad0e75c.jpg','tuyển dụng nhân viên','Công ty THHH',10,'VietNam','CEO Nguyễn Tuấn Vũ','0923651231','8282622','0921722732'),(2,'Nha khoa Tâm Anh ','20 Hoàng Hoa Thám, Tân Bình, TP HCM','/Upload/2a28d696-6584-4a6d-990d-6da58e66136e.jpg','tuyển thực nhân viên, thực tập sinh','Công ty TNHH',1,'Việt Nam ','Quản lý Thanh Tâm','0987263573','0973625','0917283635'),(3,'Vinamilk','30 Dương Đình Hội Quận 10 ','/Upload/a35b9e2e-2b73-47e0-9d70-345a82687f2c.jpg','Tuyển nhân sự','Công ty TNHH',1,'Việt Nam','HR Nguyễn Hồng Hạnh','0911728372','0281621','0916271662'),(4,'Khai Hoan Land','22 Trần Hưng Đạo, Tòa nhà Herio, Tầng 30, Quận 8','/Upload/1d9b8b0c-2011-42e8-9566-060d144621fe.jpg','Tuyển nhân sự và quản lý ','Công ty TNHH',1,'Việt Nam','CEO Phúc','0927382617','9826372','0917283645'),(5,'Vingroup','142 Trường Chinh Tân Bình TP HCM','/Upload/f05192b6-877e-4a8c-bc63-749489744f8f.webp','Tuyển dụng BĐS, dịch vụ, bán lẻ, sản xuất, công nghiệp, tiêu dùng','Tập đoàn đa ngành',10,'Việt Nam','Chủ tịch Phạm Nhật Vượng','0918372631','9273612','0192736221'),(6,'FPT Corporation','182 Tạ Văn Vũ quận 8 TP HCM','/Upload/6f08a053-a140-4529-8ec5-e4daf41088b6.jpg','Tuyên nhân viên','Tập đoàn đa quốc gia',2,'Việt Nam','HR Phạm Băng Băng','091827253','1232124','0912637281'),(7,'Viettel','200 Lê Trong Tấn, Tân Bình','/Upload/9c2d563b-a10f-4e77-9e93-f2c73f6b9313.jpg','công ty tuyển nhân sự','Doanh nghiep',1,'Viet Nam','HR Phạm Thị Xuân','09716251','2019271','091827263'),(8,'CÔNG TY TNHH BẢO HIỂM NHÂN THỌ SUN LIFE ','190 Phạm Văn Đồng Gò vấp','/Upload/32edd854-4fc7-4cb9-a7b9-b12611c5c8b1.jpg','Tuyển nhân sự','Doanh nghiệp',2,'Việt Nam','HR Nguyễn Trâm Anh','1234212431','2345611','092536728');
/*!40000 ALTER TABLE `congty` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `congviecyeuthich`
--

DROP TABLE IF EXISTS `congviecyeuthich`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `congviecyeuthich` (
  `ungvienID` int NOT NULL,
  `tintuyenID` int NOT NULL,
  `NgayThem` date DEFAULT NULL,
  `NhaTuyenDungntdid` int DEFAULT NULL,
  PRIMARY KEY (`ungvienID`,`tintuyenID`),
  KEY `IX_CongViecYeuThich_NhaTuyenDungntdid` (`NhaTuyenDungntdid`),
  KEY `IX_CongViecYeuThich_tintuyenID` (`tintuyenID`),
  CONSTRAINT `FK_CongViecYeuThich_NhaTuyenDung_NhaTuyenDungntdid` FOREIGN KEY (`NhaTuyenDungntdid`) REFERENCES `nhatuyendung` (`ntdid`),
  CONSTRAINT `FK_CongViecYeuThich_TInTuyenDung_tintuyenID` FOREIGN KEY (`tintuyenID`) REFERENCES `tintuyendung` (`ttdid`) ON DELETE CASCADE,
  CONSTRAINT `FK_CongViecYeuThich_UngVien_ungvienID` FOREIGN KEY (`ungvienID`) REFERENCES `ungvien` (`uvid`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `congviecyeuthich`
--

LOCK TABLES `congviecyeuthich` WRITE;
/*!40000 ALTER TABLE `congviecyeuthich` DISABLE KEYS */;
INSERT INTO `congviecyeuthich` VALUES (11,5,'2025-11-11',NULL);
/*!40000 ALTER TABLE `congviecyeuthich` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoso`
--

DROP TABLE IF EXISTS `hoso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoso` (
  `hsid` int NOT NULL AUTO_INCREMENT,
  `hsName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ViTriFile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ungvienID` int DEFAULT NULL,
  PRIMARY KEY (`hsid`),
  KEY `IX_HoSo_ungvienID` (`ungvienID`),
  CONSTRAINT `FK_HoSo_UngVien_ungvienID` FOREIGN KEY (`ungvienID`) REFERENCES `ungvien` (`uvid`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoso`
--

LOCK TABLES `hoso` WRITE;
/*!40000 ALTER TABLE `hoso` DISABLE KEYS */;
INSERT INTO `hoso` VALUES (3,'Hồ Sơ Làm Việc','D:\\Khóa Luận Cử Nhân\\DoAn\\TImViecAPI\\TImViecAPI\\Upload\\16e502b2-048a-4aa7-9764-15374dd8ff38_chinh.docx',11),(4,'Ho So Du An','D:\\Khóa Luận Cử Nhân\\DoAn\\TImViecAPI\\TImViecAPI\\Upload\\4f5cb33a-16b0-4989-a587-de0ad4a0cafd_TTNT.docx',11),(5,'Ho So Du An','D:\\Khóa Luận Cử Nhân\\DoAnMoi\\DoAnMoi\\TImViecAPI\\TImViecAPI\\Upload\\498a50f3-2728-41a1-a647-cc4d1ae98ced_ĐặcTa.docx',11),(6,'CV Fullstack 2025',NULL,11),(7,'CV Fullstack 2026',NULL,12),(8,'Giảng Viên Tiếng Nhật',NULL,12),(9,'Giảng Viên Tiếng Pháp',NULL,12),(13,'HoSo3','D:\\Khóa Luận Cử Nhân\\DoAnMoi\\DoAnMoi\\TImViecAPI\\TImViecAPI\\Upload\\d7f6706f-3ce7-489e-8378-90309fcd04cd_Nguyen-Tuan-Vu-CV.pdf',19),(14,'ap12','D:\\Khóa Luận Cử Nhân\\DoAnMoi\\DoAnMoi\\TImViecAPI\\TImViecAPI\\Upload\\4380c296-b1b5-42ab-9f50-a0f59858dd02_Nguyen-Tuan-Vu-CV.pdf',19),(16,'hoso11','D:\\Khóa Luận Cử Nhân\\DoAnMoi\\DoAnMoi\\TImViecAPI\\TImViecAPI\\Upload\\552175ae-d9ab-464e-877c-c1d332c0cd6c_Nguyen-Tuan-Vu-CV.pdf',19),(17,'dd',NULL,19),(18,'Thuc Tap fontend',NULL,19),(21,'Ứng tuyển nha khoa tâm anh',NULL,13),(22,'Ho so Xin Viec 2','D:\\Khóa Luận Cử Nhân\\DoAnMoi\\DoAnMoi\\TImViecAPI\\TImViecAPI\\Upload\\0bf4a48e-64a3-417a-b494-ac33a5628b30_Nguyen-Tuan-Vu-CV.pdf',13);
/*!40000 ALTER TABLE `hoso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoso_ungtuyen`
--

DROP TABLE IF EXISTS `hoso_ungtuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoso_ungtuyen` (
  `hosoID` int NOT NULL,
  `ungtuyenID` int NOT NULL,
  PRIMARY KEY (`hosoID`,`ungtuyenID`),
  KEY `IX_HoSo_UngTuyen_ungtuyenID` (`ungtuyenID`),
  CONSTRAINT `FK_HoSo_UngTuyen_HoSo_hosoID` FOREIGN KEY (`hosoID`) REFERENCES `hoso` (`hsid`),
  CONSTRAINT `FK_HoSo_UngTuyen_UngTuyen_ungtuyenID` FOREIGN KEY (`ungtuyenID`) REFERENCES `ungtuyen` (`utid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoso_ungtuyen`
--

LOCK TABLES `hoso_ungtuyen` WRITE;
/*!40000 ALTER TABLE `hoso_ungtuyen` DISABLE KEYS */;
INSERT INTO `hoso_ungtuyen` VALUES (3,1),(4,2),(4,3),(4,4),(4,5),(7,6),(16,7),(13,8),(16,9),(13,10),(13,11),(14,12),(21,13),(22,14);
/*!40000 ALTER TABLE `hoso_ungtuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kinhnghiem`
--

DROP TABLE IF EXISTS `kinhnghiem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kinhnghiem` (
  `knid` int NOT NULL AUTO_INCREMENT,
  `knName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`knid`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kinhnghiem`
--

LOCK TABLES `kinhnghiem` WRITE;
/*!40000 ALTER TABLE `kinhnghiem` DISABLE KEYS */;
INSERT INTO `kinhnghiem` VALUES (1,'1 năm'),(2,'6 tháng'),(3,'Không cần kinh nghiệm'),(4,'2 năm'),(5,'3 năm'),(6,'5 năm'),(7,'10 năm'),(8,'3 tháng');
/*!40000 ALTER TABLE `kinhnghiem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kinhngiem`
--

DROP TABLE IF EXISTS `kinhngiem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kinhngiem` (
  `knid` int NOT NULL AUTO_INCREMENT,
  `ChucVu` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `TenCongTy` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `TGBatDau` datetime(6) DEFAULT NULL,
  `TGKetThuc` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`knid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kinhngiem`
--

LOCK TABLES `kinhngiem` WRITE;
/*!40000 ALTER TABLE `kinhngiem` DISABLE KEYS */;
/*!40000 ALTER TABLE `kinhngiem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `linhvuc`
--

DROP TABLE IF EXISTS `linhvuc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `linhvuc` (
  `lvid` int NOT NULL AUTO_INCREMENT,
  `lvName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`lvid`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `linhvuc`
--

LOCK TABLES `linhvuc` WRITE;
/*!40000 ALTER TABLE `linhvuc` DISABLE KEYS */;
INSERT INTO `linhvuc` VALUES (1,'CNTT'),(2,'Bán Hàng'),(3,'Thương mại điện tử'),(5,'Bất động sản'),(6,'Sale'),(7,'An ninh/Bảo vệ'),(8,'Bán lẻ/Bán sỉ'),(9,'Phiên dich'),(10,'Chứng khoán'),(11,'CNTT-Phần cứng/Mạng'),(12,'CNTT-Phần mềm'),(13,'Cơ khí'),(14,'Y tế'),(15,'Marketing'),(16,'Du lịch'),(17,'Giải trí'),(18,'Kế toán/Kiểm toán'),(19,'Luật'),(20,'Kiến trúc'),(21,'Ngân hàng'),(22,'Môi trường');
/*!40000 ALTER TABLE `linhvuc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loaihinhlamviec`
--

DROP TABLE IF EXISTS `loaihinhlamviec`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loaihinhlamviec` (
  `lhid` int NOT NULL AUTO_INCREMENT,
  `lhName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`lhid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loaihinhlamviec`
--

LOCK TABLES `loaihinhlamviec` WRITE;
/*!40000 ALTER TABLE `loaihinhlamviec` DISABLE KEYS */;
INSERT INTO `loaihinhlamviec` VALUES (1,'Full time'),(2,'Part time'),(3,'Làm việc tại nhà');
/*!40000 ALTER TABLE `loaihinhlamviec` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoidung`
--

DROP TABLE IF EXISTS `nguoidung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nguoidung` (
  `tkid` int NOT NULL AUTO_INCREMENT,
  `tkName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `sdt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `mail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`tkid`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoidung`
--

LOCK TABLES `nguoidung` WRITE;
/*!40000 ALTER TABLE `nguoidung` DISABLE KEYS */;
INSERT INTO `nguoidung` VALUES (1,'NguyenTuanVu','0916733546','VuDaiCa@gmial.com.com','$2a$11$YJzvIjaT.GzTxXL/fjdwwOcBqJcxVk0OeXCmxhjbqHCEa7ffNuHZ2'),(2,'Vu','8177495301','VuVu@gmail.com','$2a$11$Hk41x6X1F4zwSoV0a64LnOKIC5rtXBvD0UyVNEMRrOLdiEhoCjngG'),(3,'VuVuVu','0977654224','usaa@gmail.com','$2a$11$lOCUxzSSHmME7gnvvqG0t.6B1Nj92YQc9S7IciH23IOlebYTQJbaS'),(4,'NhuNgoc','9515559374','NhuNgoc123@example.com','$2a$11$yMnM4oKPLu2uqsUTnFxFL.arM7mjP1lruuDA3WtSAKtesoHNyu7U6'),(5,'Hunnie','0575626483','990@example.com','$2a$11$UFnSpf2/IgffBwgnw65PcO.h3HYpZLDvZNLY5LAJI0E9IQjXA2TVC'),(6,'Hunnie','0575606483','9000@example.com','$2a$11$cqlEe4BCbmpJ5pK5KifgFO9.jjfFtqa76kVD8oFbhBzEKhzTwEw6.'),(8,'Hunnie','0575606480','900@example.com','$2a$11$FwIixtB/f8sWT/ID8T4yfuxN19MxzoYl3gU2i20k7ioQ/FvOZVtiS'),(9,'Du','5760919524','888@gmail.com','$2a$11$Y5GUKsx9O5tWC677.zWo/emibEBCOhFPtHkZQmHZ3N8lLtMCIk/Uq'),(10,'Mua113','0000093433','777@gmail.com','$2a$11$zAbPjQn8nloy0QJ0.JfW4.XXVVDsTv72pIPi4gd4YC9UfN8xq1k.W'),(11,'Vu113','2180235916','666@gmail.com','$2a$11$ewtAjtGbAenS/3dkSd0zx.YrEL1KzeKIk/Tb4LIa/H2RotAqklioi'),(12,'Vu test','4069665960','tuanvu27102004@gmail.com','$2a$11$9dghIzUbP69zNDhxIQ/1ZOr1Qy/GWkPWdDdelVUZ7PtmV72CJQMvC'),(13,'Vu test 2','9754754934','ngtuanvu1151@gmail.com','$2a$11$oa99Z3qvYXZ8DSm3j5IVpO.nhJafqq7N2c3L0y0TkXzK8y/9.I6Hy'),(14,'aya','4778564238','nhungoc200103@gmail.com','$2a$11$kfXTpfM3q5PFN.X3/KCqEuO.EY6q6PdlEyPVWLEc.qmBCjv2aSXs6'),(15,'Admin','8600039503','Admin@gmail.com','$2a$11$/J0xfBRLHt3.0V07hdisvODaDycNrMjfHZvHK5NLsDWBZnGz9mF1i'),(19,'UserApp','7617289612','app123@gmail.com','$2a$11$fvghnxzr4EpNp/0XXkm7ZuIgyjNMTWTzZcKFIrPUwB3I8GkoOw0CK'),(20,'UserApp','1236547895','app12@gmail.com','$2a$11$3cz2uLm8QuYAyTpDpWt5ous6jsMeovSJiYNRdEF.G8agiIrEYAS8m'),(21,'UserApp','2548963547','ap1@gmail.com','$2a$11$7oYgKKGLHg.evuxu767ko.2GKanVA7LNQP5PvnH8.GYsqRgjL/O2S'),(22,'UserApp','1234567890','app4@gmail.com','$2a$11$4Pvub4ZZWM5b1r0CLNYKU.gCbYu7WNtGIpw2sHFp4HfBeKDCyeRXO'),(23,'app5@gmail.com','1235687952','app5@gmail.com','$2a$11$57TJ0fuSj01q8rkalb8moeNzZ54n2yZGlqh89d0M3x3tJ7j/kGGIu'),(24,'FPT','0917263547','111@gmail.com','$2a$11$38CWnhPIVZ7k6AwQp8KVNO8HcRaVpoFhBvqghY35mbnf/.gtyLFuK'),(25,'Nha khoa Tâm Anh	','0917263545','222@gmail.com','$2a$11$lOOO/nhDqNno5Xb4WbW9SOlsa2vKYAp.Vwtt1lcCD8cfxzd9hyMxa'),(26,'Vinamilk','0917263546','333@gmail.com','$2a$11$vnL/RE7VXhu3VsSkG0clwuHoPPxhI.Sp6.oU5guHzHhxrB1RacSZ.'),(27,'Khai Hoan Land	','0917263548','444@gmail.com','$2a$11$3cndRABlg3lBs.XliAYz7Orwj3HDcGX0vNfGwaWhlkVCh7ghKruY2'),(28,'Vingroup','0917263549','555@gmail.com','$2a$11$e3Zq8Q7VKDdQrQBj62QUd.AcPYi.yd9M/jQNUqa9DcLp8km7RqL7.'),(29,'viettel','0916744325','7777@gmail.com','$2a$11$hXJyAPpaqHXGglhW9vAkpOIQfzGQHIutSCQu35cLldNtXsU9raJbq'),(30,'Sun life','0916733542','8888@gmail.com','$2a$11$T.BJHwWMaReOYMbII/5.zeHqLvIHJkmRYQkewZGuy5.1ua9I39VUy');
/*!40000 ALTER TABLE `nguoidung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoidung_thongbao`
--

DROP TABLE IF EXISTS `nguoidung_thongbao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nguoidung_thongbao` (
  `nguoidungID` int NOT NULL,
  `thongbaoID` int NOT NULL,
  `DaXem` tinyint(1) NOT NULL,
  PRIMARY KEY (`nguoidungID`,`thongbaoID`),
  KEY `IX_NguoiDung_ThongBao_thongbaoID` (`thongbaoID`),
  CONSTRAINT `FK_NguoiDung_ThongBao_NguoiDung_nguoidungID` FOREIGN KEY (`nguoidungID`) REFERENCES `nguoidung` (`tkid`),
  CONSTRAINT `FK_NguoiDung_ThongBao_ThongBao_thongbaoID` FOREIGN KEY (`thongbaoID`) REFERENCES `thongbao` (`tbid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoidung_thongbao`
--

LOCK TABLES `nguoidung_thongbao` WRITE;
/*!40000 ALTER TABLE `nguoidung_thongbao` DISABLE KEYS */;
INSERT INTO `nguoidung_thongbao` VALUES (1,1,0),(1,6,0),(1,11,0),(1,17,0),(1,30,0),(1,34,0),(1,38,0),(1,42,0),(1,46,0),(1,50,0),(1,54,0),(1,58,0),(1,62,0),(1,72,0),(1,76,0),(1,80,0),(1,84,0),(1,88,0),(1,92,0),(1,96,0),(1,100,0),(1,104,0),(1,117,0),(1,122,0),(1,139,0),(1,143,0),(1,147,0),(2,2,0),(2,7,0),(2,12,0),(2,18,0),(2,31,0),(2,35,0),(2,39,0),(2,43,0),(2,47,0),(2,51,0),(2,55,0),(2,59,0),(2,63,0),(2,73,0),(2,77,0),(2,81,0),(2,85,0),(2,89,0),(2,93,0),(2,97,0),(2,101,0),(2,105,0),(2,118,0),(2,123,0),(2,140,0),(2,144,0),(2,148,0),(3,3,0),(3,8,0),(3,13,0),(3,19,0),(3,32,0),(3,36,0),(3,40,0),(3,44,0),(3,48,0),(3,52,0),(3,56,0),(3,60,0),(3,64,0),(3,74,0),(3,78,0),(3,82,0),(3,86,0),(3,90,0),(3,94,0),(3,98,0),(3,102,0),(3,106,0),(3,119,0),(3,124,0),(3,141,0),(3,145,0),(3,149,0),(9,5,0),(9,10,0),(9,15,0),(9,16,0),(9,21,0),(11,22,0),(11,23,0),(11,24,0),(11,25,0),(11,26,0),(11,27,0),(11,28,0),(12,29,0),(13,127,0),(13,128,0),(13,129,0),(13,130,0),(13,131,0),(13,132,0),(13,133,0),(13,134,0),(13,135,0),(13,136,0),(13,137,0),(13,138,0),(15,4,0),(15,9,0),(15,14,0),(15,20,0),(15,33,0),(15,37,0),(15,41,0),(15,45,0),(15,49,0),(15,53,0),(15,57,0),(15,61,0),(15,65,0),(15,75,0),(15,79,0),(15,83,0),(15,87,0),(15,91,0),(15,95,0),(15,99,0),(15,103,0),(15,107,0),(15,120,0),(15,125,0),(15,142,0),(15,146,0),(15,150,0),(19,66,0),(19,67,0),(19,68,0),(19,69,0),(19,70,0),(19,71,0),(24,108,0),(24,109,0),(24,110,0),(25,115,0),(25,116,0),(26,113,0),(26,114,0),(27,112,0),(27,126,0),(28,111,0),(28,121,0),(29,151,0),(29,152,0),(30,153,0);
/*!40000 ALTER TABLE `nguoidung_thongbao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhatuyendung`
--

DROP TABLE IF EXISTS `nhatuyendung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nhatuyendung` (
  `ntdid` int NOT NULL,
  `ntdName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ctID` int DEFAULT NULL,
  PRIMARY KEY (`ntdid`),
  KEY `IX_NhaTuyenDung_ctID` (`ctID`),
  CONSTRAINT `FK_NhaTuyenDung_CongTy_ctID` FOREIGN KEY (`ctID`) REFERENCES `congty` (`ctid`),
  CONSTRAINT `FK_NhaTuyenDung_NguoiDung_ntdid` FOREIGN KEY (`ntdid`) REFERENCES `nguoidung` (`tkid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhatuyendung`
--

LOCK TABLES `nhatuyendung` WRITE;
/*!40000 ALTER TABLE `nhatuyendung` DISABLE KEYS */;
INSERT INTO `nhatuyendung` VALUES (9,'Du',1),(10,'Tuan Vu',1),(24,'Nguyen Van B',6),(25,'Nguyen Van B',2),(26,'Nguyen Van B',3),(27,'Nguyen Van B',4),(28,'Nguyen Van B',5),(29,'Nguyên ĐÌnh Hy',7),(30,'Nguyen Trâm Anh',8);
/*!40000 ALTER TABLE `nhatuyendung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `noidung_kinhnghiem`
--

DROP TABLE IF EXISTS `noidung_kinhnghiem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `noidung_kinhnghiem` (
  `noidungID` int NOT NULL,
  `kinhnghiemID` int NOT NULL,
  PRIMARY KEY (`noidungID`,`kinhnghiemID`),
  KEY `IX_NoiDung_KinhNghiem_kinhnghiemID` (`kinhnghiemID`),
  CONSTRAINT `FK_NoiDung_KinhNghiem_KinhNgiem_kinhnghiemID` FOREIGN KEY (`kinhnghiemID`) REFERENCES `kinhngiem` (`knid`),
  CONSTRAINT `FK_NoiDung_KinhNghiem_NoiDungHoSo_noidungID` FOREIGN KEY (`noidungID`) REFERENCES `noidunghoso` (`ndid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `noidung_kinhnghiem`
--

LOCK TABLES `noidung_kinhnghiem` WRITE;
/*!40000 ALTER TABLE `noidung_kinhnghiem` DISABLE KEYS */;
/*!40000 ALTER TABLE `noidung_kinhnghiem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `noidunghoso`
--

DROP TABLE IF EXISTS `noidunghoso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `noidunghoso` (
  `ndid` int NOT NULL AUTO_INCREMENT,
  `TenUngVien` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `PhoneHoSo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `MailHoSo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `HocVan` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `hosoID` int DEFAULT NULL,
  `Avata` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ChucChi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ChucDanhID` int DEFAULT NULL,
  `LinhVucID` int DEFAULT NULL,
  `LoaiHinhLamViecID` int DEFAULT NULL,
  `MucLuong` int DEFAULT NULL,
  `MucTieu` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `NamKinhNghiemID` int DEFAULT NULL,
  `ViTriLamViecID` int DEFAULT NULL,
  `KyNang` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`ndid`),
  KEY `IX_NoiDungHoSo_hosoID` (`hosoID`),
  KEY `IX_NoiDungHoSo_ChucDanhID` (`ChucDanhID`),
  KEY `IX_NoiDungHoSo_LinhVucID` (`LinhVucID`),
  KEY `IX_NoiDungHoSo_LoaiHinhLamViecID` (`LoaiHinhLamViecID`),
  KEY `IX_NoiDungHoSo_NamKinhNghiemID` (`NamKinhNghiemID`),
  KEY `IX_NoiDungHoSo_ViTriLamViecID` (`ViTriLamViecID`),
  CONSTRAINT `FK_NoiDungHoSo_ChucDanh` FOREIGN KEY (`ChucDanhID`) REFERENCES `chucdanh` (`cdid`) ON DELETE SET NULL,
  CONSTRAINT `FK_NoiDungHoSo_HoSo` FOREIGN KEY (`hosoID`) REFERENCES `hoso` (`hsid`) ON DELETE CASCADE,
  CONSTRAINT `FK_NoiDungHoSo_KinhNghiem` FOREIGN KEY (`NamKinhNghiemID`) REFERENCES `kinhnghiem` (`knid`) ON DELETE SET NULL,
  CONSTRAINT `FK_NoiDungHoSo_LinhVuc` FOREIGN KEY (`LinhVucID`) REFERENCES `linhvuc` (`lvid`) ON DELETE SET NULL,
  CONSTRAINT `FK_NoiDungHoSo_LoaiHinhLamViec` FOREIGN KEY (`LoaiHinhLamViecID`) REFERENCES `loaihinhlamviec` (`lhid`) ON DELETE SET NULL,
  CONSTRAINT `FK_NoiDungHoSo_ViTri` FOREIGN KEY (`ViTriLamViecID`) REFERENCES `vitri` (`vtid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `noidunghoso`
--

LOCK TABLES `noidunghoso` WRITE;
/*!40000 ALTER TABLE `noidunghoso` DISABLE KEYS */;
INSERT INTO `noidunghoso` VALUES (2,'NguyenTuanVu','0916744656','ngtuanvu@gmail.com','Dai hoc',3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(3,'NguyenTuanVu','0099226677','123@gmail.com','Dai Hoc',3,'HCM',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(4,'Nguyễn Văn A','0901234567','a@gmail.com','ĐH Bách Khoa - CNTT',6,'/Upload/f646f791-079a-42cb-a2ad-cc677543cb95.jpg','Senior Developer',1,2,1,20,'Phát triển hệ thống lớn',1,1,NULL),(5,'Nguyễn Văn B','0901234562','a@gmail.com','ĐH CONG THUONG',7,'/Upload/5eb7e9f3-a553-492d-a862-20ef755c349b.jpg','Senior Developer',1,2,1,9,'Phát triển hệ thống',2,1,NULL),(6,'Nguyễn Văn D','0901234561','123123@gmail.com','Tốt nghiệp học viện Nhật Bản',8,'/Upload/bd2dbb07-6ee4-4191-afd7-28d4bfc53b1f.jpg','Toeic 990',1,2,1,9,'Phát triễn cho Cty',2,1,NULL),(7,'Nguyễn Văn H','0901234561','123123@gmail.com','Tốt nghiệp học viện Pháp',9,'/Upload/4c7b219a-1e6f-487f-811b-3c3a14f39324.jpg','Toeic 990',1,2,1,9,'Phát triễn cho Cty',2,1,NULL),(9,'aa','1235469870','1@gmail.com','a',17,'/Upload/e3bc3c4e-8795-4486-85f5-390a794e4f7a.jpg','a',1,1,1,1,'a',1,1,'a'),(10,'Nguyen Tuan Vu','0977733555','fontend@gmail.com','Sinh vien nam 3\nTruong Dai hoc Cong Thuong',18,'/Upload/6c31d747-aa0d-482a-8ea9-ddf976dde0ae.jpg','Toiec 9',3,1,2,2,'Hoc hoi ',3,1,'Thanh thao C#'),(12,'Trần Ngô Thanh Bình','0917382763','ngtuanvu1151@gmail.com','Tốt nghiệp đại học Y Khoa',21,'/Upload/44d2cc50-058a-428f-918e-6919b99c69fd.jpg','toiec 990',2,14,1,NULL,'mong muốn được ứng tuyển vị trí quản lý trong công ty ',1,1,'Thành thạo kỹ năng khám bệnh, và phẩu thuật');
/*!40000 ALTER TABLE `noidunghoso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passwordresettokens`
--

DROP TABLE IF EXISTS `passwordresettokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passwordresettokens` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TkId` int NOT NULL,
  `Token` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `IsUsed` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_PasswordResetTokens_TkId` (`TkId`),
  CONSTRAINT `FK_PasswordResetTokens_NguoiDung_TkId` FOREIGN KEY (`TkId`) REFERENCES `nguoidung` (`tkid`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passwordresettokens`
--

LOCK TABLES `passwordresettokens` WRITE;
/*!40000 ALTER TABLE `passwordresettokens` DISABLE KEYS */;
INSERT INTO `passwordresettokens` VALUES (1,12,'fc558507-9bd5-4cb3-8401-aa8c8be5906f','2025-10-16 06:11:13.818255',0),(2,12,'694c8688-4a27-40db-9a1a-871d06ba3dbd','2025-10-16 06:19:05.457034',0),(3,12,'78291118-7093-4eb1-8a76-39131e28fb21','2025-10-16 06:33:01.047707',0),(4,12,'f26789ed-5d93-4dc2-850f-cacc2219e59e','2025-10-16 06:42:16.390980',0),(5,12,'95ca2f37-146d-4460-bc24-a7291711276d','2025-10-16 07:13:57.513727',0),(6,13,'19ca91b5-2cae-40f0-b3bd-9239f9f250d5','2025-10-16 07:20:15.068427',0),(7,13,'f08bcd9b-8d4c-477f-a16a-122dfc322e3d','2025-10-16 07:21:10.346262',0),(8,13,'19d555b7-79ea-44ee-b764-a5083b44ea38','2025-10-16 07:35:54.855687',0),(9,13,'25758f4d-9ecf-4cbc-a567-082e9efbff0d','2025-10-16 07:43:35.738354',0),(10,13,'3e09a69d-e707-440b-8c23-9ab8f2c3a226','2025-10-16 07:55:02.607320',1),(11,13,'8e0f659f-0ee7-4f44-a340-2325e624ac48','2025-10-16 07:57:58.263747',0),(12,13,'4b2bbeb9-593a-4781-bd87-30e3ef782049','2025-10-22 07:45:04.174159',1),(13,14,'27addea0-4f4d-457a-8f01-561a9b9a0f05','2025-10-22 07:50:13.795903',0);
/*!40000 ALTER TABLE `passwordresettokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phucloi`
--

DROP TABLE IF EXISTS `phucloi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phucloi` (
  `plid` int NOT NULL AUTO_INCREMENT,
  `plName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`plid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phucloi`
--

LOCK TABLES `phucloi` WRITE;
/*!40000 ALTER TABLE `phucloi` DISABLE KEYS */;
/*!40000 ALTER TABLE `phucloi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thongbao`
--

DROP TABLE IF EXISTS `thongbao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thongbao` (
  `tbid` int NOT NULL AUTO_INCREMENT,
  `NoiDung` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NgayBao` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`tbid`)
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thongbao`
--

LOCK TABLES `thongbao` WRITE;
/*!40000 ALTER TABLE `thongbao` DISABLE KEYS */;
INSERT INTO `thongbao` VALUES (1,'Tin tuyển dụng mới \'tuyen Admin\' cần được duyệt.','2025-10-22 10:28:55.227502'),(2,'Tin tuyển dụng mới \'tuyen Admin\' cần được duyệt.','2025-10-22 10:28:55.277537'),(3,'Tin tuyển dụng mới \'tuyen Admin\' cần được duyệt.','2025-10-22 10:28:55.304036'),(4,'Tin tuyển dụng mới \'tuyen Admin\' cần được duyệt.','2025-10-22 10:28:55.311869'),(5,'Tin tuyển dụng \'tuyen Admin\' đã được duyệt.','2025-10-22 13:15:57.092281'),(6,'Tin tuyển dụng mới \'tuyen BackEnd\' cần được duyệt.','2025-10-22 13:37:55.650593'),(7,'Tin tuyển dụng mới \'tuyen BackEnd\' cần được duyệt.','2025-10-22 13:37:55.699087'),(8,'Tin tuyển dụng mới \'tuyen BackEnd\' cần được duyệt.','2025-10-22 13:37:55.734967'),(9,'Tin tuyển dụng mới \'tuyen BackEnd\' cần được duyệt.','2025-10-22 13:37:55.749766'),(10,'Tin tuyển dụng \'tuyen BackEnd\' đã được duyệt.','2025-10-22 13:41:04.312126'),(11,'Tin tuyển dụng mới \'tuyen Fontend\' cần được duyệt.','2025-10-22 13:51:01.492367'),(12,'Tin tuyển dụng mới \'tuyen Fontend\' cần được duyệt.','2025-10-22 13:51:01.524171'),(13,'Tin tuyển dụng mới \'tuyen Fontend\' cần được duyệt.','2025-10-22 13:51:01.542450'),(14,'Tin tuyển dụng mới \'tuyen Fontend\' cần được duyệt.','2025-10-22 13:51:01.550373'),(15,'Tin tuyển dụng \'tuyen Fontend\' đã bị từ chối. Lý do: Công ty đa cấp','2025-10-22 13:52:21.507306'),(16,'Tin tuyển dụng \'tuyen Fontend\' đã được duyệt.','2025-10-22 16:03:14.631383'),(17,'Tin tuyển dụng mới \'tuyen Data\' cần được duyệt.','2025-10-22 16:06:17.936484'),(18,'Tin tuyển dụng mới \'tuyen Data\' cần được duyệt.','2025-10-22 16:06:17.945412'),(19,'Tin tuyển dụng mới \'tuyen Data\' cần được duyệt.','2025-10-22 16:06:17.954944'),(20,'Tin tuyển dụng mới \'tuyen Data\' cần được duyệt.','2025-10-22 16:06:17.963061'),(21,'Tin tuyển dụng \'tuyen Data\' đã được duyệt.','2025-10-22 16:10:35.064817'),(22,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen Fontend\" tại ViétunCo.','2025-11-03 02:05:02.668431'),(23,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen Data\" tại ViétunCo.','2025-11-03 03:05:49.203905'),(24,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen thời vụ\" tại ViétunCo.','2025-11-03 03:07:56.649821'),(25,'Chúc mừng! Đơn ứng tuyển của bạn cho tin **\"tuyen BackEnd\"** đã được **duyệt**.','2025-11-04 00:00:00.000000'),(26,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Ok\" tại ViétunCo.','2025-11-05 00:12:26.999726'),(27,'Chúc mừng! Đơn ứng tuyển của bạn cho tin **\"tuyen Fontend\"** đã được **duyệt**.','2025-11-05 00:00:00.000000'),(28,'Rất tiếc, đơn ứng tuyển của bạn cho tin **\"tuyen Data\"** đã bị **từ chối**.','2025-11-05 00:00:00.000000'),(29,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Ok\" tại ViétunCo.','2025-11-15 17:43:11.662647'),(30,'Tin tuyển dụng mới \'Tuyển Fullstack .NET Developer\' cần được duyệt.','2025-11-16 16:44:36.696276'),(31,'Tin tuyển dụng mới \'Tuyển Fullstack .NET Developer\' cần được duyệt.','2025-11-16 16:44:36.733551'),(32,'Tin tuyển dụng mới \'Tuyển Fullstack .NET Developer\' cần được duyệt.','2025-11-16 16:44:36.750577'),(33,'Tin tuyển dụng mới \'Tuyển Fullstack .NET Developer\' cần được duyệt.','2025-11-16 16:44:36.757979'),(34,'Tin tuyển dụng mới \'Tuyển Mobile Flutter\' cần được duyệt.','2025-11-16 16:45:40.478319'),(35,'Tin tuyển dụng mới \'Tuyển Mobile Flutter\' cần được duyệt.','2025-11-16 16:45:40.486435'),(36,'Tin tuyển dụng mới \'Tuyển Mobile Flutter\' cần được duyệt.','2025-11-16 16:45:40.494713'),(37,'Tin tuyển dụng mới \'Tuyển Mobile Flutter\' cần được duyệt.','2025-11-16 16:45:40.502934'),(38,'Tin tuyển dụng mới \'Giảng Viên Tiếng Anh\' cần được duyệt.','2025-11-16 16:46:11.706401'),(39,'Tin tuyển dụng mới \'Giảng Viên Tiếng Anh\' cần được duyệt.','2025-11-16 16:46:11.714720'),(40,'Tin tuyển dụng mới \'Giảng Viên Tiếng Anh\' cần được duyệt.','2025-11-16 16:46:11.722840'),(41,'Tin tuyển dụng mới \'Giảng Viên Tiếng Anh\' cần được duyệt.','2025-11-16 16:46:11.730843'),(42,'Tin tuyển dụng mới \'Sale ô tô\' cần được duyệt.','2025-11-17 10:53:07.704544'),(43,'Tin tuyển dụng mới \'Sale ô tô\' cần được duyệt.','2025-11-17 10:53:07.746278'),(44,'Tin tuyển dụng mới \'Sale ô tô\' cần được duyệt.','2025-11-17 10:53:07.772728'),(45,'Tin tuyển dụng mới \'Sale ô tô\' cần được duyệt.','2025-11-17 10:53:07.780060'),(46,'Tin tuyển dụng mới \'Bán sản phẩm tiêu dùng\' cần được duyệt.','2025-11-17 10:56:56.279107'),(47,'Tin tuyển dụng mới \'Bán sản phẩm tiêu dùng\' cần được duyệt.','2025-11-17 10:56:56.286431'),(48,'Tin tuyển dụng mới \'Bán sản phẩm tiêu dùng\' cần được duyệt.','2025-11-17 10:56:56.293451'),(49,'Tin tuyển dụng mới \'Bán sản phẩm tiêu dùng\' cần được duyệt.','2025-11-17 10:56:56.300929'),(50,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Oto\' cần được duyệt.','2025-11-17 10:58:44.118333'),(51,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Oto\' cần được duyệt.','2025-11-17 10:58:44.127840'),(52,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Oto\' cần được duyệt.','2025-11-17 10:58:44.135388'),(53,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Oto\' cần được duyệt.','2025-11-17 10:58:44.142881'),(54,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Xe Máy\' cần được duyệt.','2025-11-17 14:03:50.562461'),(55,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Xe Máy\' cần được duyệt.','2025-11-17 14:03:50.611933'),(56,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Xe Máy\' cần được duyệt.','2025-11-17 14:03:50.635513'),(57,'Tin tuyển dụng mới \'Tuyển nhân viên sửa Xe Máy\' cần được duyệt.','2025-11-17 14:03:50.645887'),(58,'Tin tuyển dụng mới \'Nhân Viên bán sữa em bé\' cần được duyệt.','2025-11-17 14:04:24.133972'),(59,'Tin tuyển dụng mới \'Nhân Viên bán sữa em bé\' cần được duyệt.','2025-11-17 14:04:24.145541'),(60,'Tin tuyển dụng mới \'Nhân Viên bán sữa em bé\' cần được duyệt.','2025-11-17 14:04:24.156951'),(61,'Tin tuyển dụng mới \'Nhân Viên bán sữa em bé\' cần được duyệt.','2025-11-17 14:04:24.169088'),(62,'Tin tuyển dụng mới \'Tuyển BackEnd \' cần được duyệt.','2025-11-17 14:05:15.141893'),(63,'Tin tuyển dụng mới \'Tuyển BackEnd \' cần được duyệt.','2025-11-17 14:05:15.150222'),(64,'Tin tuyển dụng mới \'Tuyển BackEnd \' cần được duyệt.','2025-11-17 14:05:15.158823'),(65,'Tin tuyển dụng mới \'Tuyển BackEnd \' cần được duyệt.','2025-11-17 14:05:15.166673'),(66,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen Admin\" tại ViétunCo.','2025-11-27 17:51:41.334775'),(67,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen BackEnd\" tại ViétunCo.','2025-11-27 17:56:09.993456'),(68,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen thời vụ\" tại ViétunCo.','2025-11-29 13:56:04.092408'),(69,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Ok\" tại ViétunCo.','2025-11-29 14:11:58.416346'),(70,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"tuyen Data\" tại ViétunCo.','2025-11-30 01:46:05.897624'),(71,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Sale ô tô\" tại ViétunCo.','2025-11-30 21:32:49.373025'),(72,'Tin tuyển dụng mới \'Tuyển nhân viên bán sản phẩm công nghệ\' cần được duyệt.','2025-12-01 03:52:54.565024'),(73,'Tin tuyển dụng mới \'Tuyển nhân viên bán sản phẩm công nghệ\' cần được duyệt.','2025-12-01 03:52:54.604432'),(74,'Tin tuyển dụng mới \'Tuyển nhân viên bán sản phẩm công nghệ\' cần được duyệt.','2025-12-01 03:52:54.626596'),(75,'Tin tuyển dụng mới \'Tuyển nhân viên bán sản phẩm công nghệ\' cần được duyệt.','2025-12-01 03:52:54.635268'),(76,'Tin tuyển dụng mới \'Tuyển nhân viên kỹ thuật\' cần được duyệt.','2025-12-01 03:56:05.814636'),(77,'Tin tuyển dụng mới \'Tuyển nhân viên kỹ thuật\' cần được duyệt.','2025-12-01 03:56:05.825588'),(78,'Tin tuyển dụng mới \'Tuyển nhân viên kỹ thuật\' cần được duyệt.','2025-12-01 03:56:05.837142'),(79,'Tin tuyển dụng mới \'Tuyển nhân viên kỹ thuật\' cần được duyệt.','2025-12-01 03:56:05.847919'),(80,'Tin tuyển dụng mới \'Tuyển nhân viên Backend \' cần được duyệt.','2025-12-01 03:58:44.895316'),(81,'Tin tuyển dụng mới \'Tuyển nhân viên Backend \' cần được duyệt.','2025-12-01 03:58:44.905890'),(82,'Tin tuyển dụng mới \'Tuyển nhân viên Backend \' cần được duyệt.','2025-12-01 03:58:44.917611'),(83,'Tin tuyển dụng mới \'Tuyển nhân viên Backend \' cần được duyệt.','2025-12-01 03:58:44.926446'),(84,'Tin tuyển dụng mới \'Phụ Tá Nha Khoa\' cần được duyệt.','2025-12-01 06:30:22.646304'),(85,'Tin tuyển dụng mới \'Phụ Tá Nha Khoa\' cần được duyệt.','2025-12-01 06:30:22.684797'),(86,'Tin tuyển dụng mới \'Phụ Tá Nha Khoa\' cần được duyệt.','2025-12-01 06:30:22.703472'),(87,'Tin tuyển dụng mới \'Phụ Tá Nha Khoa\' cần được duyệt.','2025-12-01 06:30:22.715156'),(88,'Tin tuyển dụng mới \'Nhân Viên Tư Vấn Nha Khoa\' cần được duyệt.','2025-12-01 06:31:34.643716'),(89,'Tin tuyển dụng mới \'Nhân Viên Tư Vấn Nha Khoa\' cần được duyệt.','2025-12-01 06:31:34.654382'),(90,'Tin tuyển dụng mới \'Nhân Viên Tư Vấn Nha Khoa\' cần được duyệt.','2025-12-01 06:31:34.665470'),(91,'Tin tuyển dụng mới \'Nhân Viên Tư Vấn Nha Khoa\' cần được duyệt.','2025-12-01 06:31:34.673766'),(92,'Tin tuyển dụng mới \'Tài Xế Cho Ban Lãnh Đạo\' cần được duyệt.','2025-12-01 06:34:41.297816'),(93,'Tin tuyển dụng mới \'Tài Xế Cho Ban Lãnh Đạo\' cần được duyệt.','2025-12-01 06:34:41.310137'),(94,'Tin tuyển dụng mới \'Tài Xế Cho Ban Lãnh Đạo\' cần được duyệt.','2025-12-01 06:34:41.319268'),(95,'Tin tuyển dụng mới \'Tài Xế Cho Ban Lãnh Đạo\' cần được duyệt.','2025-12-01 06:34:41.328340'),(96,'Tin tuyển dụng mới \'Nhân Viên Kế Toán Nội Bộ\' cần được duyệt.','2025-12-01 06:38:11.718334'),(97,'Tin tuyển dụng mới \'Nhân Viên Kế Toán Nội Bộ\' cần được duyệt.','2025-12-01 06:38:11.728580'),(98,'Tin tuyển dụng mới \'Nhân Viên Kế Toán Nội Bộ\' cần được duyệt.','2025-12-01 06:38:11.738144'),(99,'Tin tuyển dụng mới \'Nhân Viên Kế Toán Nội Bộ\' cần được duyệt.','2025-12-01 06:38:11.748615'),(100,'Tin tuyển dụng mới \'Nhân Viên Kinh Doanh BĐS\' cần được duyệt.','2025-12-01 06:40:31.698785'),(101,'Tin tuyển dụng mới \'Nhân Viên Kinh Doanh BĐS\' cần được duyệt.','2025-12-01 06:40:31.709936'),(102,'Tin tuyển dụng mới \'Nhân Viên Kinh Doanh BĐS\' cần được duyệt.','2025-12-01 06:40:31.721926'),(103,'Tin tuyển dụng mới \'Nhân Viên Kinh Doanh BĐS\' cần được duyệt.','2025-12-01 06:40:31.734066'),(104,'Tin tuyển dụng mới \'Kỹ Sư Bảo Trì - Vận Hành\' cần được duyệt.','2025-12-01 06:43:50.573559'),(105,'Tin tuyển dụng mới \'Kỹ Sư Bảo Trì - Vận Hành\' cần được duyệt.','2025-12-01 06:43:50.584781'),(106,'Tin tuyển dụng mới \'Kỹ Sư Bảo Trì - Vận Hành\' cần được duyệt.','2025-12-01 06:43:50.596290'),(107,'Tin tuyển dụng mới \'Kỹ Sư Bảo Trì - Vận Hành\' cần được duyệt.','2025-12-01 06:43:50.604688'),(108,'Tin tuyển dụng \'Tuyển nhân viên bán sản phẩm công nghệ\' đã được duyệt.','2025-12-01 06:44:14.515215'),(109,'Tin tuyển dụng \'Tuyển nhân viên kỹ thuật\' đã được duyệt.','2025-12-01 06:44:21.617318'),(110,'Tin tuyển dụng \'Tuyển nhân viên Backend \' đã được duyệt.','2025-12-01 06:44:26.380505'),(111,'Tin tuyển dụng \'Kỹ Sư Bảo Trì - Vận Hành\' đã được duyệt.','2025-12-01 06:44:38.206625'),(112,'Tin tuyển dụng \'Nhân Viên Kinh Doanh BĐS\' đã được duyệt.','2025-12-01 06:44:44.522198'),(113,'Tin tuyển dụng \'Nhân Viên Kế Toán Nội Bộ\' đã được duyệt.','2025-12-01 06:44:51.791323'),(114,'Tin tuyển dụng \'Tài Xế Cho Ban Lãnh Đạo\' đã được duyệt.','2025-12-01 06:44:56.330875'),(115,'Tin tuyển dụng \'Nhân Viên Tư Vấn Nha Khoa\' đã được duyệt.','2025-12-01 06:45:02.411289'),(116,'Tin tuyển dụng \'Phụ Tá Nha Khoa\' đã được duyệt.','2025-12-01 06:45:06.540416'),(117,'Tin tuyển dụng mới \'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô\' cần được duyệt.','2025-12-01 06:52:25.003654'),(118,'Tin tuyển dụng mới \'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô\' cần được duyệt.','2025-12-01 06:52:25.014871'),(119,'Tin tuyển dụng mới \'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô\' cần được duyệt.','2025-12-01 06:52:25.024972'),(120,'Tin tuyển dụng mới \'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô\' cần được duyệt.','2025-12-01 06:52:25.036954'),(121,'Tin tuyển dụng \'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô\' đã được duyệt.','2025-12-01 06:52:43.780544'),(122,'Tin tuyển dụng mới \'Quản lý công trình xây dựng\' cần được duyệt.','2025-12-01 06:58:22.547615'),(123,'Tin tuyển dụng mới \'Quản lý công trình xây dựng\' cần được duyệt.','2025-12-01 06:58:22.559201'),(124,'Tin tuyển dụng mới \'Quản lý công trình xây dựng\' cần được duyệt.','2025-12-01 06:58:22.570921'),(125,'Tin tuyển dụng mới \'Quản lý công trình xây dựng\' cần được duyệt.','2025-12-01 06:58:22.582915'),(126,'Tin tuyển dụng \'Quản lý công trình xây dựng\' đã được duyệt.','2025-12-01 06:58:40.479629'),(127,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Phụ Tá Nha Khoa\" tại Nha khoa Tâm Anh .','2025-12-02 20:43:46.717327'),(128,'Bạn đã được mời **phỏng vấn** cho tin **\"Phụ Tá Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(129,'Bạn đã được mời **phỏng vấn** cho tin **\"Phụ Tá Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(130,'Bạn đã nộp đơn ứng tuyển thành công cho tin \"Nhân Viên Tư Vấn Nha Khoa\" tại Nha khoa Tâm Anh .','2025-12-02 22:22:49.620657'),(131,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(132,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(133,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(134,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(135,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(136,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(137,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(138,'Bạn đã được mời **phỏng vấn** cho tin **\"Nhân Viên Tư Vấn Nha Khoa\"**. Vui lòng kiểm tra email hoặc liên hệ nhà tuyển dụng.','2025-12-02 00:00:00.000000'),(139,'Tin tuyển dụng mới \'Tuyển Thực Tập sinh chạy quảng cáo - Marketing \' cần được duyệt.','2025-12-04 01:42:55.166026'),(140,'Tin tuyển dụng mới \'Tuyển Thực Tập sinh chạy quảng cáo - Marketing \' cần được duyệt.','2025-12-04 01:42:55.191864'),(141,'Tin tuyển dụng mới \'Tuyển Thực Tập sinh chạy quảng cáo - Marketing \' cần được duyệt.','2025-12-04 01:42:55.206563'),(142,'Tin tuyển dụng mới \'Tuyển Thực Tập sinh chạy quảng cáo - Marketing \' cần được duyệt.','2025-12-04 01:42:55.213859'),(143,'Tin tuyển dụng mới \'Tuyển AI Engineer\' cần được duyệt.','2025-12-04 01:46:14.019906'),(144,'Tin tuyển dụng mới \'Tuyển AI Engineer\' cần được duyệt.','2025-12-04 01:46:14.027312'),(145,'Tin tuyển dụng mới \'Tuyển AI Engineer\' cần được duyệt.','2025-12-04 01:46:14.033790'),(146,'Tin tuyển dụng mới \'Tuyển AI Engineer\' cần được duyệt.','2025-12-04 01:46:14.041753'),(147,'Tin tuyển dụng mới \'Chuyên Viên Tư Vấn Bảo Hiểm\' cần được duyệt.','2025-12-04 01:54:07.559650'),(148,'Tin tuyển dụng mới \'Chuyên Viên Tư Vấn Bảo Hiểm\' cần được duyệt.','2025-12-04 01:54:07.565628'),(149,'Tin tuyển dụng mới \'Chuyên Viên Tư Vấn Bảo Hiểm\' cần được duyệt.','2025-12-04 01:54:07.573593'),(150,'Tin tuyển dụng mới \'Chuyên Viên Tư Vấn Bảo Hiểm\' cần được duyệt.','2025-12-04 01:54:07.581415'),(151,'Tin tuyển dụng \'Tuyển Thực Tập sinh chạy quảng cáo - Marketing \' đã được duyệt.','2025-12-04 01:55:07.366057'),(152,'Tin tuyển dụng \'Tuyển AI Engineer\' đã được duyệt.','2025-12-04 01:55:12.799468'),(153,'Tin tuyển dụng \'Chuyên Viên Tư Vấn Bảo Hiểm\' đã được duyệt.','2025-12-04 01:55:17.762602');
/*!40000 ALTER TABLE `thongbao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thongtincanhans`
--

DROP TABLE IF EXISTS `thongtincanhans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thongtincanhans` (
  `thongtinid` int NOT NULL AUTO_INCREMENT,
  `HoVaTen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `GioiTinh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NgaySinh` datetime(6) DEFAULT NULL,
  `SDT` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `QuocGia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Tinh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Huyen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DiaChi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CCCD` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NoiSinh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ungvienID` int DEFAULT NULL,
  PRIMARY KEY (`thongtinid`),
  UNIQUE KEY `IX_thongTinCaNhans_ungvienID` (`ungvienID`),
  CONSTRAINT `FK_thongTinCaNhans_UngVien_ungvienID` FOREIGN KEY (`ungvienID`) REFERENCES `ungvien` (`uvid`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thongtincanhans`
--

LOCK TABLES `thongtincanhans` WRITE;
/*!40000 ALTER TABLE `thongtincanhans` DISABLE KEYS */;
INSERT INTO `thongtincanhans` VALUES (1,'Phuc','Nam','2024-10-30 05:41:38.792000','09992837','aa@gmail.com','VietNam','HCM','Taan Binh','140 le trong tan','060204003685','BinhThuan',11),(2,'Trương Cong Bao','Nam','2002-11-15 10:53:29.976000','0987654322','bao123@gmail.com','VN','TPHCM','tân Bình','hahskasjkad','363387302690','hu  hu',12),(4,'Nguyen Van a','Nữ','2003-01-01 00:00:00.000000','8521475698','vugyh@gmail.com','Việt Nam','Binh Thuan','Tan Binh','Phuong 13','123421367865','Huy Khem',19),(5,'Trần Ngô Thanh Bình','Nữ','2004-02-02 00:00:00.000000','0917283621','ngtuanvu1151@gmail.com','Việt Nam','Nha Trang','Quận Nguyễn Văn Trỗi','177 Nguyễn Văn Trỗi','090705447829','Nha Trang Khánh Hòa',13);
/*!40000 ALTER TABLE `thongtincanhans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tintuyendung`
--

DROP TABLE IF EXISTS `tintuyendung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tintuyendung` (
  `ttdid` int NOT NULL AUTO_INCREMENT,
  `TieuDe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `MieuTa` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `DaDuyet` tinyint(1) DEFAULT NULL,
  `TrangThai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `YeuCau` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Tuoi` int DEFAULT NULL,
  `NgayDang` datetime(6) DEFAULT NULL,
  `HanNop` datetime(6) DEFAULT NULL,
  `loaihinhID` int DEFAULT NULL,
  `chucdanhID` int DEFAULT NULL,
  `kinhnghiemID` int DEFAULT NULL,
  `bangcapID` int DEFAULT NULL,
  `linhvucIID` int DEFAULT NULL,
  `vitriID` int DEFAULT NULL,
  `nhaTuyenDungID` int DEFAULT NULL,
  `TinTuyenDung_Clusterttdid` int DEFAULT NULL,
  PRIMARY KEY (`ttdid`),
  KEY `IX_TInTuyenDung_bangcapID` (`bangcapID`),
  KEY `IX_TInTuyenDung_chucdanhID` (`chucdanhID`),
  KEY `IX_TInTuyenDung_kinhnghiemID` (`kinhnghiemID`),
  KEY `IX_TInTuyenDung_linhvucIID` (`linhvucIID`),
  KEY `IX_TInTuyenDung_loaihinhID` (`loaihinhID`),
  KEY `IX_TInTuyenDung_vitriID` (`vitriID`),
  KEY `IX_TInTuyenDung_nhaTuyenDungID` (`nhaTuyenDungID`),
  KEY `IX_TInTuyenDung_TinTuyenDung_Clusterttdid` (`TinTuyenDung_Clusterttdid`),
  CONSTRAINT `FK_TInTuyenDung_BangCap_bangcapID` FOREIGN KEY (`bangcapID`) REFERENCES `bangcap` (`bcid`),
  CONSTRAINT `FK_TInTuyenDung_ChucDanh_chucdanhID` FOREIGN KEY (`chucdanhID`) REFERENCES `chucdanh` (`cdid`),
  CONSTRAINT `FK_TInTuyenDung_KinhNghiem_kinhnghiemID` FOREIGN KEY (`kinhnghiemID`) REFERENCES `kinhnghiem` (`knid`),
  CONSTRAINT `FK_TInTuyenDung_LinhVuc_linhvucIID` FOREIGN KEY (`linhvucIID`) REFERENCES `linhvuc` (`lvid`),
  CONSTRAINT `FK_TInTuyenDung_LoaiHinhLamViec_loaihinhID` FOREIGN KEY (`loaihinhID`) REFERENCES `loaihinhlamviec` (`lhid`),
  CONSTRAINT `FK_TInTuyenDung_NhaTuyenDung_nhaTuyenDungID` FOREIGN KEY (`nhaTuyenDungID`) REFERENCES `nhatuyendung` (`ntdid`),
  CONSTRAINT `FK_TInTuyenDung_TinTuyenDung_Cluster_TinTuyenDung_Clusterttdid` FOREIGN KEY (`TinTuyenDung_Clusterttdid`) REFERENCES `tintuyendung_cluster` (`ttdid`),
  CONSTRAINT `FK_TInTuyenDung_ViTri_vitriID` FOREIGN KEY (`vitriID`) REFERENCES `vitri` (`vtid`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tintuyendung`
--

LOCK TABLES `tintuyendung` WRITE;
/*!40000 ALTER TABLE `tintuyendung` DISABLE KEYS */;
INSERT INTO `tintuyendung` VALUES (2,'tuyen thời vụ','Tốt nghiệp là được',1,'ok','2',20,'2025-10-15 22:47:48.652924','2025-10-20 15:34:14.764000',1,1,1,1,1,1,10,NULL),(3,'Ok','string',1,'string','1',1,'2025-10-19 14:40:51.040091','2025-10-19 07:40:20.089000',1,2,1,1,2,1,9,NULL),(4,'tuyen Admin','ok',1,'Đã duyệt','1',2,'2025-10-22 17:28:54.987743','2025-10-29 10:24:46.869000',1,1,1,1,1,1,9,NULL),(5,'tuyen BackEnd','lop 12',1,'Đã duyệt','1',1,'2025-10-22 20:37:55.314304','2025-10-27 13:34:52.985000',1,1,1,1,1,1,9,NULL),(6,'tuyen Fontend','Cao đẳng',1,'Đã duyệt','1',1,'2025-10-22 20:51:01.255972','2025-10-26 13:34:52.985000',1,1,1,1,1,1,9,NULL),(7,'tuyen Data','Đại học',1,'Đã duyệt','1',10,'2025-10-22 23:06:17.891400','2025-10-25 13:34:52.985000',1,1,1,1,1,1,9,NULL),(11,'Sale ô tô','Hundai, làm việc tại Đà Nẵng',0,'Đã duyệt','Toeic 990, Giao tiếp tốt',23,'2025-11-17 17:53:07.598161','2025-12-30 16:40:27.444000',1,1,2,2,6,1,9,NULL),(17,'Tuyển nhân viên bán sản phẩm công nghệ','Nhân viên tư vấn bán sản phẩm tại shop FPT \nLương cơ bản 10tr, có KPI',1,'Đã duyệt','ngoại hình dễ nhìn\ngiao tiếp tốt\ncó tinh thần cầu tiến ',20,'2025-12-01 10:52:54.513528','2026-01-10 00:00:00.000000',1,1,3,3,2,1,24,NULL),(18,'Tuyển nhân viên kỹ thuật','sửa chửa bảo, bảo trì, các sản phẩm công nghệ  tại shop\nlương cơ bản 9tr  ',1,'Đã duyệt','thành thạo kỹ thuật máy tính, lap top\ntốt nghiệp cao đẳng ',21,'2025-12-01 10:56:05.793359','2026-01-10 00:00:00.000000',1,1,2,2,11,1,24,NULL),(19,'Tuyển nhân viên Backend ','thiết kế hệ thống cho dự án của công ty\nlương cơ bản 20tr',1,'Đã duyệt','Thành thạo Java\nGiao tiếp tốt tiếng Anh',21,'2025-12-01 10:58:44.874717','2026-01-10 00:00:00.000000',1,1,1,1,1,1,24,NULL),(20,'Phụ Tá Nha Khoa','Hỗ trợ Bác sĩ trong các ca khám và điều trị cho khách hàng: niềng răng (DV chính), răng sứ, trồng răng',1,'Đã duyệt','Có kinh nghiệm phụ tá nha khoa (phục hình tổng quát và chỉnh nha) <1 năm.\nNhanh nhẹn, có khả năng xử lý tình huống linh hoạt.\nNăng động hòa đồng, chịu khó học hỏi và tiếp thu cái mới',23,'2025-12-01 13:30:22.511913','2026-10-04 00:00:00.000000',1,2,1,1,14,1,25,NULL),(21,'Nhân Viên Tư Vấn Nha Khoa','Chào đón khách\nXin thông tin khách hàng\nHướng dẫn và giúp khách hoàn thiện thủ tục thăm khám',1,'Đã duyệt','Trình độ: Tốt nghiệp Trung cấp hoặc tương đương trở lên\nChuyên ngành: Ưu tiên kinh tế, Quản Trị Kinh Doanh, Marketing, Ngoại thương ...\nKinh nghiệm: Ít nhất 1 năm kinh nghiệm làm việc ở vị trí tương đương trong lĩnh vực Hỗ trợ kinh doanh - thương mại tại các công ty chăm sóc sức khỏe – làm đẹp có quy mô lớn.',24,'2025-12-01 13:31:34.625125','2026-12-04 00:00:00.000000',1,1,1,1,2,1,25,NULL),(22,'Tài Xế Cho Ban Lãnh Đạo','Lái xe đưa đón chuyên chở Trưởng bộ phận đi công tác theo lịch\n.Lập sổ theo dõi lịch trình công tác hằng ngày.\n',1,'Đã duyệt','Nam tuổi từ 34 - 48 tuổi\nTrình độ 12 trở lên (bắt buộc)\nCao từ m65 trở lên\nNgoại hình ưu nhìn, tác phong chỉnh chu\nKhông hút thuốc, xăm hình\nCó ít nhất 6 năm kinh nghiệm lái xe, ưu tiên kinh nghiệm lái xe cho Trưởng bộ phận\nĐã từng lái các dòng xe sang (Mec, Audi, RR,...)\nSẵn sàng ngoài giờ khi có yêu cầu.',34,'2025-12-01 13:34:41.271558','2026-02-06 00:00:00.000000',1,1,6,4,7,1,26,NULL),(23,'Nhân Viên Kế Toán Nội Bộ','Phụ trách kiểm tra, nhập liệu các khoản thu chi, hoàn ứng và thanh toán hằng ngày của công ty',1,'Đã duyệt','Tốt nghiệp đại học trở lên, ưu tiên các chuyên ngành tài chính, kế toán, kiểm toán;\nCó 1–3 năm kinh nghiệm liên quan đến tài chính, ưu tiên ứng viên từng làm việc trong công ty game hoặc doanh nghiệp internet;\nHiểu rõ quy trình tài chính cơ bản và nghiệp vụ thanh toán;\nThành thạo Excel và các phần mềm văn phòng khác;\nNhạy bén với số liệu, có tinh thần trách nhiệm cao, làm việc cẩn thận, tỉ mỉ;\nCó khả năng giao tiếp tiếng Trung hoặc song ngữ Trung – Anh, có thể đọc và viết tài liệu tài chính cơ bản.',24,'2025-12-01 13:38:11.697664','2026-09-06 00:00:00.000000',1,1,4,1,10,1,26,NULL),(24,'Nhân Viên Kinh Doanh BĐS',' Tìm kiếm - tư vấn - chăm sóc khách hàng có nhu cầu về bất động sản thổ cư và dự án.',1,'Đã duyệt','- Đam mê, quan tâm đến lĩnh vực bất động sản.\n- Không yêu cầu kinh nghiệm,\n- Tinh thần học hỏi, cầu tiến và không ngại thử thách.\n- Có phương tiện đi lại, laptop/smartphone.\n- Có kinh nghiệm bán hàng kinh doanh, giao tiếp tốt là một lợi thế.',24,'2025-12-01 13:40:31.677984','2026-12-04 00:00:00.000000',1,1,1,1,5,1,27,NULL),(25,'Kỹ Sư Bảo Trì - Vận Hành','Theo dõi hoạt động thi công hằng ngày tại công trường theo bảng kế hoạch giám sát và tiến độ công trình.',1,'Đã duyệt','Tốt nghiệp Đại học, Cao đẳng các ngành: Cơ điện, Tự động hóa, Cơ khí, Cơ điện tử hoặc chuyên ngành liên quan.\nCó ít nhất 02 năm kinh nghiệm trong lĩnh vực giám sát thi công xây dựng dự án hoặc bảo trì thiết bị, máy móc vận hành hệ thống phụ trợ trong nhà máy. Ưu tiên có kinh nghiệm nhà máy thực phẩm/dược phẩm.\nKinh nghiệm sửa chữa, bảo trì nhà xưởng,thiết bị phụ trợ, máy móc phục vụ sản xuất ( ưu tiên hiểu về hệ HVAC(AHU/FCU/cleanroom), RO, xử lý nước thải... ) Hiểu biết về: quy trình vận hành bảo trì nhà xưởng thiết bị nhà máy sản xuất. Đọc hiểu bản vẽ kỹ thuật, sử dụng thành thạo các công cụ, thiết bị sửa chữa bảo trì.\nKhả năng chẩn đoán sự cố, khắc phục sự cố và thực hiện bảo trì phòng ngừa. Lập hồ sơ theo dõi bảo trì, bảo dưỡng tài sản. Báo cáo công việc theo quy định và yêu cầu của cấp trên. Giao tiếp & phối hợp liên phòng ban.\nSức khỏe tốt, sẵn sàng làm việc tại công trường, tăng ca theo tiến độ hoặc theo kế hoạch sản xuất.\nTrách nhiệm cao, kỷ luật - minh bạch - hợp tác. Chịu khó có tinh thần học hỏi và định hướng nghề nghiệp rõ ràng. Yêu thích công việc, gắn bó lâu dài với công ty.',23,'2025-12-01 13:43:50.555589','2026-10-06 00:00:00.000000',1,1,5,1,13,4,28,NULL),(26,'Thiết Kế Kỹ Thuật - Phụ Kiện Ô Tô','Vận hành máy cắt CNC.\nBáo cáo công việc theo tuần/tháng',1,'Đã duyệt','Ưu tiên ứng viên tốt nghiệp ngành thiết kế kỹ thuật, cơ khí chế tạo, công nghiệp...\nGiới tính: Nam\nKinh nghiệm kỹ thuật/thiết kế: 2- 5 năm\nƯu tiên các ứng viên có đam mê về ô tô, có khả năng sáng tạo\nSử dụng thành thạo phần mềm vẽ 2D, 3D: Autocad, Geomagic DesignX..., Các loại máy Scan 2D, 3D\nƯu tiên các ứng viên muốn tìm công việc ổn định, gắn bó lâu dài\nThu nhập từ 9- 13 triệu/tháng (Theo kinh nghiệm, năng lực)',25,'2025-12-01 13:52:24.979422','2026-02-12 00:00:00.000000',1,1,6,1,13,1,28,NULL),(27,'Quản lý công trình xây dựng','Bảo đảm an toàn đúng tiến độ',1,'Đã duyệt','Lương thỏa thuận. Tỉ mỉ',24,'2025-12-01 13:58:22.525647','2026-09-30 00:00:00.000000',1,2,5,1,5,2,27,NULL),(28,'Tuyển Thực Tập sinh chạy quảng cáo - Marketing ','Thực hiện thiết lập và vận hành các chiến dịch quảng cáo trên nền tảng Facebook, Google, TikTok...\nĐóng góp ý tưởng sáng tạo nhằm cải tiến và làm mới nội dung quảng cáo.\nTheo dõi, phân tích hiệu quả chiến dịch và lập báo cáo định kỳ hàng tuần/tháng.',1,'Đã duyệt','Tốt nghiệp hoặc đang theo học các chuyên ngành: Marketing hoặc các ngành liên quan.\nƯu tiên ứng viên có kinh nghiệm trong lĩnh vực Marketing,\nTư duy logic tốt, nhạy bén với dữ liệu, có khả năng làm việc dưới áp lực cao.\nCẩn thận, có trách nhiệm và tinh thần cầu tiến trong công việc.\nHưởng đầy đủ các chế độ lương, thưởng, phúc lợi theo quy định của pháp luật.\nCung cấp thiết bị làm việc hoặc hỗ trợ chi phí hao mòn tài sản cá nhân.',21,'2025-12-04 08:42:55.108156','2026-01-06 00:00:00.000000',1,3,3,1,15,1,29,NULL),(29,'Tuyển AI Engineer','Xây dựng và triển khai các mô hình AI/ML cho sản phẩm.\n\nThiết kế pipeline huấn luyện dữ liệu và xử lý dữ liệu thô.\n\nTối ưu mô hình để chạy nhanh và nhẹ trên server hoặc thiết bị edge.\n\nTích hợp mô hình AI vào backend hoặc ứng dụng.',1,'Đã duyệt','Lương cơ bản 15tr, kèm phụ cấp đi lại\n \nThành thạo Python (NumPy, Pandas, Scikit-learn).\n\nBiết framework AI: TensorFlow, PyTorch, Keras.\n\nNắm vững Machine Learning cơ bản: Regression, Classification, Clustering…',22,'2025-12-04 08:46:14.006831','2026-01-06 00:00:00.000000',1,1,5,1,1,1,29,NULL),(30,'Chuyên Viên Tư Vấn Bảo Hiểm','Tiếp nhận nguồn khách hàng do ngân hàng đối tác giới thiệu và tư vấn chính xác và phù hợp các giải pháp tài chính cho khách hàng thông qua các sản phẩm của Sun Life.\n',1,'Đã duyệt','Lương cơ bản 3tr, Kèm hoa hồng tính theo sản phẩm bán ra\nTốt nghiệp từ cao đẳng trở lên\nĐộ tuổi: 23-35 tuổi\nCó tối thiểu 1 năm kinh nghiệm bán hàng trong lĩnh vực Sales/ Tư vấn. Ưu tiên có kinh nghiệm BHNT/ Tài chính/ Ngân hàng.',23,'2025-12-04 08:54:07.544884','2025-01-06 00:00:00.000000',1,1,1,2,6,1,30,NULL);
/*!40000 ALTER TABLE `tintuyendung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tintuyendung_phucloi`
--

DROP TABLE IF EXISTS `tintuyendung_phucloi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tintuyendung_phucloi` (
  `tintuyendungID` int NOT NULL,
  `phucloiID` int NOT NULL,
  PRIMARY KEY (`tintuyendungID`,`phucloiID`),
  KEY `IX_TInTuyenDung_PhucLoi_phucloiID` (`phucloiID`),
  CONSTRAINT `FK_TInTuyenDung_PhucLoi_PhucLoi_phucloiID` FOREIGN KEY (`phucloiID`) REFERENCES `phucloi` (`plid`),
  CONSTRAINT `FK_TInTuyenDung_PhucLoi_TInTuyenDung_tintuyendungID` FOREIGN KEY (`tintuyendungID`) REFERENCES `tintuyendung` (`ttdid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tintuyendung_phucloi`
--

LOCK TABLES `tintuyendung_phucloi` WRITE;
/*!40000 ALTER TABLE `tintuyendung_phucloi` DISABLE KEYS */;
/*!40000 ALTER TABLE `tintuyendung_phucloi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ungtuyen`
--

DROP TABLE IF EXISTS `ungtuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ungtuyen` (
  `utid` int NOT NULL AUTO_INCREMENT,
  `NgayNop` datetime(6) DEFAULT NULL,
  `TrangThai` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tintuyendungid` int DEFAULT NULL,
  PRIMARY KEY (`utid`),
  KEY `IX_UngTuyen_tintuyendungid` (`tintuyendungid`),
  CONSTRAINT `FK_UngTuyen_TInTuyenDung_tintuyendungid` FOREIGN KEY (`tintuyendungid`) REFERENCES `tintuyendung` (`ttdid`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ungtuyen`
--

LOCK TABLES `ungtuyen` WRITE;
/*!40000 ALTER TABLE `ungtuyen` DISABLE KEYS */;
INSERT INTO `ungtuyen` VALUES (1,'2025-11-03 01:53:57.849069','Đã duyệt',5),(2,'2025-11-03 02:05:02.496658','Đã duyệt',6),(3,'2025-11-03 03:05:48.985342','Từ chối',7),(4,'2025-11-03 03:07:56.620239','Đang chờ duyệt',2),(5,'2025-11-05 00:12:26.772983','Đang chờ duyệt',3),(6,'2025-11-15 17:43:11.433443','Đang chờ duyệt',3),(7,'2025-11-27 17:51:41.016011','Đang chờ duyệt',4),(8,'2025-11-27 17:56:09.947459','Đang chờ duyệt',5),(9,'2025-11-29 13:56:03.889720','Đang chờ duyệt',2),(10,'2025-11-29 14:11:58.381530','Đang chờ duyệt',3),(11,'2025-11-30 01:46:05.632359','Đang chờ duyệt',7),(12,'2025-11-30 21:32:49.043320','Đang chờ duyệt',11),(13,'2025-12-02 20:43:46.661711','Phỏng vấn',20),(14,'2025-12-02 22:22:49.525914','Phỏng vấn',21);
/*!40000 ALTER TABLE `ungtuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ungvien`
--

DROP TABLE IF EXISTS `ungvien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ungvien` (
  `uvid` int NOT NULL,
  `uvName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NgaySinh` datetime(6) DEFAULT NULL,
  `QuocGia` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `linhvucID` int DEFAULT NULL,
  `UngVien_ClusterungvienID` int DEFAULT NULL,
  PRIMARY KEY (`uvid`),
  KEY `IX_UngVien_linhvucID` (`linhvucID`),
  KEY `IX_UngVien_UngVien_ClusterungvienID` (`UngVien_ClusterungvienID`),
  CONSTRAINT `FK_UngVien_LinhVuc_linhvucID` FOREIGN KEY (`linhvucID`) REFERENCES `linhvuc` (`lvid`),
  CONSTRAINT `FK_UngVien_NguoiDung_uvid` FOREIGN KEY (`uvid`) REFERENCES `nguoidung` (`tkid`),
  CONSTRAINT `FK_UngVien_UngVien_Cluster_UngVien_ClusterungvienID` FOREIGN KEY (`UngVien_ClusterungvienID`) REFERENCES `ungvien_cluster` (`ungvienID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ungvien`
--

LOCK TABLES `ungvien` WRITE;
/*!40000 ALTER TABLE `ungvien` DISABLE KEYS */;
INSERT INTO `ungvien` VALUES (4,NULL,NULL,NULL,NULL,NULL),(5,'Nguyễn Thị Như Ngọc','2000-10-12 00:00:00.000000','VietNam',2,NULL),(6,'Nguyễn Thị Như ','2000-10-12 00:00:00.000000','VietNam',3,NULL),(8,'Nguyễn Thị Như N ','2000-10-12 00:00:00.000000','VietNam',1,NULL),(11,'Tuan Vu','2004-10-15 16:50:49.034000','VietNam',1,NULL),(12,'Tuan Vu','2004-10-16 05:09:37.804000','VietNam',1,NULL),(13,'Tuan Vu','2003-10-16 06:17:01.353000','Viet Nam',1,NULL),(14,'Vu dai Ca','2003-10-22 06:48:13.875000','VietNam',1,NULL),(19,'Du113','2003-03-12 00:00:00.000000','Viet Nam',1,NULL),(20,'Vu Nguyen','2003-01-01 00:00:00.000000','Viet Nam',1,NULL),(21,'Nguyen Van C','2002-01-01 00:00:00.000000','Viet Nam',1,NULL),(22,'Nguyen Van D','2003-01-01 00:00:00.000000','Viet Nam',1,NULL),(23,'Nguyen Van H','2003-01-01 00:00:00.000000','Viet Nam',1,NULL);
/*!40000 ALTER TABLE `ungvien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ungvien_baocao`
--

DROP TABLE IF EXISTS `ungvien_baocao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ungvien_baocao` (
  `ungvienID` int NOT NULL,
  `baocaoID` int NOT NULL,
  PRIMARY KEY (`ungvienID`,`baocaoID`),
  KEY `IX_UngVien_BaoCao_baocaoID` (`baocaoID`),
  CONSTRAINT `FK_UngVien_BaoCao_BaoCao_baocaoID` FOREIGN KEY (`baocaoID`) REFERENCES `baocao` (`bcid`),
  CONSTRAINT `FK_UngVien_BaoCao_UngVien_ungvienID` FOREIGN KEY (`ungvienID`) REFERENCES `ungvien` (`uvid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ungvien_baocao`
--

LOCK TABLES `ungvien_baocao` WRITE;
/*!40000 ALTER TABLE `ungvien_baocao` DISABLE KEYS */;
/*!40000 ALTER TABLE `ungvien_baocao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ungvien_ungtuyen`
--

DROP TABLE IF EXISTS `ungvien_ungtuyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ungvien_ungtuyen` (
  `ungvienID` int NOT NULL,
  `ungtuyenID` int NOT NULL,
  PRIMARY KEY (`ungvienID`,`ungtuyenID`),
  KEY `IX_UngVien_UngTuyen_ungtuyenID` (`ungtuyenID`),
  CONSTRAINT `FK_UngVien_UngTuyen_UngTuyen_ungtuyenID` FOREIGN KEY (`ungtuyenID`) REFERENCES `ungtuyen` (`utid`),
  CONSTRAINT `FK_UngVien_UngTuyen_UngVien_ungvienID` FOREIGN KEY (`ungvienID`) REFERENCES `ungvien` (`uvid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ungvien_ungtuyen`
--

LOCK TABLES `ungvien_ungtuyen` WRITE;
/*!40000 ALTER TABLE `ungvien_ungtuyen` DISABLE KEYS */;
INSERT INTO `ungvien_ungtuyen` VALUES (11,1),(11,2),(11,3),(11,4),(11,5),(12,6),(19,7),(19,8),(19,9),(19,10),(19,11),(19,12),(13,13),(13,14);
/*!40000 ALTER TABLE `ungvien_ungtuyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vitri`
--

DROP TABLE IF EXISTS `vitri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vitri` (
  `vtid` int NOT NULL AUTO_INCREMENT,
  `vtName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`vtid`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vitri`
--

LOCK TABLES `vitri` WRITE;
/*!40000 ALTER TABLE `vitri` DISABLE KEYS */;
INSERT INTO `vitri` VALUES (1,'HCM'),(2,'Hà Nội'),(3,'Đà Nẵng'),(4,'Cần Thơ'),(5,'Phú Thọ'),(6,'Bắc Ninh'),(7,'Hưng Yên'),(8,'Ninh Bình'),(9,'Lâm Đồng'),(10,'Huế'),(11,'Hải Phòng'),(12,'An Giang'),(13,'Cà Mau'),(14,'Lai Châu '),(15,'Điện Biên'),(16,'Sơn La'),(17,'Thanh Hóa'),(18,'Nghệ An'),(19,'Thái Nguyên'),(20,'Quảng Trị'),(21,'Quảng Ngãi'),(22,'Khánh Hòa'),(23,'Đồng Nai'),(24,'Tây Ninh'),(25,'Vĩnh Long'),(26,'Khác');
/*!40000 ALTER TABLE `vitri` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-04  9:00:22
