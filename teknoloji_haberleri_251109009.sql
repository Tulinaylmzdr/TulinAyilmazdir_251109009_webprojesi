-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 03 Haz 2026, 22:10:25
-- Sunucu sürümü: 8.0.46
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `teknoloji_haberleri_251109009`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `251109009_haberler`
--

CREATE TABLE `251109009_haberler` (
  `id` int NOT NULL,
  `baslik` varchar(255) DEFAULT NULL,
  `ozet` text,
  `kategori_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `251109009_kategoriler`
--

CREATE TABLE `251109009_kategoriler` (
  `id` int NOT NULL,
  `kategori_adi` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `251109009_kategoriler`
--

INSERT INTO `251109009_kategoriler` (`id`, `kategori_adi`) VALUES
(1, 'Yapay Zeka'),
(2, 'Mobil Teknoloji'),
(3, 'Donanım'),
(4, 'Yazılım'),
(5, 'Oyun');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `251109009_kullanicilar`
--

CREATE TABLE `251109009_kullanicilar` (
  `id` int NOT NULL,
  `ad_soyad` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `sifre` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Tablo döküm verisi `251109009_kullanicilar`
--

INSERT INTO `251109009_kullanicilar` (`id`, `ad_soyad`, `email`, `sifre`) VALUES
(1, 'admin', 'admin123@gmail.com', 'admin123'),
(2, 'denem', 'deneme123@gmail.com', 'deneme123'),
(3, 'denem', 'deneme123@gmail.com', 'deneme123'),
(4, 'tülin', 'tulin123@gmail.com', 'tülin123');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `251109009_haberler`
--
ALTER TABLE `251109009_haberler`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Tablo için indeksler `251109009_kategoriler`
--
ALTER TABLE `251109009_kategoriler`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `251109009_kullanicilar`
--
ALTER TABLE `251109009_kullanicilar`
  ADD PRIMARY KEY (`id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `251109009_haberler`
--
ALTER TABLE `251109009_haberler`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `251109009_kategoriler`
--
ALTER TABLE `251109009_kategoriler`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `251109009_kullanicilar`
--
ALTER TABLE `251109009_kullanicilar`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `251109009_haberler`
--
ALTER TABLE `251109009_haberler`
  ADD CONSTRAINT `251109009_haberler_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `251109009_kategoriler` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
