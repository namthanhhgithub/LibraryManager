-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               12.0.2-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.12.0.7122
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for library_manager_db
CREATE DATABASE IF NOT EXISTS `library_manager_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `library_manager_db`;

-- Dumping structure for table library_manager_db.aspnetroleclaims
CREATE TABLE IF NOT EXISTS `aspnetroleclaims` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `RoleId` varchar(255) NOT NULL,
  `ClaimType` longtext DEFAULT NULL,
  `ClaimValue` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetRoleClaims_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetRoleClaims_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetroleclaims: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.aspnetroles
CREATE TABLE IF NOT EXISTS `aspnetroles` (
  `Id` varchar(255) NOT NULL,
  `Name` varchar(256) DEFAULT NULL,
  `NormalizedName` varchar(256) DEFAULT NULL,
  `ConcurrencyStamp` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `RoleNameIndex` (`NormalizedName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetroles: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.aspnetuserclaims
CREATE TABLE IF NOT EXISTS `aspnetuserclaims` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `UserId` varchar(255) NOT NULL,
  `ClaimType` longtext DEFAULT NULL,
  `ClaimValue` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetUserClaims_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserClaims_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetuserclaims: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.aspnetuserlogins
CREATE TABLE IF NOT EXISTS `aspnetuserlogins` (
  `LoginProvider` varchar(128) NOT NULL,
  `ProviderKey` varchar(128) NOT NULL,
  `ProviderDisplayName` longtext DEFAULT NULL,
  `UserId` varchar(255) NOT NULL,
  PRIMARY KEY (`LoginProvider`,`ProviderKey`),
  KEY `IX_AspNetUserLogins_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserLogins_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetuserlogins: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.aspnetuserroles
CREATE TABLE IF NOT EXISTS `aspnetuserroles` (
  `UserId` varchar(255) NOT NULL,
  `RoleId` varchar(255) NOT NULL,
  PRIMARY KEY (`UserId`,`RoleId`),
  KEY `IX_AspNetUserRoles_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetUserRoles_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_AspNetUserRoles_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetuserroles: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.aspnetusers
CREATE TABLE IF NOT EXISTS `aspnetusers` (
  `Id` varchar(255) NOT NULL,
  `UserName` varchar(256) DEFAULT NULL,
  `NormalizedUserName` varchar(256) DEFAULT NULL,
  `Email` varchar(256) DEFAULT NULL,
  `NormalizedEmail` varchar(256) DEFAULT NULL,
  `EmailConfirmed` tinyint(1) NOT NULL,
  `PasswordHash` longtext DEFAULT NULL,
  `SecurityStamp` longtext DEFAULT NULL,
  `ConcurrencyStamp` longtext DEFAULT NULL,
  `PhoneNumber` longtext DEFAULT NULL,
  `PhoneNumberConfirmed` tinyint(1) NOT NULL,
  `TwoFactorEnabled` tinyint(1) NOT NULL,
  `LockoutEnd` datetime(6) DEFAULT NULL,
  `LockoutEnabled` tinyint(1) NOT NULL,
  `AccessFailedCount` int(11) NOT NULL,
  `Balance` decimal(18,2) NOT NULL DEFAULT 0.00,
  `isAdmin` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UserNameIndex` (`NormalizedUserName`),
  KEY `EmailIndex` (`NormalizedEmail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetusers: ~1 rows (approximately)
INSERT INTO `aspnetusers` (`Id`, `UserName`, `NormalizedUserName`, `Email`, `NormalizedEmail`, `EmailConfirmed`, `PasswordHash`, `SecurityStamp`, `ConcurrencyStamp`, `PhoneNumber`, `PhoneNumberConfirmed`, `TwoFactorEnabled`, `LockoutEnd`, `LockoutEnabled`, `AccessFailedCount`, `Balance`, `isAdmin`) VALUES
	('29f27144-7716-4772-8671-865641c6da4f', 'user2@gmail.com', 'USER2@GMAIL.COM', 'user2@gmail.com', 'USER2@GMAIL.COM', 0, 'AQAAAAIAAYagAAAAED/YGheArFf6pYI3wAwLxHpBHAFCGcbadVoIqin6BwD8LngJIe0n4lmBr9fn/0LByg==', '7ESDXXSZMKIBDUCFPNUCWR7AB7JGUYS2', '0eb92740-1e3d-42a4-b36f-60e812fc0f5f', NULL, 0, 0, NULL, 1, 0, -1245131230.00, 0),
	('826a70de-628f-49b6-b006-89929630872b', 'user1@gmail.com', 'USER1@GMAIL.COM', 'user1@gmail.com', 'USER1@GMAIL.COM', 0, 'AQAAAAIAAYagAAAAEDcmTxHJjeZzY9g5wRwzV/baJlL3GnOR5gt/w5PTYdudXF6Q1wBJk7at1JdgvaDugA==', 'QWMH4UCIRSXGYML7B4JIPZZEJDM6KC62', '04c53814-039f-4e75-851b-2a718a80262d', NULL, 0, 0, NULL, 1, 0, 0.00, 1);

-- Dumping structure for table library_manager_db.aspnetusertokens
CREATE TABLE IF NOT EXISTS `aspnetusertokens` (
  `UserId` varchar(255) NOT NULL,
  `LoginProvider` varchar(128) NOT NULL,
  `Name` varchar(128) NOT NULL,
  `Value` longtext DEFAULT NULL,
  PRIMARY KEY (`UserId`,`LoginProvider`,`Name`),
  CONSTRAINT `FK_AspNetUserTokens_AspNetUsers_UserId` FOREIGN KEY (`UserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.aspnetusertokens: ~0 rows (approximately)

-- Dumping structure for table library_manager_db.authorbook
CREATE TABLE IF NOT EXISTS `authorbook` (
  `AuthorsId` int(11) NOT NULL,
  `BooksId` int(11) NOT NULL,
  PRIMARY KEY (`AuthorsId`,`BooksId`),
  KEY `IX_AuthorBook_BooksId` (`BooksId`),
  CONSTRAINT `FK_AuthorBook_Authors_AuthorsId` FOREIGN KEY (`AuthorsId`) REFERENCES `authors` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_AuthorBook_Books_BooksId` FOREIGN KEY (`BooksId`) REFERENCES `books` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.authorbook: ~3 rows (approximately)
INSERT INTO `authorbook` (`AuthorsId`, `BooksId`) VALUES
	(2, 157),
	(3, 157),
	(4, 157);

-- Dumping structure for table library_manager_db.authors
CREATE TABLE IF NOT EXISTS `authors` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` longtext NOT NULL,
  `Biography` longtext DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.authors: ~4 rows (approximately)
INSERT INTO `authors` (`Id`, `Name`, `Biography`) VALUES
	(1, 'Tác giả A', 'không biết 1'),
	(2, 'Tác giả tự trị', NULL),
	(3, 'Tác Giẩ', NULL),
	(4, 'Tác', NULL);

-- Dumping structure for table library_manager_db.booklikes
CREATE TABLE IF NOT EXISTS `booklikes` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `ApplicationUserId` varchar(255) NOT NULL,
  `BookId` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_BookLikes_ApplicationUserId` (`ApplicationUserId`),
  CONSTRAINT `FK_BookLikes_AspNetUsers_ApplicationUserId` FOREIGN KEY (`ApplicationUserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.booklikes: ~5 rows (approximately)
INSERT INTO `booklikes` (`Id`, `ApplicationUserId`, `BookId`) VALUES
	(1, '826a70de-628f-49b6-b006-89929630872b', 1),
	(4, '826a70de-628f-49b6-b006-89929630872b', 110),
	(5, '826a70de-628f-49b6-b006-89929630872b', 151),
	(6, '826a70de-628f-49b6-b006-89929630872b', 152),
	(7, '29f27144-7716-4772-8671-865641c6da4f', 81),
	(8, '826a70de-628f-49b6-b006-89929630872b', 40);

-- Dumping structure for table library_manager_db.books
CREATE TABLE IF NOT EXISTS `books` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Title` varchar(255) NOT NULL,
  `Isbn` varchar(13) DEFAULT NULL,
  `Publisher` longtext DEFAULT NULL,
  `Summary` longtext DEFAULT NULL,
  `ImagePath` longtext DEFAULT NULL,
  `Location` longtext DEFAULT NULL,
  `Price` decimal(18,2) NOT NULL,
  `ViewCount` int(11) NOT NULL DEFAULT 0,
  `DateAdded` datetime(6) NOT NULL DEFAULT '0001-01-01 00:00:00.000000',
  `CategorySmallId` int(11) NOT NULL DEFAULT 0,
  `LikeCount` int(11) NOT NULL DEFAULT 0,
  `StockQuantity` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`Id`),
  KEY `IX_Books_CategorySmallId` (`CategorySmallId`),
  KEY `IX_Books_DateAdded` (`DateAdded`),
  CONSTRAINT `FK_Books_CategorySmalls_CategorySmallId` FOREIGN KEY (`CategorySmallId`) REFERENCES `categorysmalls` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.books: ~150 rows (approximately)
INSERT INTO `books` (`Id`, `Title`, `Isbn`, `Publisher`, `Summary`, `ImagePath`, `Location`, `Price`, `ViewCount`, `DateAdded`, `CategorySmallId`, `LikeCount`, `StockQuantity`) VALUES
	(1, 'Khoa học tự nhiên - Tập 1', '9790830215347', 'NXB Khoa Học và Kỹ Thuật', 'Giới thiệu các nguyên lý cơ bản của khoa học tự nhiên, phù hợp cho sinh viên và người đọc muốn hệ thống kiến thức.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 11 - Ngăn 10', 336789.00, 69255, '2025-11-04 06:43:56.365730', 1, 1417, 0),
	(2, 'Khoa học tự nhiên - Chuyên đề 2', '9790728620253', 'NXB Nông Nghiệp', 'Giới thiệu các nguyên lý cơ bản của khoa học tự nhiên, phù hợp cho sinh viên và người đọc muốn hệ thống kiến thức.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 03 - Ngăn 05', 0.00, 53554, '2025-11-04 07:43:56.365730', 1, 19168, 11),
	(3, 'Khoa học tự nhiên - Chuyên đề 3', '9793811853149', 'NXB Tổng Hợp TP. HCM', 'Giới thiệu các nguyên lý cơ bản của khoa học tự nhiên, phù hợp cho sinh viên và người đọc muốn hệ thống kiến thức.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 10 - Ngăn 01', 0.00, 21431, '2025-11-04 08:43:56.365730', 1, 40855, 11),
	(4, 'Khoa học tự nhiên - Chuyên đề 4', '9795669447938', 'NXB Trẻ', 'Giới thiệu các nguyên lý cơ bản của khoa học tự nhiên, phù hợp cho sinh viên và người đọc muốn hệ thống kiến thức.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 01 - Ngăn 10', 0.00, 37154, '2025-11-04 09:43:56.365730', 1, 35803, 11),
	(5, 'Khoa học tự nhiên - Chuyên đề 5', '9787066882504', 'NXB Tổng Hợp TP. HCM', 'Giới thiệu các nguyên lý cơ bản của khoa học tự nhiên, phù hợp cho sinh viên và người đọc muốn hệ thống kiến thức.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 02 - Ngăn 09', 0.00, 13243, '2025-11-04 10:43:56.365730', 1, 61698, 11),
	(6, 'Khoa học ứng dụng & công nghệ - Tập 1', '9795413958543', 'NXB Chính Trị Quốc Gia', 'Tổng quan về ứng dụng công nghệ mới vào sản xuất và đời sống, kèm ví dụ thực tế.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 01 - Ngăn 07', 267323.00, 93239, '2025-11-04 11:43:56.365730', 2, 16506, 11),
	(7, 'Khoa học ứng dụng & công nghệ - Chuyên đề 2', '9795927853655', 'NXB Tổng Hợp TP. HCM', 'Tổng quan về ứng dụng công nghệ mới vào sản xuất và đời sống, kèm ví dụ thực tế.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 11 - Ngăn 01', 0.00, 7325, '2025-11-04 12:43:56.365730', 2, 17483, 11),
	(8, 'Khoa học ứng dụng & công nghệ - Chuyên đề 3', '9784105557508', 'NXB Thế Giới', 'Tổng quan về ứng dụng công nghệ mới vào sản xuất và đời sống, kèm ví dụ thực tế.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 10 - Ngăn 03', 0.00, 50893, '2025-11-04 13:43:56.365730', 2, 75698, 11),
	(9, 'Khoa học ứng dụng & công nghệ - Chuyên đề 4', '9780667614475', 'NXB Tổng Hợp TP. HCM', 'Tổng quan về ứng dụng công nghệ mới vào sản xuất và đời sống, kèm ví dụ thực tế.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 02 - Ngăn 02', 0.00, 82646, '2025-11-04 14:43:56.365730', 2, 67652, 11),
	(10, 'Khoa học ứng dụng & công nghệ - Chuyên đề 5', '9793269875984', 'NXB Thế Giới', 'Tổng quan về ứng dụng công nghệ mới vào sản xuất và đời sống, kèm ví dụ thực tế.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 03 - Ngăn 04', 0.00, 32451, '2025-11-04 15:43:56.365730', 2, 10253, 11),
	(11, 'Lịch sử - Văn hóa - Tập 1', '9796268384006', 'NXB Khoa Học và Kỹ Thuật', 'Nguồn tư liệu và phân tích về các sự kiện lịch sử cùng văn hóa địa phương và thế giới.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 02 - Ngăn 10', 130278.00, 50657, '2025-11-08 18:43:56.365730', 3, 22894, 12),
	(12, 'Lịch sử - Văn hóa - Chuyên đề 2', '9784095224084', 'NXB Chính Trị Quốc Gia', 'Nguồn tư liệu và phân tích về các sự kiện lịch sử cùng văn hóa địa phương và thế giới.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 04 - Ngăn 05', 0.00, 46419, '2025-11-04 17:43:56.365730', 3, 22593, 11),
	(13, 'Lịch sử - Văn hóa - Chuyên đề 3', '9792318337688', 'NXB Thế Giới', 'Nguồn tư liệu và phân tích về các sự kiện lịch sử cùng văn hóa địa phương và thế giới.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 12 - Ngăn 04', 0.00, 40849, '2025-11-04 18:43:56.365730', 3, 22839, 11),
	(14, 'Lịch sử - Văn hóa - Chuyên đề 4', '9798805529550', 'NXB Thế Giới', 'Nguồn tư liệu và phân tích về các sự kiện lịch sử cùng văn hóa địa phương và thế giới.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 03 - Ngăn 07', 0.00, 52146, '2025-11-04 19:43:56.365730', 3, 6867, 11),
	(15, 'Lịch sử - Văn hóa - Chuyên đề 5', '9781570866210', 'NXB Giáo Dục Việt Nam', 'Nguồn tư liệu và phân tích về các sự kiện lịch sử cùng văn hóa địa phương và thế giới.', 'https://cdn1.fahasa.com/media/catalog/product/9/7/9786043859997.jpg', 'Kệ 06 - Ngăn 04', 0.00, 73131, '2025-11-04 20:43:56.365730', 3, 67884, 11),
	(16, 'Triết học - Xã hội học - Tâm lý học - Tập 1', '9789375890478', 'NXB Khoa Học và Kỹ Thuật', 'Các khái niệm cốt lõi trong triết học, xã hội học và tâm lý học; luận cứu và ví dụ thực tiễn.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 12 - Ngăn 07', 109680.00, 86245, '2025-11-04 21:43:56.365730', 4, 80979, 12),
	(17, 'Triết học - Xã hội học - Tâm lý học - Chuyên đề 2', '9798840038543', 'NXB Giáo Dục Việt Nam', 'Các khái niệm cốt lõi trong triết học, xã hội học và tâm lý học; luận cứu và ví dụ thực tiễn.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 10 - Ngăn 06', 0.00, 27821, '2025-11-04 22:43:56.365730', 4, 92774, 11),
	(18, 'Triết học - Xã hội học - Tâm lý học - Chuyên đề 3', '9789580244233', 'NXB Phụ Nữ', 'Các khái niệm cốt lõi trong triết học, xã hội học và tâm lý học; luận cứu và ví dụ thực tiễn.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 03 - Ngăn 02', 0.00, 66564, '2025-11-04 23:43:56.365730', 4, 86128, 11),
	(19, 'Triết học - Xã hội học - Tâm lý học - Chuyên đề 4', '9785596275452', 'NXB Văn Học', 'Các khái niệm cốt lõi trong triết học, xã hội học và tâm lý học; luận cứu và ví dụ thực tiễn.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 01 - Ngăn 07', 0.00, 78274, '2025-11-05 00:43:56.365730', 4, 14089, 11),
	(20, 'Triết học - Xã hội học - Tâm lý học - Chuyên đề 5', '9798477089864', 'NXB Chính Trị Quốc Gia', 'Các khái niệm cốt lõi trong triết học, xã hội học và tâm lý học; luận cứu và ví dụ thực tiễn.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 05 - Ngăn 01', 0.00, 4060, '2025-11-05 01:43:56.365730', 4, 96804, 11),
	(21, 'Ngôn ngữ & Văn học - Tập 1', '9791635611907', 'NXB Phụ Nữ', 'Tuyển chọn các tác phẩm văn học và nghiên cứu ngôn ngữ phù hợp cho nghiên cứu và giảng dạy.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 04 - Ngăn 10', 92247.00, 96366, '2025-11-05 02:43:56.365730', 5, 50056, 12),
	(22, 'Ngôn ngữ & Văn học - Chuyên đề 2', '9792409692818', 'NXB Tổng Hợp TP. HCM', 'Tuyển chọn các tác phẩm văn học và nghiên cứu ngôn ngữ phù hợp cho nghiên cứu và giảng dạy.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 10 - Ngăn 10', 0.00, 26797, '2025-11-05 03:43:56.365730', 5, 25799, 11),
	(23, 'Ngôn ngữ & Văn học - Chuyên đề 3', '9781487555078', 'NXB Giáo Dục Việt Nam', 'Tuyển chọn các tác phẩm văn học và nghiên cứu ngôn ngữ phù hợp cho nghiên cứu và giảng dạy.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 09 - Ngăn 02', 0.00, 12892, '2025-11-05 04:43:56.365730', 5, 62734, 11),
	(24, 'Ngôn ngữ & Văn học - Chuyên đề 4', '9782272955530', 'NXB Phụ Nữ', 'Tuyển chọn các tác phẩm văn học và nghiên cứu ngôn ngữ phù hợp cho nghiên cứu và giảng dạy.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 03 - Ngăn 10', 0.00, 55710, '2025-11-05 05:43:56.365730', 5, 23875, 0),
	(25, 'Ngôn ngữ & Văn học - Chuyên đề 5', '9794529187649', 'NXB Giáo Dục Việt Nam', 'Tuyển chọn các tác phẩm văn học và nghiên cứu ngôn ngữ phù hợp cho nghiên cứu và giảng dạy.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 07 - Ngăn 01', 0.00, 3734, '2025-11-05 06:43:56.365730', 5, 83406, 11),
	(26, 'Nghệ thuật - Mỹ thuật - Âm nhạc - Tập 1', '9787111340898', 'NXB Phụ Nữ', 'Tổng hợp giới thiệu các trường phái nghệ thuật, kỹ thuật sáng tác và phân tích tác phẩm.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 12 - Ngăn 10', 56647.00, 53047, '2025-11-05 07:43:56.365730', 6, 20901, 21),
	(27, 'Nghệ thuật - Mỹ thuật - Âm nhạc - Chuyên đề 2', '9799803885143', 'NXB Thế Giới', 'Tổng hợp giới thiệu các trường phái nghệ thuật, kỹ thuật sáng tác và phân tích tác phẩm.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 03 - Ngăn 08', 0.00, 48459, '2025-11-05 08:43:56.365730', 6, 20166, 11),
	(28, 'Nghệ thuật - Mỹ thuật - Âm nhạc - Chuyên đề 3', '9788456584862', 'NXB Chính Trị Quốc Gia', 'Tổng hợp giới thiệu các trường phái nghệ thuật, kỹ thuật sáng tác và phân tích tác phẩm.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 06 - Ngăn 09', 0.00, 50644, '2025-11-05 09:43:56.365730', 6, 48125, 21),
	(29, 'Nghệ thuật - Mỹ thuật - Âm nhạc - Chuyên đề 4', '9795232438370', 'NXB Nông Nghiệp', 'Tổng hợp giới thiệu các trường phái nghệ thuật, kỹ thuật sáng tác và phân tích tác phẩm.', 'https://giangvien.net/uploads/shops/2025_01/4664_1.webp', 'Kệ 05 - Ngăn 10', 0.00, 4163, '2025-11-05 10:43:56.365730', 6, 93558, 21),
	(30, 'Nghệ thuật - Mỹ thuật - Âm nhạc - Chuyên đề 5', '9790302307242', 'NXB Tổng Hợp TP. HCM', 'Tổng hợp giới thiệu các trường phái nghệ thuật, kỹ thuật sáng tác và phân tích tác phẩm.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 12 - Ngăn 10', 0.00, 65688, '2025-11-05 11:43:56.365730', 6, 88687, 21),
	(31, 'Kinh tế học & tài chính - Tập 1', '9792251853597', 'NXB Đại Học Quốc Gia', 'Các lý thuyết kinh tế cơ bản, phân tích tài chính và ứng dụng đầu tư.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 11 - Ngăn 03', 51679.00, 45659, '2025-11-05 12:43:56.365730', 7, 73669, 21),
	(32, 'Kinh tế học & tài chính - Chuyên đề 2', '9784682535258', 'NXB Giáo Dục Việt Nam', 'Các lý thuyết kinh tế cơ bản, phân tích tài chính và ứng dụng đầu tư.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 10 - Ngăn 07', 0.00, 87870, '2025-11-05 13:43:56.365730', 7, 67434, 21),
	(33, 'Kinh tế học & tài chính - Chuyên đề 3', '9799576866059', 'NXB Thế Giới', 'Các lý thuyết kinh tế cơ bản, phân tích tài chính và ứng dụng đầu tư.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 04 - Ngăn 01', 0.00, 54970, '2025-11-05 14:43:56.365730', 7, 70780, 21),
	(34, 'Kinh tế học & tài chính - Chuyên đề 4', '9785713074661', 'NXB Đại Học Quốc Gia', 'Các lý thuyết kinh tế cơ bản, phân tích tài chính và ứng dụng đầu tư.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 10 - Ngăn 02', 0.00, 80251, '2025-11-05 15:43:56.365730', 7, 83832, 21),
	(35, 'Kinh tế học & tài chính - Chuyên đề 5', '9792480398609', 'NXB Nông Nghiệp', 'Các lý thuyết kinh tế cơ bản, phân tích tài chính và ứng dụng đầu tư.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 02 - Ngăn 07', 0.00, 16027, '2025-11-05 16:43:56.365730', 7, 87188, 21),
	(36, 'Quản trị & kinh doanh - Tập 1', '9797253658249', 'NXB Phụ Nữ', 'Hướng dẫn quản trị doanh nghiệp, marketing, chiến lược và quản lý nhân sự.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 05 - Ngăn 01', 318708.00, 13577, '2025-11-05 17:43:56.365730', 8, 18834, 11),
	(37, 'Quản trị & kinh doanh - Chuyên đề 2', '9783426267448', 'NXB Giáo Dục Việt Nam', 'Hướng dẫn quản trị doanh nghiệp, marketing, chiến lược và quản lý nhân sự.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 03 - Ngăn 05', 0.00, 40294, '2025-11-05 18:43:56.365730', 8, 12361, 21),
	(38, 'Quản trị & kinh doanh - Chuyên đề 3', '9781538028735', 'NXB Phụ Nữ', 'Hướng dẫn quản trị doanh nghiệp, marketing, chiến lược và quản lý nhân sự.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 09 - Ngăn 06', 0.00, 50430, '2025-11-05 19:43:56.365730', 8, 11337, 21),
	(39, 'Quản trị & kinh doanh - Chuyên đề 4', '9787040713312', 'NXB Nông Nghiệp', 'Hướng dẫn quản trị doanh nghiệp, marketing, chiến lược và quản lý nhân sự.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 08 - Ngăn 05', 0.00, 97750, '2025-11-05 20:43:56.365730', 8, 66968, 21),
	(40, 'Quản trị & kinh doanh - Chuyên đề 51', '9790284568167', 'NXB Chính Trị Quốc Gia', 'Hướng dẫn quản trị doanh nghiệp, marketing, chiến lược và quản lý nhân sự.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 05 - Ngăn 08', 0.00, 99456, '2025-11-05 21:43:56.365730', 8, 35224, 21),
	(41, 'Logistics & quản lý dự án - Tập 1', '9795273519199', 'NXB Khoa Học và Kỹ Thuật', 'Phương pháp quản lý chuỗi cung ứng, kho bãi và quản lý dự án thực tế.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 08 - Ngăn 02', 244258.00, 77191, '2025-11-05 22:43:56.365730', 9, 17375, 11),
	(42, 'Logistics & quản lý dự án - Chuyên đề 2', '9784769717942', 'NXB Tổng Hợp TP. HCM', 'Phương pháp quản lý chuỗi cung ứng, kho bãi và quản lý dự án thực tế.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 07 - Ngăn 07', 0.00, 19785, '2025-11-05 23:43:56.365730', 9, 6585, 21),
	(43, 'Logistics & quản lý dự án - Chuyên đề 3', '9793926233508', 'NXB Đại Học Quốc Gia', 'Phương pháp quản lý chuỗi cung ứng, kho bãi và quản lý dự án thực tế.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 10 - Ngăn 10', 0.00, 24671, '2025-11-06 00:43:56.365730', 9, 48588, 21),
	(44, 'Logistics & quản lý dự án - Chuyên đề 4', '9782829689864', 'NXB Giáo Dục Việt Nam', 'Phương pháp quản lý chuỗi cung ứng, kho bãi và quản lý dự án thực tế.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 01 - Ngăn 04', 0.00, 81062, '2025-11-06 01:43:56.365730', 9, 6482, 21),
	(45, 'Logistics & quản lý dự án - Chuyên đề 5', '9793320538636', 'NXB Chính Trị Quốc Gia', 'Phương pháp quản lý chuỗi cung ứng, kho bãi và quản lý dự án thực tế.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 08 - Ngăn 10', 0.00, 1977, '2025-11-06 02:43:56.365730', 9, 70771, 21),
	(46, 'Y học cơ sở & lâm sàng - Tập 1', '9792649002521', 'NXB Văn Học', 'Kiến thức y học nền tảng và hướng dẫn chẩn đoán, điều trị các bệnh thường gặp.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 12 - Ngăn 05', 143796.00, 30402, '2025-11-06 03:43:56.365730', 10, 28774, 12),
	(47, 'Y học cơ sở & lâm sàng - Chuyên đề 2', '9793692546437', 'NXB Chính Trị Quốc Gia', 'Kiến thức y học nền tảng và hướng dẫn chẩn đoán, điều trị các bệnh thường gặp.', 'https://product.hstatic.net/200000979221/product/bach-khoa-thu-lich-su-kingfisher_e3c20cc5e46749eca5378c4a8d93a115.jpg', 'Kệ 01 - Ngăn 02', 0.00, 77161, '2025-11-06 04:43:56.365730', 10, 77848, 21),
	(48, 'Y học cơ sở & lâm sàng - Chuyên đề 3', '9792757174493', 'NXB Phụ Nữ', 'Kiến thức y học nền tảng và hướng dẫn chẩn đoán, điều trị các bệnh thường gặp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 07 - Ngăn 05', 0.00, 95813, '2025-11-06 05:43:56.365730', 10, 10115, 21),
	(49, 'Y học cơ sở & lâm sàng - Chuyên đề 4', '9784374680624', 'NXB Thế Giới', 'Kiến thức y học nền tảng và hướng dẫn chẩn đoán, điều trị các bệnh thường gặp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 11 - Ngăn 10', 0.00, 73500, '2025-11-06 06:43:56.365730', 10, 7493, 21),
	(50, 'Y học cơ sở & lâm sàng - Chuyên đề 5', '9793799032512', 'NXB Thế Giới', 'Kiến thức y học nền tảng và hướng dẫn chẩn đoán, điều trị các bệnh thường gặp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 01 - Ngăn 07', 0.00, 73802, '2025-11-06 07:43:56.365730', 10, 23351, 21),
	(51, 'Sức khỏe cộng đồng - Tập 1', '9797060446367', 'NXB Trẻ', 'Các biện pháp bảo vệ sức khỏe cộng đồng, phòng chống dịch và dinh dưỡng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 10 - Ngăn 02', 218917.00, 72011, '2025-11-06 08:43:56.365730', 11, 62195, 11),
	(52, 'Sức khỏe cộng đồng - Chuyên đề 2', '9786318217958', 'NXB Đại Học Quốc Gia', 'Các biện pháp bảo vệ sức khỏe cộng đồng, phòng chống dịch và dinh dưỡng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 07 - Ngăn 01', 0.00, 63238, '2025-11-06 09:43:56.365730', 11, 10567, 21),
	(53, 'Sức khỏe cộng đồng - Chuyên đề 3', '9786590646453', 'NXB Giáo Dục Việt Nam', 'Các biện pháp bảo vệ sức khỏe cộng đồng, phòng chống dịch và dinh dưỡng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 05 - Ngăn 08', 0.00, 67066, '2025-11-06 10:43:56.365730', 11, 77996, 21),
	(54, 'Sức khỏe cộng đồng - Chuyên đề 4', '9799068923512', 'NXB Văn Học', 'Các biện pháp bảo vệ sức khỏe cộng đồng, phòng chống dịch và dinh dưỡng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 01 - Ngăn 07', 0.00, 38752, '2025-11-06 11:43:56.365730', 11, 87756, 21),
	(55, 'Sức khỏe cộng đồng - Chuyên đề 5', '9795857912217', 'NXB Giáo Dục Việt Nam', 'Các biện pháp bảo vệ sức khỏe cộng đồng, phòng chống dịch và dinh dưỡng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 09 - Ngăn 03', 0.00, 37807, '2025-11-06 12:43:56.365730', 11, 2708, 21),
	(56, 'Thể dục thể thao - Tập 1', '9782075100717', 'NXB Khoa Học và Kỹ Thuật', 'Lý thuyết và thực hành huấn luyện thể chất, dinh dưỡng thể thao và phục hồi.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 11 - Ngăn 10', 263376.00, 12203, '2025-11-06 13:43:56.365730', 12, 6551, 11),
	(57, 'Thể dục thể thao - Chuyên đề 2', '9794584529439', 'NXB Nông Nghiệp', 'Lý thuyết và thực hành huấn luyện thể chất, dinh dưỡng thể thao và phục hồi.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 01 - Ngăn 08', 0.00, 4588, '2025-11-06 14:43:56.365730', 12, 34950, 54),
	(58, 'Thể dục thể thao - Chuyên đề 3', '9780019868044', 'NXB Thế Giới', 'Lý thuyết và thực hành huấn luyện thể chất, dinh dưỡng thể thao và phục hồi.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 01 - Ngăn 08', 0.00, 21096, '2025-11-06 15:43:56.365730', 12, 22573, 21),
	(59, 'Thể dục thể thao - Chuyên đề 4', '9791890672453', 'NXB Giáo Dục Việt Nam', 'Lý thuyết và thực hành huấn luyện thể chất, dinh dưỡng thể thao và phục hồi.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 02 - Ngăn 05', 0.00, 72107, '2025-11-06 16:43:56.365730', 12, 58270, 21),
	(60, 'Thể dục thể thao - Chuyên đề 5', '9796195451840', 'NXB Khoa Học và Kỹ Thuật', 'Lý thuyết và thực hành huấn luyện thể chất, dinh dưỡng thể thao và phục hồi.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 10 - Ngăn 04', 0.00, 3331, '2025-11-06 17:43:56.365730', 12, 80719, 54),
	(61, 'Văn hóa du lịch - Tập 1', '9797143038403', 'NXB Khoa Học và Kỹ Thuật', 'Hướng dẫn du lịch văn hóa, phát triển du lịch cộng đồng và quản lý điểm đến.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 12 - Ngăn 03', 87228.00, 13535, '2025-11-06 18:43:56.365730', 13, 11150, 0),
	(62, 'Văn hóa du lịch - Chuyên đề 2', '9798710693414', 'NXB Phụ Nữ', 'Hướng dẫn du lịch văn hóa, phát triển du lịch cộng đồng và quản lý điểm đến.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 11 - Ngăn 06', 0.00, 97965, '2025-11-06 19:43:56.365730', 13, 85498, 54),
	(63, 'Văn hóa du lịch - Chuyên đề 3', '9781492009450', 'NXB Văn Học', 'Hướng dẫn du lịch văn hóa, phát triển du lịch cộng đồng và quản lý điểm đến.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 10 - Ngăn 03', 0.00, 57838, '2025-11-06 20:43:56.365730', 13, 91076, 54),
	(64, 'Văn hóa du lịch - Chuyên đề 4', '9799708986013', 'NXB Nông Nghiệp', 'Hướng dẫn du lịch văn hóa, phát triển du lịch cộng đồng và quản lý điểm đến.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 12 - Ngăn 04', 0.00, 18683, '2025-11-06 21:43:56.365730', 13, 82641, 54),
	(65, 'Văn hóa du lịch - Chuyên đề 5', '9781349972852', 'NXB Thế Giới', 'Hướng dẫn du lịch văn hóa, phát triển du lịch cộng đồng và quản lý điểm đến.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 11 - Ngăn 04', 0.00, 46506, '2025-11-06 22:43:56.365730', 13, 88764, 54),
	(66, 'Nghệ thuật ứng dụng - Tập 1', '9785967408885', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật thiết kế, ứng dụng đồ họa, kiến trúc và trang trí nội thất.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 03 - Ngăn 10', 177530.00, 42116, '2025-11-06 23:43:56.365730', 14, 57825, 12),
	(67, 'Nghệ thuật ứng dụng - Chuyên đề 2', '9797221792234', 'NXB Nông Nghiệp', 'Kỹ thuật thiết kế, ứng dụng đồ họa, kiến trúc và trang trí nội thất.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272761.png?v=1732776683137', 'Kệ 09 - Ngăn 10', 0.00, 4203, '2025-11-07 00:43:56.365730', 14, 79205, 54),
	(68, 'Nghệ thuật ứng dụng - Chuyên đề 3', '9798466529739', 'NXB Chính Trị Quốc Gia', 'Kỹ thuật thiết kế, ứng dụng đồ họa, kiến trúc và trang trí nội thất.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 03 - Ngăn 10', 0.00, 9753, '2025-11-07 01:43:56.365730', 14, 41511, 54),
	(69, 'Nghệ thuật ứng dụng - Chuyên đề 4', '9787966612188', 'NXB Nông Nghiệp', 'Kỹ thuật thiết kế, ứng dụng đồ họa, kiến trúc và trang trí nội thất.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 05 - Ngăn 09', 0.00, 70779, '2025-11-07 02:43:56.365730', 14, 74159, 54),
	(70, 'Nghệ thuật ứng dụng - Chuyên đề 5', '9794602200456', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật thiết kế, ứng dụng đồ họa, kiến trúc và trang trí nội thất.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 06 - Ngăn 01', 0.00, 41372, '2025-11-07 03:43:56.365730', 14, 33625, 54),
	(71, 'Giáo dục & phương pháp giảng dạy - Tập 1', '9780096661590', 'NXB Phụ Nữ', 'Phương pháp sư phạm hiện đại và tài liệu hỗ trợ giảng dạy.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 06 - Ngăn 05', 148852.00, 82005, '2025-11-07 04:43:56.365730', 15, 73193, 12),
	(72, 'Giáo dục & phương pháp giảng dạy - Chuyên đề 2', '9784474068377', 'NXB Chính Trị Quốc Gia', 'Phương pháp sư phạm hiện đại và tài liệu hỗ trợ giảng dạy.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 12 - Ngăn 04', 0.00, 59341, '2025-11-07 05:43:56.365730', 15, 13068, 54),
	(73, 'Giáo dục & phương pháp giảng dạy - Chuyên đề 3', '9791821958687', 'NXB Tổng Hợp TP. HCM', 'Phương pháp sư phạm hiện đại và tài liệu hỗ trợ giảng dạy.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 12 - Ngăn 08', 0.00, 91690, '2025-11-07 06:43:56.365730', 15, 38652, 54),
	(74, 'Giáo dục & phương pháp giảng dạy - Chuyên đề 4', '9781004407712', 'NXB Thế Giới', 'Phương pháp sư phạm hiện đại và tài liệu hỗ trợ giảng dạy.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 06 - Ngăn 09', 0.00, 99027, '2025-11-07 07:43:56.365730', 15, 79988, 0),
	(75, 'Giáo dục & phương pháp giảng dạy - Chuyên đề 5', '9793523383484', 'NXB Giáo Dục Việt Nam', 'Phương pháp sư phạm hiện đại và tài liệu hỗ trợ giảng dạy.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 11 - Ngăn 06', 0.00, 59157, '2025-11-07 08:43:56.365730', 15, 32168, 54),
	(76, 'Kỹ năng mềm & phát triển cá nhân - Tập 1', '9789622633223', 'NXB Phụ Nữ', 'Kỹ năng giao tiếp, lãnh đạo, quản lý thời gian và phát triển bản thân.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 03 - Ngăn 01', 74480.00, 16859, '2025-11-07 09:43:56.365730', 16, 98993, 21),
	(77, 'Kỹ năng mềm & phát triển cá nhân - Chuyên đề 2', '9795341149068', 'NXB Nông Nghiệp', 'Kỹ năng giao tiếp, lãnh đạo, quản lý thời gian và phát triển bản thân.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 10 - Ngăn 09', 0.00, 27296, '2025-11-07 10:43:56.365730', 16, 10556, 54),
	(78, 'Kỹ năng mềm & phát triển cá nhân - Chuyên đề 3', '9797214216105', 'NXB Trẻ', 'Kỹ năng giao tiếp, lãnh đạo, quản lý thời gian và phát triển bản thân.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 08 - Ngăn 09', 0.00, 14401, '2025-11-07 11:43:56.365730', 16, 69626, 54),
	(79, 'Kỹ năng mềm & phát triển cá nhân - Chuyên đề 4', '9785134694059', 'NXB Nông Nghiệp', 'Kỹ năng giao tiếp, lãnh đạo, quản lý thời gian và phát triển bản thân.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 12 - Ngăn 05', 0.00, 65559, '2025-11-07 12:43:56.365730', 16, 49951, 54),
	(80, 'Kỹ năng mềm & phát triển cá nhân - Chuyên đề 5', '9787880120370', 'NXB Đại Học Quốc Gia', 'Kỹ năng giao tiếp, lãnh đạo, quản lý thời gian và phát triển bản thân.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 06 - Ngăn 01', 0.00, 64154, '2025-11-07 13:43:56.365730', 16, 22967, 54),
	(81, 'Sách hướng nghiệp - Tập 1', '9796025595898', 'NXB Giáo Dục Việt Nam', 'Tư vấn nghề nghiệp, lập kế hoạch phát triển sự nghiệp và kỹ năng phỏng vấn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 10 - Ngăn 07', 291986.00, 35385, '2025-11-07 14:43:56.365730', 17, 38977, 7),
	(82, 'Sách hướng nghiệp - Chuyên đề 2', '9797779666322', 'NXB Tổng Hợp TP. HCM', 'Tư vấn nghề nghiệp, lập kế hoạch phát triển sự nghiệp và kỹ năng phỏng vấn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273553.png?v=1729504419080', 'Kệ 04 - Ngăn 05', 0.00, 2887, '2025-11-07 15:43:56.365730', 17, 64418, 0),
	(83, 'Sách hướng nghiệp - Chuyên đề 3', '9795947172835', 'NXB Giáo Dục Việt Nam', 'Tư vấn nghề nghiệp, lập kế hoạch phát triển sự nghiệp và kỹ năng phỏng vấn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 01 - Ngăn 06', 0.00, 70845, '2025-11-07 16:43:56.365730', 17, 43069, 54),
	(84, 'Sách hướng nghiệp - Chuyên đề 4', '9797555729807', 'NXB Đại Học Quốc Gia', 'Tư vấn nghề nghiệp, lập kế hoạch phát triển sự nghiệp và kỹ năng phỏng vấn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 12 - Ngăn 05', 0.00, 12049, '2025-11-07 17:43:56.365730', 17, 88288, 53),
	(85, 'Sách hướng nghiệp - Chuyên đề 5', '9796757703875', 'NXB Đại Học Quốc Gia', 'Tư vấn nghề nghiệp, lập kế hoạch phát triển sự nghiệp và kỹ năng phỏng vấn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 06 - Ngăn 09', 0.00, 88442, '2025-11-07 18:43:56.365730', 17, 13400, 0),
	(86, 'Nông nghiệp - Tập 1', '9796065791878', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật canh tác, quản lý mùa vụ và ứng dụng công nghệ nông nghiệp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 03 - Ngăn 10', 309357.00, 20597, '2025-11-07 19:43:56.365730', 18, 15128, 11),
	(87, 'Nông nghiệp - Chuyên đề 2', '9790708900795', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật canh tác, quản lý mùa vụ và ứng dụng công nghệ nông nghiệp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 11 - Ngăn 04', 0.00, 85269, '2025-11-07 20:43:56.365730', 18, 39348, 67),
	(88, 'Nông nghiệp - Chuyên đề 3', '9791601503687', 'NXB Trẻ', 'Kỹ thuật canh tác, quản lý mùa vụ và ứng dụng công nghệ nông nghiệp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 06 - Ngăn 07', 0.00, 53494, '2025-11-07 21:43:56.365730', 18, 67524, 67),
	(89, 'Nông nghiệp - Chuyên đề 4', '9789976319095', 'NXB Thế Giới', 'Kỹ thuật canh tác, quản lý mùa vụ và ứng dụng công nghệ nông nghiệp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 03 - Ngăn 10', 0.00, 29506, '2025-11-07 22:43:56.365730', 18, 37105, 67),
	(90, 'Nông nghiệp - Chuyên đề 5', '9789233850835', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật canh tác, quản lý mùa vụ và ứng dụng công nghệ nông nghiệp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 09 - Ngăn 02', 0.00, 73426, '2025-11-07 23:43:56.365730', 18, 50707, 67),
	(91, 'Lâm nghiệp - Tập 1', '9789005704427', 'NXB Chính Trị Quốc Gia', 'Quản lý rừng, bảo tồn tài nguyên và khai thác lâm sản bền vững.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214272983.png?v=1732776677167', 'Kệ 10 - Ngăn 10', 225917.00, 42251, '2025-11-08 00:43:56.365730', 19, 29587, 11),
	(92, 'Lâm nghiệp - Chuyên đề 2', '9789114357859', 'NXB Khoa Học và Kỹ Thuật', 'Quản lý rừng, bảo tồn tài nguyên và khai thác lâm sản bền vững.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 11 - Ngăn 03', 0.00, 24300, '2025-11-08 01:43:56.365730', 19, 77624, 67),
	(93, 'Lâm nghiệp - Chuyên đề 3', '9788986258660', 'NXB Trẻ', 'Quản lý rừng, bảo tồn tài nguyên và khai thác lâm sản bền vững.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 03 - Ngăn 08', 0.00, 78787, '2025-11-08 02:43:56.365730', 19, 66791, 67),
	(94, 'Lâm nghiệp - Chuyên đề 4', '9790348978352', 'NXB Trẻ', 'Quản lý rừng, bảo tồn tài nguyên và khai thác lâm sản bền vững.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 07 - Ngăn 06', 0.00, 38817, '2025-11-08 03:43:56.365730', 19, 69366, 67),
	(95, 'Lâm nghiệp - Chuyên đề 5', '9796708136547', 'NXB Giáo Dục Việt Nam', 'Quản lý rừng, bảo tồn tài nguyên và khai thác lâm sản bền vững.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 02 - Ngăn 06', 0.00, 61667, '2025-11-08 04:43:56.365730', 19, 94458, 67),
	(96, 'Thủy sản - Tập 1', '9793233892009', 'NXB Đại Học Quốc Gia', 'Kỹ thuật nuôi trồng thuỷ sản, xử lý môi trường nước và quản lý nuôi trồng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 05 - Ngăn 09', 64457.00, 69573, '2025-11-08 05:43:56.365730', 20, 47792, 21),
	(97, 'Thủy sản - Chuyên đề 2', '9792219460140', 'NXB Giáo Dục Việt Nam', 'Kỹ thuật nuôi trồng thuỷ sản, xử lý môi trường nước và quản lý nuôi trồng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 07 - Ngăn 05', 0.00, 4116, '2025-11-08 06:43:56.365730', 20, 11852, 67),
	(98, 'Thủy sản - Chuyên đề 3', '9789948851196', 'NXB Phụ Nữ', 'Kỹ thuật nuôi trồng thuỷ sản, xử lý môi trường nước và quản lý nuôi trồng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 04 - Ngăn 09', 0.00, 86799, '2025-11-08 07:43:56.365730', 20, 81241, 67),
	(99, 'Thủy sản - Chuyên đề 4', '9782257065193', 'NXB Thế Giới', 'Kỹ thuật nuôi trồng thuỷ sản, xử lý môi trường nước và quản lý nuôi trồng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 12 - Ngăn 09', 0.00, 9250, '2025-11-08 08:43:56.365730', 20, 99027, 67),
	(100, 'Thủy sản - Chuyên đề 5', '9789642568789', 'NXB Đại Học Quốc Gia', 'Kỹ thuật nuôi trồng thuỷ sản, xử lý môi trường nước và quản lý nuôi trồng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273119.png?v=1732776749310', 'Kệ 03 - Ngăn 08', 0.00, 56375, '2025-11-08 09:43:56.365730', 20, 3665, 67),
	(101, 'Tiếng Anh - Tập 1', '9795556539647', 'NXB Khoa Học và Kỹ Thuật', 'Tài liệu học tiếng Anh từ cơ bản đến nâng cao, bao gồm ngữ pháp và thực hành giao tiếp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273508.png?v=1732690870443', 'Kệ 02 - Ngăn 04', 276556.00, 25176, '2025-11-08 10:43:56.365730', 21, 59452, 11),
	(102, 'Tiếng Anh - Chuyên đề 2', '9798659194409', 'NXB Giáo Dục Việt Nam', 'Tài liệu học tiếng Anh từ cơ bản đến nâng cao, bao gồm ngữ pháp và thực hành giao tiếp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273508.png?v=1732690870443', 'Kệ 08 - Ngăn 02', 0.00, 59399, '2025-11-08 11:43:56.365730', 21, 88388, 67),
	(103, 'Tiếng Anh - Chuyên đề 3', '9786191315437', 'NXB Đại Học Quốc Gia', 'Tài liệu học tiếng Anh từ cơ bản đến nâng cao, bao gồm ngữ pháp và thực hành giao tiếp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273508.png?v=1732690870443', 'Kệ 12 - Ngăn 03', 0.00, 30968, '2025-11-08 12:43:56.365730', 21, 25386, 67),
	(104, 'Tiếng Anh - Chuyên đề 4', '9780227834794', 'NXB Phụ Nữ', 'Tài liệu học tiếng Anh từ cơ bản đến nâng cao, bao gồm ngữ pháp và thực hành giao tiếp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273508.png?v=1732690870443', 'Kệ 03 - Ngăn 10', 0.00, 30207, '2025-11-08 13:43:56.365730', 21, 63553, 67),
	(105, 'Tiếng Anh - Chuyên đề 5', '9783423300988', 'NXB Phụ Nữ', 'Tài liệu học tiếng Anh từ cơ bản đến nâng cao, bao gồm ngữ pháp và thực hành giao tiếp.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273508.png?v=1732690870443', 'Kệ 11 - Ngăn 07', 0.00, 27749, '2025-11-08 14:43:56.365730', 21, 68134, 67),
	(106, 'Tiếng Nhật - Tập 1', '9780154911711', 'NXB Trẻ', 'Giáo trình tiếng Nhật cơ bản, luyện đề JLPT và từ vựng thông dụng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 07 - Ngăn 02', 71891.00, 36264, '2025-11-08 15:43:56.365730', 22, 26793, 21),
	(107, 'Tiếng Nhật - Chuyên đề 2', '9792721815193', 'NXB Khoa Học và Kỹ Thuật', 'Giáo trình tiếng Nhật cơ bản, luyện đề JLPT và từ vựng thông dụng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 06 - Ngăn 08', 0.00, 22947, '2025-11-08 16:43:56.365730', 22, 3373, 67),
	(108, 'Tiếng Nhật - Chuyên đề 3', '9783861689843', 'NXB Giáo Dục Việt Nam', 'Giáo trình tiếng Nhật cơ bản, luyện đề JLPT và từ vựng thông dụng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 05 - Ngăn 08', 0.00, 46073, '2025-11-08 17:43:56.365730', 22, 89100, 67),
	(109, 'Tiếng Nhật - Chuyên đề 4', '9780024446749', 'NXB Giáo Dục Việt Nam', 'Giáo trình tiếng Nhật cơ bản, luyện đề JLPT và từ vựng thông dụng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 10 - Ngăn 01', 0.00, 10369, '2025-11-08 18:43:56.365730', 22, 58593, 67),
	(110, 'Tiếng Nhật - Chuyên đề 5', '9799808649719', 'NXB Đại Học Quốc Gia', 'Giáo trình tiếng Nhật cơ bản, luyện đề JLPT và từ vựng thông dụng.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 01 - Ngăn 06', 0.00, 99101, '2025-11-08 19:43:56.365730', 22, 23394, 67),
	(111, 'Tiếng Hàn - Tập 1', '9799470568707', 'NXB Phụ Nữ', 'Tài liệu ngữ pháp, từ vựng và bài luyện nghe cho người học tiếng Hàn.', 'https://bizweb.dktcdn.net/thumb/large/100/523/087/products/8936214273225.png?v=1732776754477', 'Kệ 08 - Ngăn 09', 98711.00, 67471, '2025-11-08 20:43:56.365730', 23, 46747, 12),
	(112, 'Tiếng Hàn - Chuyên đề 2', '9791325961374', 'NXB Khoa Học và Kỹ Thuật', 'Tài liệu ngữ pháp, từ vựng và bài luyện nghe cho người học tiếng Hàn.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 07 - Ngăn 03', 0.00, 56817, '2025-11-08 21:43:56.365730', 23, 74563, 67),
	(113, 'Tiếng Hàn - Chuyên đề 3', '9783115380908', 'NXB Nông Nghiệp', 'Tài liệu ngữ pháp, từ vựng và bài luyện nghe cho người học tiếng Hàn.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 07 - Ngăn 01', 0.00, 67691, '2025-11-08 22:43:56.365730', 23, 84648, 67),
	(114, 'Tiếng Hàn - Chuyên đề 4', '9794819158557', 'NXB Văn Học', 'Tài liệu ngữ pháp, từ vựng và bài luyện nghe cho người học tiếng Hàn.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 08 - Ngăn 09', 0.00, 77545, '2025-11-08 23:43:56.365730', 23, 66389, 67),
	(115, 'Tiếng Hàn - Chuyên đề 5', '9794736676233', 'NXB Phụ Nữ', 'Tài liệu ngữ pháp, từ vựng và bài luyện nghe cho người học tiếng Hàn.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 02 - Ngăn 09', 0.00, 86000, '2025-11-09 00:43:56.365730', 23, 26169, 67),
	(116, 'Tiếng Trung - Tập 1', '9791142645990', 'NXB Giáo Dục Việt Nam', 'Hán ngữ căn bản, giao tiếp và luyện thi HSK.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 01 - Ngăn 07', 279739.00, 46373, '2025-11-09 01:43:56.365730', 24, 69116, 11),
	(117, 'Tiếng Trung - Chuyên đề 2', '9794892932693', 'NXB Phụ Nữ', 'Hán ngữ căn bản, giao tiếp và luyện thi HSK.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 02 - Ngăn 08', 0.00, 39451, '2025-11-09 02:43:56.365730', 24, 49559, 67),
	(118, 'Tiếng Trung - Chuyên đề 3', '9798151111072', 'NXB Phụ Nữ', 'Hán ngữ căn bản, giao tiếp và luyện thi HSK.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 04 - Ngăn 03', 0.00, 63099, '2025-11-09 03:43:56.365730', 24, 93864, 67),
	(119, 'Tiếng Trung - Chuyên đề 4', '9784050636143', 'NXB Nông Nghiệp', 'Hán ngữ căn bản, giao tiếp và luyện thi HSK.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 03 - Ngăn 02', 0.00, 49783, '2025-11-09 04:43:56.365730', 24, 33356, 67),
	(120, 'Tiếng Trung - Chuyên đề 5', '9788792196002', 'NXB Khoa Học và Kỹ Thuật', 'Hán ngữ căn bản, giao tiếp và luyện thi HSK.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 03 - Ngăn 07', 0.00, 43213, '2025-11-09 05:43:56.365730', 24, 88340, 54),
	(121, 'Ngôn ngữ khác - Tập 1', '9792769986022', 'NXB Giáo Dục Việt Nam', 'Giới thiệu các ngôn ngữ khác như Pháp, Đức, Ý và phương pháp tự học.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 10 - Ngăn 08', 196418.00, 93169, '2025-11-09 06:43:56.365730', 25, 87052, 11),
	(122, 'Ngôn ngữ khác - Chuyên đề 2', '9791709589026', 'NXB Chính Trị Quốc Gia', 'Giới thiệu các ngôn ngữ khác như Pháp, Đức, Ý và phương pháp tự học.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 06 - Ngăn 01', 0.00, 89207, '2025-11-09 07:43:56.365730', 25, 11060, 54),
	(123, 'Ngôn ngữ khác - Chuyên đề 3', '9797582824278', 'NXB Trẻ', 'Giới thiệu các ngôn ngữ khác như Pháp, Đức, Ý và phương pháp tự học.', 'https://giangvien.net/uploads/shops/2024_06/XH133(1).jpg', 'Kệ 05 - Ngăn 03', 0.00, 83504, '2025-11-09 08:43:56.365730', 25, 89845, 54),
	(124, 'Ngôn ngữ khác - Chuyên đề 4', '9795871321781', 'NXB Tổng Hợp TP. HCM', 'Giới thiệu các ngôn ngữ khác như Pháp, Đức, Ý và phương pháp tự học.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 07 - Ngăn 05', 0.00, 36161, '2025-11-09 09:43:56.365730', 25, 73842, 54),
	(125, 'Ngôn ngữ khác - Chuyên đề 5', '9785924862248', 'NXB Văn Học', 'Giới thiệu các ngôn ngữ khác như Pháp, Đức, Ý và phương pháp tự học.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 11 - Ngăn 02', 0.00, 44299, '2025-11-09 10:43:56.365730', 25, 42547, 54),
	(126, 'Tiểu thuyết & truyện - Tập 1', '9790312660016', 'NXB Khoa Học và Kỹ Thuật', 'Tuyển chọn tiểu thuyết và truyện ngắn văn học Việt Nam và thế giới.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 04 - Ngăn 02', 203312.00, 56372, '2025-11-09 11:43:56.365730', 26, 55831, 11),
	(127, 'Tiểu thuyết & truyện - Chuyên đề 2', '9789565006139', 'NXB Nông Nghiệp', 'Tuyển chọn tiểu thuyết và truyện ngắn văn học Việt Nam và thế giới.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 01 - Ngăn 02', 0.00, 68536, '2025-11-09 12:43:56.365730', 26, 69233, 54),
	(128, 'Tiểu thuyết & truyện - Chuyên đề 3', '9796455662009', 'NXB Đại Học Quốc Gia', 'Tuyển chọn tiểu thuyết và truyện ngắn văn học Việt Nam và thế giới.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 04 - Ngăn 05', 0.00, 56601, '2025-11-09 13:43:56.365730', 26, 3959, 54),
	(129, 'Tiểu thuyết & truyện - Chuyên đề 4', '9791068224934', 'NXB Khoa Học và Kỹ Thuật', 'Tuyển chọn tiểu thuyết và truyện ngắn văn học Việt Nam và thế giới.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 08 - Ngăn 02', 0.00, 62272, '2025-11-09 14:43:56.365730', 26, 45648, 54),
	(130, 'Tiểu thuyết & truyện - Chuyên đề 5', '9788905327576', 'NXB Nông Nghiệp', 'Tuyển chọn tiểu thuyết và truyện ngắn văn học Việt Nam và thế giới.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 01 - Ngăn 05', 0.00, 77325, '2025-11-09 15:43:56.365730', 26, 86182, 54),
	(131, 'Phát triển bản thân - Tập 1', '9787198057818', 'NXB Phụ Nữ', 'Các đầu sách hướng dẫn nâng cao kỹ năng sống, tư duy và hiệu quả cá nhân.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 03 - Ngăn 06', 82012.00, 44825, '2025-11-09 16:43:56.365730', 27, 71367, 21),
	(132, 'Phát triển bản thân - Chuyên đề 2', '9790937347330', 'NXB Khoa Học và Kỹ Thuật', 'Các đầu sách hướng dẫn nâng cao kỹ năng sống, tư duy và hiệu quả cá nhân.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 11 - Ngăn 04', 0.00, 9678, '2025-11-09 17:43:56.365730', 27, 16942, 54),
	(133, 'Phát triển bản thân - Chuyên đề 3', '9796903279247', 'NXB Trẻ', 'Các đầu sách hướng dẫn nâng cao kỹ năng sống, tư duy và hiệu quả cá nhân.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 07 - Ngăn 04', 0.00, 63067, '2025-11-09 18:43:56.365730', 27, 23494, 54),
	(134, 'Phát triển bản thân - Chuyên đề 4', '9780741880703', 'NXB Nông Nghiệp', 'Các đầu sách hướng dẫn nâng cao kỹ năng sống, tư duy và hiệu quả cá nhân.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 05 - Ngăn 06', 0.00, 60236, '2025-11-09 19:43:56.365730', 27, 13769, 54),
	(135, 'Phát triển bản thân - Chuyên đề 5', '9790444712577', 'NXB Đại Học Quốc Gia', 'Các đầu sách hướng dẫn nâng cao kỹ năng sống, tư duy và hiệu quả cá nhân.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 07 - Ngăn 01', 0.00, 19118, '2025-11-09 20:43:56.365730', 27, 41755, 54),
	(136, 'Sách tâm linh & triết lý sống - Tập 1', '9795228611084', 'NXB Văn Học', 'Tác phẩm về triết lý sống, tâm linh và thực hành thiền định.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 07 - Ngăn 07', 171510.00, 51492, '2025-11-09 21:43:56.365730', 28, 50458, 12),
	(137, 'Sách tâm linh & triết lý sống - Chuyên đề 2', '9781891750472', 'NXB Văn Học', 'Tác phẩm về triết lý sống, tâm linh và thực hành thiền định.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 12 - Ngăn 01', 0.00, 52006, '2025-11-09 22:43:56.365730', 28, 28199, 54),
	(138, 'Sách tâm linh & triết lý sống - Chuyên đề 3', '9794610866583', 'NXB Thế Giới', 'Tác phẩm về triết lý sống, tâm linh và thực hành thiền định.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 02 - Ngăn 07', 0.00, 59478, '2025-11-09 23:43:56.365730', 28, 42181, 54),
	(139, 'Sách tâm linh & triết lý sống - Chuyên đề 4', '9788338534619', 'NXB Phụ Nữ', 'Tác phẩm về triết lý sống, tâm linh và thực hành thiền định.', 'https://giangvien.net/uploads/shops/2024_06/XH132(1).jpg', 'Kệ 12 - Ngăn 08', 0.00, 84130, '2025-11-10 00:43:56.365730', 28, 72222, 54),
	(140, 'Sách tâm linh & triết lý sống - Chuyên đề 5', '9788654615412', 'NXB Khoa Học và Kỹ Thuật', 'Tác phẩm về triết lý sống, tâm linh và thực hành thiền định.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 07 - Ngăn 06', 0.00, 69493, '2025-11-10 01:43:56.365730', 28, 36198, 54),
	(141, 'Sách kỹ năng thực hành - Tập 1', '9797690550724', 'NXB Phụ Nữ', 'Hướng dẫn thực hành các kỹ năng: nấu ăn, DIY, làm vườn, sửa chữa.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 03 - Ngăn 07', 276067.00, 1776, '2025-11-07 11:43:56.365730', 29, 52185, 11),
	(142, 'Sách kỹ năng thực hành - Chuyên đề 2', '9796859328259', 'NXB Trẻ', 'Hướng dẫn thực hành các kỹ năng: nấu ăn, DIY, làm vườn, sửa chữa.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 08 - Ngăn 03', 0.00, 14981, '2025-11-10 03:43:56.365730', 29, 71272, 54),
	(143, 'Sách kỹ năng thực hành - Chuyên đề 3', '9798908430821', 'NXB Văn Học', 'Hướng dẫn thực hành các kỹ năng: nấu ăn, DIY, làm vườn, sửa chữa.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 04 - Ngăn 03', 0.00, 49340, '2025-11-10 04:43:56.365730', 29, 71698, 54),
	(144, 'Sách kỹ năng thực hành - Chuyên đề 4', '9784668576114', 'NXB Thế Giới', 'Hướng dẫn thực hành các kỹ năng: nấu ăn, DIY, làm vườn, sửa chữa.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 08 - Ngăn 09', 0.00, 65019, '2025-11-10 05:43:56.365730', 29, 97036, 21),
	(145, 'Sách kỹ năng thực hành - Chuyên đề 5', '9780447178128', 'NXB Chính Trị Quốc Gia', 'Hướng dẫn thực hành các kỹ năng: nấu ăn, DIY, làm vườn, sửa chữa.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 08 - Ngăn 01', 0.00, 10740, '2025-11-10 06:43:56.365730', 29, 6569, 21),
	(146, 'Sách tham khảo & bách khoa - Tập 1', '9792077485095', 'NXB Trẻ', 'Từ điển, atlas, bách khoa tổng hợp và sách tham khảo chuyên sâu.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 10 - Ngăn 06', 184597.00, 2623, '2025-11-10 07:43:56.365730', 30, 97322, 0),
	(147, 'Sách tham khảo & bách khoa - Chuyên đề 2', '9786523081917', 'NXB Khoa Học và Kỹ Thuật', 'Từ điển, atlas, bách khoa tổng hợp và sách tham khảo chuyên sâu.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 04 - Ngăn 08', 0.00, 80802, '2025-11-10 08:43:56.365730', 30, 95008, 21),
	(148, 'Sách tham khảo & bách khoa - Chuyên đề 3', '9782191188064', 'NXB Khoa Học và Kỹ Thuật', 'Từ điển, atlas, bách khoa tổng hợp và sách tham khảo chuyên sâu.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 09 - Ngăn 10', 0.00, 96227, '2025-11-10 09:43:56.365730', 30, 29359, 21),
	(149, 'Sách tham khảo & bách khoa - Chuyên đề 4', '9793816132508', 'NXB Đại Học Quốc Gia', 'Từ điển, atlas, bách khoa tổng hợp và sách tham khảo chuyên sâu.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 03 - Ngăn 03', 0.00, 20598, '2025-11-10 10:43:56.365730', 30, 16445, 21),
	(150, 'Sách tham khảo & bách khoa - Chuyên đề 5', '9798919103851', 'NXB Giáo Dục Việt Nam', 'Từ điển, atlas, bách khoa tổng hợp và sách tham khảo chuyên sâu.', 'https://images.nxbbachkhoa.vn/Picture/2023/3/17/image-20230317172831711.jpg', 'Kệ 03 - Ngăn 02', 0.00, 25754, '2025-11-10 11:43:56.365730', 30, 36883, 0),
	(157, '111111111111111111', '3459868746734', 'NXB Chính Trị Quốc Gia', '123123', 'https://salt.tikicdn.com/cache/w300/ts/product/60/e6/99/67399f1f05c08bc58b3ed1413bfe30ee.jpg', 'Kệ 05 - Ngăn 08', 0.00, 4, '2025-11-09 03:07:41.505672', 32, 0, 112);

-- Dumping structure for table library_manager_db.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` longtext NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.categories: ~9 rows (approximately)
INSERT INTO `categories` (`Id`, `Name`) VALUES
	(1, 'Khoa học & Công nghệ'),
	(2, 'Khoa học XHi & Nhân văn'),
	(3, 'Kinh tế & Quản trị'),
	(4, 'Y học & Sức khỏe'),
	(5, 'Văn hóa - Du lịch'),
	(6, 'Giáo dục & Kỹ năng sống'),
	(7, 'Nông - Lâm - Ngư nghiệp'),
	(8, 'Ngoại ngữ'),
	(9, 'Sách Giải trí, Tham khảo'),
	(10, 'Đề cương 1'),
	(11, 'Ôn tập 3');

-- Dumping structure for table library_manager_db.categorysmalls
CREATE TABLE IF NOT EXISTS `categorysmalls` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` longtext NOT NULL,
  `CategoryId` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_CategorySmalls_CategoryId` (`CategoryId`),
  CONSTRAINT `FK_CategorySmalls_Categories_CategoryId` FOREIGN KEY (`CategoryId`) REFERENCES `categories` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.categorysmalls: ~30 rows (approximately)
INSERT INTO `categorysmalls` (`Id`, `Name`, `CategoryId`) VALUES
	(1, 'Khoa học tự nhiên', 1),
	(2, 'Khoa học ứng dụng & công nghệ', 1),
	(3, 'Lịch sử - Văn hóa', 2),
	(4, 'Triết học - Xã hội học - Tâm lý học', 2),
	(5, 'Ngôn ngữ & Văn học', 2),
	(6, 'Nghệ thuật - Mỹ thuật - Âm nhạc', 2),
	(7, 'Kinh tế học & tài chính', 3),
	(8, 'Quản trị & kinh doanh', 3),
	(9, 'Logistics & quản lý dự án', 3),
	(10, 'Y học cơ sở & lâm sàng', 4),
	(11, 'Sức khỏe cộng đồng', 4),
	(12, 'Thể dục thể thao', 4),
	(13, 'Văn hóa du lịch', 5),
	(14, 'Nghệ thuật ứng dụng', 5),
	(15, 'Giáo dục & phương pháp giảng dạy', 6),
	(16, 'Kỹ năng mềm & phát triển cá nhân', 6),
	(17, 'Sách hướng nghiệp', 6),
	(18, 'Nông nghiệp', 7),
	(19, 'Lâm nghiệp', 7),
	(20, 'Thủy sản', 7),
	(21, 'Tiếng Anh', 8),
	(22, 'Tiếng Nhật', 8),
	(23, 'Tiếng Hàn', 8),
	(24, 'Tiếng Trung', 8),
	(25, 'Ngôn ngữ khác', 8),
	(26, 'Tiểu thuyết & truyện', 9),
	(27, 'Phát triển bản thân', 9),
	(28, 'Sách tâm linh & triết lý sống', 9),
	(29, 'Sách kỹ năng thực hành', 9),
	(30, 'Sách tham khảo & bách khoa', 9),
	(32, 'Test danh mục 1', 10);

-- Dumping structure for table library_manager_db.chatmessages
CREATE TABLE IF NOT EXISTS `chatmessages` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Content` longtext NOT NULL,
  `Timestamp` datetime(6) NOT NULL,
  `ApplicationUserId` varchar(255) NOT NULL,
  `ReplyToMessageId` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ChatMessages_ApplicationUserId` (`ApplicationUserId`),
  KEY `IX_ChatMessages_ReplyToMessageId` (`ReplyToMessageId`),
  CONSTRAINT `FK_ChatMessages_AspNetUsers_ApplicationUserId` FOREIGN KEY (`ApplicationUserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ChatMessages_ChatMessages_ReplyToMessageId` FOREIGN KEY (`ReplyToMessageId`) REFERENCES `chatmessages` (`Id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.chatmessages: ~6 rows (approximately)
INSERT INTO `chatmessages` (`Id`, `Content`, `Timestamp`, `ApplicationUserId`, `ReplyToMessageId`) VALUES
	(2, 'acvd', '2025-11-07 11:36:35.204448', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(3, 'lmao', '2025-11-07 11:37:14.682385', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(5, 'alo', '2025-11-07 11:43:15.148941', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(8, 'test 3', '2025-11-07 18:35:10.736133', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(9, 'alo', '2025-11-09 00:20:59.046155', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(11, 'test', '2025-11-10 14:11:24.237092', '29f27144-7716-4772-8671-865641c6da4f', NULL),
	(13, 'dasdasd', '2025-11-10 14:11:49.796392', '826a70de-628f-49b6-b006-89929630872b', NULL),
	(14, 'clg', '2025-11-13 15:00:47.500855', '29f27144-7716-4772-8671-865641c6da4f', 11);

-- Dumping structure for table library_manager_db.comments
CREATE TABLE IF NOT EXISTS `comments` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Content` longtext NOT NULL,
  `PostedAt` datetime(6) NOT NULL,
  `ApplicationUserId` varchar(255) NOT NULL,
  `BookId` int(11) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Comments_ApplicationUserId` (`ApplicationUserId`),
  KEY `IX_Comments_BookId` (`BookId`),
  CONSTRAINT `FK_Comments_AspNetUsers_ApplicationUserId` FOREIGN KEY (`ApplicationUserId`) REFERENCES `aspnetusers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_Comments_Books_BookId` FOREIGN KEY (`BookId`) REFERENCES `books` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.comments: ~3 rows (approximately)
INSERT INTO `comments` (`Id`, `Content`, `PostedAt`, `ApplicationUserId`, `BookId`) VALUES
	(11, 'lmao', '2025-11-07 12:11:55.266698', '826a70de-628f-49b6-b006-89929630872b', 62),
	(12, 'tét', '2025-11-07 12:12:05.701027', '826a70de-628f-49b6-b006-89929630872b', 74),
	(13, 'test 2', '2025-11-07 12:12:14.115171', '826a70de-628f-49b6-b006-89929630872b', 74),
	(15, 'test', '2025-11-09 00:20:53.467940', '826a70de-628f-49b6-b006-89929630872b', 40),
	(16, 'dcm quang', '2025-11-13 14:58:48.641173', '826a70de-628f-49b6-b006-89929630872b', 40);

-- Dumping structure for table library_manager_db.loans
CREATE TABLE IF NOT EXISTS `loans` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `BookId` int(11) NOT NULL,
  `ApplicationUserId` varchar(255) NOT NULL,
  `LoanDate` datetime(6) NOT NULL,
  `DueDate` datetime(6) NOT NULL,
  `ReturnDate` datetime(6) DEFAULT NULL,
  `Status` int(11) NOT NULL,
  `FineAmount` decimal(65,30) NOT NULL,
  `IsRenewed` tinyint(1) NOT NULL,
  `LoanFee` decimal(18,2) NOT NULL DEFAULT 0.00,
  `Reason` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Loans_ApplicationUserId` (`ApplicationUserId`),
  KEY `IX_Loans_BookId` (`BookId`),
  CONSTRAINT `FK_Loans_AspNetUsers_ApplicationUserId` FOREIGN KEY (`ApplicationUserId`) REFERENCES `aspnetusers` (`Id`),
  CONSTRAINT `FK_Loans_Books_BookId` FOREIGN KEY (`BookId`) REFERENCES `books` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.loans: ~17 rows (approximately)
INSERT INTO `loans` (`Id`, `BookId`, `ApplicationUserId`, `LoanDate`, `DueDate`, `ReturnDate`, `Status`, `FineAmount`, `IsRenewed`, `LoanFee`, `Reason`) VALUES
	(7, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 14:21:09.541746', '2025-11-01 00:00:00.000000', '2025-11-09 14:21:16.183850', 1, 0.000000000000000000000000000000, 0, 291986.00, 'Đúng hạn'),
	(8, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 17:29:06.467745', '2025-11-23 00:00:00.000000', '2025-11-09 17:29:19.732466', 1, 0.000000000000000000000000000000, 0, 291986.00, 'Đúng hạn'),
	(9, 83, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 17:31:22.784728', '2025-11-23 00:00:00.000000', '2025-11-09 17:31:38.327434', 1, 0.000000000000000000000000000000, 0, 0.00, 'test'),
	(10, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 18:01:16.290150', '2025-11-23 00:00:00.000000', '2025-11-09 19:24:28.582685', 1, 0.000000000000000000000000000000, 0, 291986.00, 'Làm mất sách'),
	(11, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 19:30:51.842936', '2025-11-10 00:00:00.000000', '2025-11-09 19:32:00.994401', 1, 300000.000000000000000000000000000000, 0, 291986.00, 'Rách/Hỏng sách'),
	(12, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 19:50:58.391530', '2025-11-23 00:00:00.000000', '2025-11-09 19:51:24.350765', 1, 9999999.000000000000000000000000000000, 0, 291986.00, 'ngu'),
	(13, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-09 20:00:06.191720', '2025-11-23 00:00:00.000000', '2025-11-09 20:00:13.767499', 1, 300000.000000000000000000000000000000, 0, 291986.00, 'Rách/Hỏng sách'),
	(14, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-10 13:50:50.492942', '2025-11-24 00:00:00.000000', '2025-11-10 13:51:06.639760', 1, 0.000000000000000000000000000000, 0, 291986.00, 'Đúng hạn'),
	(15, 46, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-10 14:07:16.001505', '2025-11-24 00:00:00.000000', '2025-11-10 14:07:47.956491', 1, 1231231231.000000000000000000000000000000, 0, 143796.00, 'ngu vc'),
	(16, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-13 14:54:26.183747', '2025-11-27 00:00:00.000000', '2025-11-13 14:55:01.917787', 1, 300000.000000000000000000000000000000, 0, 291986.00, 'Rách/Hỏng sách'),
	(17, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 12:46:55.182523', '2025-11-30 00:00:00.000000', '2025-11-16 12:48:01.822624', 1, 0.000000000000000000000000000000, 0, 291986.00, 'Đúng hạn'),
	(18, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 12:51:15.362845', '2025-11-30 00:00:00.000000', '2025-11-16 12:51:21.771217', 1, 1000000.000000000000000000000000000000, 0, 291986.00, 'Làm mất sách'),
	(19, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-14 13:05:11.698898', '2025-11-14 14:05:11.698898', NULL, 2, 0.000000000000000000000000000000, 1, 291986.00, NULL),
	(21, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 13:23:22.506110', '2025-12-07 00:00:00.000000', NULL, 0, 0.000000000000000000000000000000, 1, 291986.00, NULL),
	(22, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 13:27:29.842262', '2025-12-05 00:00:00.000000', '2025-11-16 13:27:52.721997', 1, 0.000000000000000000000000000000, 1, 291986.00, 'Đúng hạn'),
	(23, 81, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 14:00:40.920094', '2025-11-30 00:00:00.000000', '2025-11-16 14:01:14.358328', 1, 1000000.000000000000000000000000000000, 1, 291986.00, 'Làm mất sách'),
	(24, 84, '29f27144-7716-4772-8671-865641c6da4f', '2025-11-16 16:32:36.879022', '2025-11-30 00:00:00.000000', NULL, 0, 0.000000000000000000000000000000, 0, 0.00, NULL);

-- Dumping structure for table library_manager_db.__efmigrationshistory
CREATE TABLE IF NOT EXISTS `__efmigrationshistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table library_manager_db.__efmigrationshistory: ~16 rows (approximately)
INSERT INTO `__efmigrationshistory` (`MigrationId`, `ProductVersion`) VALUES
	('20251029075659_InitialDatabaseSetup', '8.0.21'),
	('20251029083921_AddIdentitySchema', '8.0.21'),
	('20251030053408_AddViewCountToBook', '8.0.21'),
	('20251101022656_AddDateAddedToBook', '8.0.21'),
	('20251102082603_AddBalanceToUser', '8.0.21'),
	('20251102095402_Add_isAdmin_Column_To_User', '8.0.21'),
	('20251103063019_AddParentCategoryRelationship', '8.0.21'),
	('20251103071559_AddCategorySmallId_Nullable', '8.0.21'),
	('20251103080002_FinalizeCategorySchema', '8.0.21'),
	('20251104062107_AddLikeCommentFeatures', '8.0.21'),
	('20251107040255_AddChatMessages', '8.0.21'),
	('20251108074808_AddStockQuantityToBook', '8.0.21'),
	('20251108142317_AddUserDeleteCascadeRules', '8.0.21'),
	('20251109060205_AddLoanSystem', '8.0.21'),
	('20251109063012_AddLoanFeeToLoan', '8.0.21'),
	('20251109065447_AddReasonToLoan', '8.0.21');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
