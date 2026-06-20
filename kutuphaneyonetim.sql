-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 20 Haz 2026, 15:42:26
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `kutuphaneyonetim`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kategoriler`
--

CREATE TABLE `kategoriler` (
  `KategoriID` int(11) NOT NULL,
  `KategoriAdi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kategoriler`
--

INSERT INTO `kategoriler` (`KategoriID`, `KategoriAdi`) VALUES
(1, 'Dünya Klasikleri'),
(2, 'Türk Edebiyatı'),
(3, 'Bilim Kurgu / Distopya'),
(4, 'Felsefe'),
(5, 'Tarih'),
(6, 'Biyografi'),
(7, 'Psikoloji'),
(8, 'Polisiye'),
(9, 'Şiir'),
(10, 'Deneme');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitaplar`
--

CREATE TABLE `kitaplar` (
  `KitapID` int(11) NOT NULL,
  `KitapAdi` varchar(100) NOT NULL,
  `SayfaSayisi` int(11) DEFAULT NULL,
  `YayinYili` int(11) DEFAULT NULL,
  `YazarID` int(11) DEFAULT NULL,
  `KategoriID` int(11) DEFAULT NULL,
  `YayineviID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `kitaplar`
--

INSERT INTO `kitaplar` (`KitapID`, `KitapAdi`, `SayfaSayisi`, `YayinYili`, `YazarID`, `KategoriID`, `YayineviID`) VALUES
(1, 'Suç ve Ceza', 687, 2018, 1, 1, 1),
(2, 'Kürk Mantolu Madonna', 160, 2015, 2, 2, 3),
(3, '1984', 352, 2010, 3, 3, 2),
(4, 'Dönüşüm', 80, 2020, 4, 1, 1),
(5, 'Yabancı', 112, 2013, 5, 4, 2),
(6, 'İnce Memed 1', 436, 2005, 6, 2, 3),
(7, 'Bir Ömür Nasıl Yaşanır', 288, 2019, 7, 5, 5),
(8, 'Satranç', 83, 2012, 8, 1, 1),
(9, 'Sinekli Bakkal', 387, 2008, 9, 2, 2),
(10, 'Tutunamayanlar', 724, 2014, 10, 2, 4);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `oduncalanlar`
--

CREATE TABLE `oduncalanlar` (
  `OduncID` int(11) NOT NULL,
  `OgrenciAdi` varchar(50) NOT NULL,
  `OgrenciSoyadi` varchar(50) NOT NULL,
  `KitapID` int(11) DEFAULT NULL,
  `OduncTarihi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `oduncalanlar`
--

INSERT INTO `oduncalanlar` (`OduncID`, `OgrenciAdi`, `OgrenciSoyadi`, `KitapID`, `OduncTarihi`) VALUES
(1, 'Ahmet', 'Yılmaz', 1, '2026-06-01'),
(2, 'Ayşe', 'Kaya', 3, '2026-06-02'),
(3, 'Mehmet', 'Demir', 2, '2026-06-03'),
(4, 'Fatma', 'Çelik', 6, '2026-06-04'),
(5, 'Ali', 'Öztürk', 10, '2026-06-05'),
(6, 'Zeynep', 'Aydın', 7, '2026-06-06'),
(7, 'Mustafa', 'Yıldız', 9, '2026-06-07'),
(8, 'Elif', 'Şahin', 5, '2026-06-08'),
(9, 'Can', 'Arslan', 4, '2026-06-09'),
(10, 'Merve', 'Yurt', 8, '2026-06-10');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yayinevleri`
--

CREATE TABLE `yayinevleri` (
  `YayineviID` int(11) NOT NULL,
  `YayineviAdi` varchar(100) NOT NULL,
  `Adres` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `yayinevleri`
--

INSERT INTO `yayinevleri` (`YayineviID`, `YayineviAdi`, `Adres`) VALUES
(1, 'İş Bankası Kültür Yayınları', 'İstanbul'),
(2, 'Can Yayınları', 'İstanbul'),
(3, 'Yapı Kredi Yayınları', 'İstanbul'),
(4, 'İletişim Yayınları', 'İstanbul'),
(5, 'Kronik Kitap', 'İstanbul'),
(6, 'Everest Yayınları', 'İstanbul'),
(7, 'Dergah Yayınları', 'İstanbul'),
(8, 'Metis Yayınları', 'İstanbul'),
(9, 'İthaki Yayınları', 'İstanbul'),
(10, 'Pegasus Yayınları', 'İstanbul');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yazarlar`
--

CREATE TABLE `yazarlar` (
  `YazarID` int(11) NOT NULL,
  `YazarAdi` varchar(50) NOT NULL,
  `YazarSoyadi` varchar(50) NOT NULL,
  `DogumYili` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `yazarlar`
--

INSERT INTO `yazarlar` (`YazarID`, `YazarAdi`, `YazarSoyadi`, `DogumYili`) VALUES
(1, 'Fyodor', 'Dostoyevski', 1821),
(2, 'Sabahattin', 'Ali', 1907),
(3, 'George', 'Orwell', 1903),
(4, 'Franz', 'Kafka', 1883),
(5, 'Albert', 'Camus', 1913),
(6, 'Yaşar', 'Kemal', 1923),
(7, 'İlber', 'Ortaylı', 1947),
(8, 'Stefan', 'Zweig', 1881),
(9, 'Halide Edib', 'Adıvar', 1884),
(10, 'Oğuz', 'Atay', 1934);

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `kategoriler`
--
ALTER TABLE `kategoriler`
  ADD PRIMARY KEY (`KategoriID`);

--
-- Tablo için indeksler `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD PRIMARY KEY (`KitapID`),
  ADD KEY `YazarID` (`YazarID`),
  ADD KEY `KategoriID` (`KategoriID`),
  ADD KEY `YayineviID` (`YayineviID`);

--
-- Tablo için indeksler `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  ADD PRIMARY KEY (`OduncID`),
  ADD KEY `KitapID` (`KitapID`);

--
-- Tablo için indeksler `yayinevleri`
--
ALTER TABLE `yayinevleri`
  ADD PRIMARY KEY (`YayineviID`);

--
-- Tablo için indeksler `yazarlar`
--
ALTER TABLE `yazarlar`
  ADD PRIMARY KEY (`YazarID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `kategoriler`
--
ALTER TABLE `kategoriler`
  MODIFY `KategoriID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `kitaplar`
--
ALTER TABLE `kitaplar`
  MODIFY `KitapID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  MODIFY `OduncID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `yayinevleri`
--
ALTER TABLE `yayinevleri`
  MODIFY `YayineviID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `yazarlar`
--
ALTER TABLE `yazarlar`
  MODIFY `YazarID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `kitaplar`
--
ALTER TABLE `kitaplar`
  ADD CONSTRAINT `kitaplar_ibfk_1` FOREIGN KEY (`YazarID`) REFERENCES `yazarlar` (`YazarID`),
  ADD CONSTRAINT `kitaplar_ibfk_2` FOREIGN KEY (`KategoriID`) REFERENCES `kategoriler` (`KategoriID`),
  ADD CONSTRAINT `kitaplar_ibfk_3` FOREIGN KEY (`YayineviID`) REFERENCES `yayinevleri` (`YayineviID`);

--
-- Tablo kısıtlamaları `oduncalanlar`
--
ALTER TABLE `oduncalanlar`
  ADD CONSTRAINT `oduncalanlar_ibfk_1` FOREIGN KEY (`KitapID`) REFERENCES `kitaplar` (`KitapID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
