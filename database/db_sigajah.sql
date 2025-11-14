/*
SQLyog Professional v12.5.1 (64 bit)
MySQL - 10.4.24-MariaDB : Database - db_sigajah
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`db_sigajah` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `db_sigajah`;

/*Table structure for table `tbl_kategori` */

DROP TABLE IF EXISTS `tbl_kategori`;

CREATE TABLE `tbl_kategori` (
  `id_kategori` int(11) NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(255) NOT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_kategori` */

insert  into `tbl_kategori`(`id_kategori`,`nama_kategori`) values 
(1,'Baby Sitter'),
(2,'Tukang Kebun'),
(3,'Supir'),
(4,'Pembantu');

/*Table structure for table `tbl_pekerja` */

DROP TABLE IF EXISTS `tbl_pekerja`;

CREATE TABLE `tbl_pekerja` (
  `id_pekerja` int(11) NOT NULL AUTO_INCREMENT,
  `anggota_id` varchar(50) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `tarif` varchar(8) NOT NULL,
  `deskripsi` text NOT NULL,
  PRIMARY KEY (`id_pekerja`),
  UNIQUE KEY `anggota_id` (`anggota_id`),
  KEY `id_kategori` (`id_kategori`),
  CONSTRAINT `id_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `tbl_kategori` (`id_kategori`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tbl_pekerja_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `tbl_user` (`anggota_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_pekerja` */

insert  into `tbl_pekerja`(`id_pekerja`,`anggota_id`,`id_kategori`,`tarif`,`deskripsi`) values 
(12,'AG0010',4,'40000','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Proin ultricies neque sit amet lorem feugiat pharetra. Suspendisse sit amet viverra mauris, sed commodo orci. Phasellus a libero orci. '),
(13,'AG0011',3,'35000','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Proin ultricies neque sit amet lorem feugiat pharetra. Suspendisse sit amet viverra mauris, sed commodo orci. Phasellus a libero orci. '),
(14,'AG0013',3,'50000','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Proin ultricies neque sit amet lorem feugiat pharetra. Suspendisse sit amet viverra mauris, sed commodo orci. Phasellus a libero orci. '),
(15,'AG0014',1,'35000','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Proin ultricies neque sit amet lorem feugiat pharetra. Suspendisse sit amet viverra mauris, sed commodo orci. Phasellus a libero orci. ');

/*Table structure for table `tbl_rating` */

DROP TABLE IF EXISTS `tbl_rating`;

CREATE TABLE `tbl_rating` (
  `id_rating` int(5) NOT NULL AUTO_INCREMENT,
  `rating` varchar(30) NOT NULL,
  `nilai` int(1) NOT NULL,
  `icon` text NOT NULL,
  PRIMARY KEY (`id_rating`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

/*Data for the table `tbl_rating` */

insert  into `tbl_rating`(`id_rating`,`rating`,`nilai`,`icon`) values 
(6,'Sangat Puas',5,'<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>'),
(7,'Puas',4,'<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>'),
(8,'Cukup',3,'<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>'),
(9,'Buruk',2,'<i class=\"fa fa-star\" aria-hidden=\"true\"></i>\r\n<i class=\"fa fa-star\" aria-hidden=\"true\"></i>'),
(10,'Sangat Buruk',1,'<i class=\"fa fa-star\" aria-hidden=\"true\"></i>');

/*Table structure for table `tbl_sewa` */

DROP TABLE IF EXISTS `tbl_sewa`;

CREATE TABLE `tbl_sewa` (
  `id_sewa` int(11) NOT NULL AUTO_INCREMENT,
  `sewa_id` varchar(255) NOT NULL,
  `anggota_id` varchar(255) NOT NULL,
  `anggota_id_pekerja` varchar(255) NOT NULL,
  `id_status_sewa` int(11) NOT NULL DEFAULT 1,
  `tgl_sewa` varchar(255) NOT NULL,
  `jam_mulai` time NOT NULL,
  `lama_sewa` int(11) NOT NULL,
  `metode_pembayaran` enum('Cash','Transfer') NOT NULL,
  `id_status_pembayaran` int(11) NOT NULL DEFAULT 1,
  `tgl_balik` varchar(255) NOT NULL,
  `id_rating` int(5) NOT NULL,
  `saran` text DEFAULT NULL,
  `kritik` text DEFAULT NULL,
  `tgl_kembali` varchar(255) DEFAULT NULL,
  `keterangan_pembayaran` text NOT NULL,
  `bukti_bayar` text NOT NULL,
  `notif` enum('admin','pekerja','customer','selesai') NOT NULL DEFAULT 'admin',
  `total_bayar` int(11) NOT NULL,
  PRIMARY KEY (`id_sewa`),
  KEY `anggota_id` (`anggota_id`),
  KEY `anggota_id_pekerja` (`anggota_id_pekerja`),
  KEY `id_status_sewa` (`id_status_sewa`),
  KEY `id_status_pembayaran` (`id_status_pembayaran`),
  CONSTRAINT `id_status_pembayaran` FOREIGN KEY (`id_status_pembayaran`) REFERENCES `tbl_status_pembayaran` (`id_status_pembayaran`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `id_status_sewa` FOREIGN KEY (`id_status_sewa`) REFERENCES `tbl_status_sewa` (`id_status_sewa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tbl_sewa_ibfk_1` FOREIGN KEY (`anggota_id`) REFERENCES `tbl_user` (`anggota_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tbl_sewa_ibfk_2` FOREIGN KEY (`anggota_id_pekerja`) REFERENCES `tbl_pekerja` (`anggota_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_sewa` */

insert  into `tbl_sewa`(`id_sewa`,`sewa_id`,`anggota_id`,`anggota_id_pekerja`,`id_status_sewa`,`tgl_sewa`,`jam_mulai`,`lama_sewa`,`metode_pembayaran`,`id_status_pembayaran`,`tgl_balik`,`id_rating`,`saran`,`kritik`,`tgl_kembali`,`keterangan_pembayaran`,`bukti_bayar`,`notif`,`total_bayar`) values 
(42,'SW001','AG002','AG0011',3,'2023-05-31','09:00:00',4,'Transfer',4,'',6,'tes','Tes','2023-05-31','','1685511394-ll.jpg','admin',140000),
(43,'SW001','AG002','AG0013',3,'2023-05-31','09:00:00',4,'Transfer',4,'',6,'tes','Tes','2023-05-31','','1685511394-ll.jpg','admin',200000),
(45,'SW0044','AG002','AG0011',3,'2023-05-31','10:00:00',8,'Cash',3,'',7,'mantap',' Mantap','2023-05-31','','','admin',280000),
(46,'SW0046','AG002','AG0011',3,'2023-06-05','12:03:00',4,'Cash',3,'',7,'mantap','Mantap','2023-06-05','','1685967385-listen-to-music-with-a-smartphone-girl-hd-picture-5f4b4174d541df61213164f2.jpg','admin',140000),
(47,'SW0047','AG002','AG0013',3,'2023-06-05','11:00:00',8,'Cash',3,'',8,'sda','a','2023-06-07','','','admin',400000),
(48,'SW0048','AG0012','AG0010',3,'2023-06-07','09:00:00',8,'Transfer',4,'',6,'ads','asd','2023-06-07','','1686104352-ss.png','admin',320000),
(49,'SW0049','AG002','AG0014',1,'2023-06-16','09:11:00',4,'Transfer',1,'',0,NULL,NULL,'0','','','admin',140000);

/*Table structure for table `tbl_status_pembayaran` */

DROP TABLE IF EXISTS `tbl_status_pembayaran`;

CREATE TABLE `tbl_status_pembayaran` (
  `id_status_pembayaran` int(11) NOT NULL AUTO_INCREMENT,
  `status_pembayaran` enum('Pembayaran Cash','Belum Dibayar','Menunggu','Lunas','Gagal') NOT NULL,
  PRIMARY KEY (`id_status_pembayaran`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_status_pembayaran` */

insert  into `tbl_status_pembayaran`(`id_status_pembayaran`,`status_pembayaran`) values 
(1,'Belum Dibayar'),
(2,'Menunggu'),
(3,'Pembayaran Cash'),
(4,'Lunas'),
(5,'Gagal');

/*Table structure for table `tbl_status_sewa` */

DROP TABLE IF EXISTS `tbl_status_sewa`;

CREATE TABLE `tbl_status_sewa` (
  `id_status_sewa` int(11) NOT NULL AUTO_INCREMENT,
  `status_sewa` enum('Menunggu','Bekerja','Selesai','Dibatalkan') NOT NULL,
  PRIMARY KEY (`id_status_sewa`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_status_sewa` */

insert  into `tbl_status_sewa`(`id_status_sewa`,`status_sewa`) values 
(1,'Menunggu'),
(2,'Bekerja'),
(3,'Selesai'),
(4,'Dibatalkan');

/*Table structure for table `tbl_user` */

DROP TABLE IF EXISTS `tbl_user`;

CREATE TABLE `tbl_user` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `anggota_id` varchar(50) NOT NULL,
  `user` varchar(255) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `level` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tempat_lahir` varchar(255) NOT NULL,
  `tgl_lahir` varchar(255) NOT NULL,
  `jenkel` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `telepon` varchar(25) NOT NULL,
  `email` varchar(255) NOT NULL,
  `tgl_bergabung` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `rekening` text NOT NULL,
  `status` enum('Aktif','Non Aktif') NOT NULL DEFAULT 'Aktif',
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `anggota_id` (`anggota_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4;

/*Data for the table `tbl_user` */

insert  into `tbl_user`(`id_user`,`anggota_id`,`user`,`pass`,`level`,`nama`,`tempat_lahir`,`tgl_lahir`,`jenkel`,`alamat`,`telepon`,`email`,`tgl_bergabung`,`foto`,`rekening`,`status`) values 
(1,'AG001','riri','202cb962ac59075b964b07152d234b70','Pemilik','Ririn','Solo','2000-05-10','Laki-Laki','Yogyakarta','081234567890','rianto@gmail.com','2019-11-20','1685367022-user.jpg','081232211 Bank BCA a.n Andre Taulani',''),
(2,'AG002','ayu','202cb962ac59075b964b07152d234b70','Customer','Ayu','Pati','2002-06-22','Perempuan','Pati','082123456789','silvaniviolita@gmail.com','2021-08-30','1683872301-1683092923-profile2.png','','Aktif'),
(3,'AG003','sosha','202cb962ac59075b964b07152d234b70','Admin','Sosha','Cilacap','2001-01-12','Perempuan','Cilacap','085212237907','arlinda@gmail.com','2022-01-20','1683872290-1683092923-profile2.png','','Aktif'),
(10,'AG0010','ali','202cb962ac59075b964b07152d234b70','Pekerja','Ali','Cilacap','1994-12-12','Laki-Laki','hkkkj','0899993341','a.y@gmail.com','2023-05-03','1685368376-user.jpg','',''),
(11,'AG0011','anggi','202cb962ac59075b964b07152d234b70','Pekerja','Reza','Cilacap','1994-02-03','Laki-Laki','asda','08122242131','a.yulistianto@gmail.com','2023-05-03','1683116852-user_1683087244.png','','Aktif'),
(12,'AG0012','anggi1','202cb962ac59075b964b07152d234b70','Customer','Anggi Yulistianto','Cilacap','1993-10-31','Laki-Laki','Cilacap','081231123321','a@gm.com','2023-05-07','1683872311-1683872290-1683092923-profile2.png','','Aktif'),
(13,'AG0013','ari','202cb962ac59075b964b07152d234b70','Pekerja','Ari','Cilacap','1992-10-21','Laki-Laki','Jln Kawi','08912331231','a.yulistianto@gmail.com','2023-05-12','1683872264-1683116852-user_1683087244.png','','Aktif'),
(14,'AG0014','dwi','202cb962ac59075b964b07152d234b70','Pekerja','Dwi','Cilacap','2004-11-12','Perempuan','Cilacap','08912331231','dwi@gmail.com','2023-05-12','1683873790-1683092923-profile2.png','','Aktif');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
