-- Database Dump: Sistem Rekomendasi Pariwisata Sumbawa Barat & Sumbawa (NTB)
-- Dataset Diperluas: 35 Destinasi Wisata Asli dengan Multi-Atribut Keywords sebagai Acuan Presisi
-- Format: MySQL / MariaDB (Kompatibel dengan Laragon & XAMPP)

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `rec_wisata_sumbawa` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `rec_wisata_sumbawa`;

DROP TABLE IF EXISTS `wisata`;

CREATE TABLE `wisata` (
  `id_wisata` int(11) NOT NULL AUTO_INCREMENT,
  `nama_wisata` varchar(255) NOT NULL,
  `lokasi_kecamatan` varchar(100) NOT NULL,
  `kabupaten` varchar(100) NOT NULL,
  `kategori` varchar(100) NOT NULL,
  `harga_tiket` varchar(100) NOT NULL,
  `fasilitas` varchar(255) NOT NULL,
  `kata_kunci` varchar(500) NOT NULL,
  `foto_url` varchar(255) NOT NULL,
  `deskripsi_wisata` text NOT NULL,
  PRIMARY KEY (`id_wisata`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `wisata` (`id_wisata`, `nama_wisata`, `lokasi_kecamatan`, `kabupaten`, `kategori`, `harga_tiket`, `fasilitas`, `kata_kunci`, `foto_url`, `deskripsi_wisata`) VALUES
(1, 'Pantai Maluk', 'Maluk', 'Sumbawa Barat', 'Pantai & Surfing', 'Gratis', 'Gazebo, Warung Makan, Toilet, Parkir, Spot Selancar, Penginapan', 'pantai, surfing, ombak kidal, super suck, pasir putih, sunset, teluk, penyu, olahraga air, pesisir', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
'Pantai Maluk merupakan ikon pariwisata bahari utama di Kecamatan Maluk Kabupaten Sumbawa Barat. Pantai ini sangat terkenal di kalangan peselancar mancanegara berkat gulungan ombak kidal yang dijuluki Super Suck yang menantang dan konsisten. Memiliki hamparan pasir putih bersih yang lembut garis pantai berbentuk teluk melengkung indah dan air laut gradasi toska yang jernih. Selain surfing Pantai Maluk sangat cocok untuk rekreasi keluarga menikmati pemandangan matahari terbenam sunset yang memukau serta konservasi penangkaran penyu laut alami.'),

(2, 'Pantai Benete', 'Maluk', 'Sumbawa Barat', 'Pantai & Kuliner', 'Gratis', 'Dermaga, Warung Ikan Bakar, Mushola, Area Parkir Luas', 'pantai, dermaga kapal, ikan bakar, kuliner laut, bukit hijau, ombak tenang, sunset, santai keluarga, maluk', 'https://images.unsplash.com/photo-1519046904884-53103b34b206?w=800&q=80',
'Pantai Benete berlokasi strategis di dekat Pelabuhan Benete Kecamatan Maluk Sumbawa Barat. Pantai ini menjadi destinasi favorit masyarakat lokal untuk berwisata sore hari dan berburu kuliner ikan laut bakar segar khas pesisir. Menawarkan pemandangan bukit bukit hijau yang mengelilingi teluk serta aktivitas kapal penyeberangan. Ombak di pantai ini relatif tenang dan aman sehingga cocok untuk santai keluarga duduk di gazebo tepi pantai dan menikmati angin sepoi sepoi laut lepas.'),

(3, 'Pantai Balas Maluk', 'Maluk', 'Sumbawa Barat', 'Pantai & Alam', 'Gratis', 'Spot Mancing, Area Pasir, Parkir Alami', 'pantai, pasir putih, tebing batu, ombak tenang, hidden gem, memancing, panorama laut, maluk, berenang', 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=800&q=80',
'Pantai Balas di Kecamatan Maluk merupakan teluk pantai pasir putih yang masih sangat alami dan asri. Diapit gugusan tebing karang alami yang kokoh pantai ini menyajikan air laut bening kristal dengan ombak yang bersahabat untuk berenang dan memancing ikan karang. Pantai ini menjadi tempat pelarian yang sempurna bagi wisatawan yang mendambakan kedamaian dan suasana pantai privat di kawasan Maluk.'),

(4, 'Pantai Pasir Putih Maluk', 'Maluk', 'Sumbawa Barat', 'Pantai & Alam', 'Gratis', 'Gazebo Pantai, Toilet, Warung Kelapa Muda', 'pantai, pasir putih, berenang, santai keluarga, sunset, gazebo, rekreasi, maluk, panorama laut', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?w=800&q=80',
'Pantai Pasir Putih Maluk membentang indah di kawasan pesisir Maluk menyuguhkan butiran pasir putih halus yang nyaman untuk berjalan bertelanjang kaki. Kawasan pantai ini sangat digemari keluarga untuk piknik sore hari berenang di bibir pantai dan mencicipi kelapa muda segar sembari menunggu siluet matahari tenggelam di cakrawala laut lepas.'),

(5, 'Bukit Maluk Indah', 'Maluk', 'Sumbawa Barat', 'Dataran Tinggi & Panorama', 'Gratis', 'Spot Foto, Jalur Tracking, Gazebo Puncak', 'bukit, panorama ketinggian, teluk maluk, spot foto, sunrise, sunset, perbukitan, pemandangan laut, maluk', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800&q=80',
'Bukit Maluk Indah menjulang di atas kawasan teluk Maluk memberikan sudut pandang lanskap 180 derajat yang menakjubkan ke arah garis Pantai Maluk dan birunya Samudera Hindia. Dari puncak bukit ini pengunjung dapat mengabadikan pemandangan kapal kapal nelayan kontur perbukitan hijau serta matahari terbit dan terbenam yang memukau.'),

(6, 'Pantai Yoyo Sekongkang', 'Sekongkang', 'Sumbawa Barat', 'Pantai & Surfing', 'Rp 10.000', 'Surf Camp, Kafe, Rental Papan Selancar, Area Camping', 'pantai, surfing, ombak barrel, the hook, pasir putih, tebing karang, surf camp, olahraga air, sekongkang', 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?w=800&q=80',
'Pantai Yoyo di Sekongkang Bawah merupakan salah satu surga selancar ombak surfing kelas dunia di Sumbawa Barat yang bertetangga dekat dengan Maluk. Pantai ini memiliki dua titik ombak utama yaitu The Hook dan The Wedge yang menghasilkan pipa ombak barrel sempurna bagi peselancar profesional. Diapit tebing batu karang eksotis dan hamparan pasir putih bersih Pantai Yoyo menyajikan panorama alam liar yang sangat mempesona serta penginapan bergaya surf camp ramah wisatawan.'),

(7, 'Pantai Tropical', 'Sekongkang', 'Sumbawa Barat', 'Pantai & Surfing', 'Rp 10.000', 'Resort Mewah, Restoran, Kolam Renang, Akses Pantai Privat', 'pantai, resort tropis, surfing, pasir putih luas, sunset, pohon kelapa, ombak samudera, liburan eksklusif, sekongkang', 'https://images.unsplash.com/photo-1540555700478-4be289fbecef?w=800&q=80',
'Pantai Tropical terletak di Sekongkang Sumbawa Barat terkenal dengan keindahan hamparan pasir putih yang sangat luas dan deretan pohon kelapa yang asri. Pantai ini menghadap langsung ke Samudera Hindia dengan ombak selancar yang konsisten. Keberadaan resort berarsitektur tropis modern menjadikan kawasan ini destinasi liburan favorit bagi wisatawan yang menginginkan ketenangan suasana pantai eksklusif dan menikmati senja matahari terbenam.'),

(8, 'Pantai Lawar', 'Sekongkang', 'Sumbawa Barat', 'Pantai & Alam', 'Gratis', 'Spot Foto, Jalur Tracking, Parkir Alami', 'pantai, teluk tersembunyi, pasir putih halus, tebing karang, air biru jernih, hidden gem, ketenangan, berenang, sekongkang', 'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?w=800&q=80',
'Pantai Lawar merupakan hidden gem permata tersembunyi di Sekongkang Sumbawa Barat. Berada di sebuah teluk kecil yang diapit formasi dua bukit karang kokoh pantai ini memiliki pasir putih lembut air laut biru kristal dan suasana yang sangat hening privat. Ombak di area bibir pantai cukup bersahabat untuk berenang santai saat air surut serta menjadi lokasi ideal untuk melepas penat dari hiruk pikuk keramaian kota.'),

(9, 'Pantai Rantung Sekongkang', 'Sekongkang', 'Sumbawa Barat', 'Pantai & Surfing', 'Gratis', 'Homestay Peselancar, Warung Kopi, Persewaan Papan', 'pantai, surfing, ombak konsisten, pasir putih, homestay peselancar, sunset, warung pantai, sekongkang', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800&q=80',
'Pantai Rantung adalah titik selancar favorit lainnya di pesisir Sekongkang Sumbawa Barat. Memiliki ombak selancar yang ramah bagi peselancar tingkat menengah hingga mahir. Hamparan pasir putihnya luas dihiasi jejeran homestay kayu tradisional kafe tepi pantai dan suasana komunitas peselancar mancanegara yang ramah dan hangat.'),

(10, 'Pantai Alang-Alang', 'Sekongkang', 'Sumbawa Barat', 'Pantai & Petualangan', 'Gratis', 'Jalur Trekking Alami, Area Memancing', 'pantai, tebing terjal, ombak besar, memancing tebing, panorama eksotis, alam liar, sekongkang, petualangan', 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&q=80',
'Pantai Alang Alang menyuguhkan karakter pesisir selatan Sumbawa Barat yang liar dan gagah. Formasi tebing batu karang terjal yang dihantam deburan ombak besar Samudera Hindia menjadikannya spot favorit bagi para penghobi mancing tebing rock fishing dan pecinta fotografi lanskap pemandangan dramatis.'),

(11, 'Pantai Jelenga Scar Reef', 'Jereweh', 'Sumbawa Barat', 'Pantai & Surfing', 'Gratis', 'Homestay, Warung Makan, Mushola, Spot Snorkeling', 'pantai, surfing dunia, scar reef, ombak cepat tubular, laguna toska, pasir putih, snorkeling, jereweh', 'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?w=800&q=80',
'Pantai Jelenga di Kecamatan Jereweh Sumbawa Barat merupakan rumah bagi spot selancar legendaris dunia bernama Scar Reef. Karang bawah laut yang unik menciptakan gelombang ombak tubular yang sangat panjang dan cepat. Menariknya di bagian tepi pantai terdapat laguna air laut tenang berwarna hijau toska dengan hamparan pasir putih halus yang sangat aman untuk berenang anak anak dan rekreasi keluarga.'),

(12, 'Air Terjun Kalela', 'Jereweh', 'Sumbawa Barat', 'Alam & Air Terjun', 'Rp 5.000', 'Jalur Tangga, Gazebo, Toilet Alami, Area Parkir', 'air terjun, kolam alami, air toska, tebing kapur bertingkat, hutan tropis, pemandian alami, sejuk, jereweh', 'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=800&q=80',
'Air Terjun Kalela atau Riam Kalela terletak di Desa Beru Kecamatan Jereweh Sumbawa Barat tak jauh dari perbatasan Maluk. Air terjun ini menyuguhkan kolam alami air tawar berwarna hijau toska segar yang terbentuk di bawah tebing batuan kapur bertingkat eksotis. Dikelilingi rimbunnya kanopi pohon hutan hujan tropis Kalela menjadi tempat rekreasi pemandian alam yang menyejukkan tubuh setelah seharian berjemur di pantai pantai Sumbawa Barat.'),

(13, 'Gua Alam Liang Petang', 'Jereweh', 'Sumbawa Barat', 'Alam & Petualangan', 'Rp 5.000', 'Pemandu Lokal, Lampu Senter, Jalur Goa', 'gua alami, stalaktit, stalagmit, wisata geologi, petualangan alam, kegelapan, fosil purba, jereweh', 'https://images.unsplash.com/photo-1590059390046-5381f9b1df09?w=800&q=80',
'Gua Liang Petang merupakan situs gua karst purba di Kecamatan Jereweh Sumbawa Barat. Di dalam gua terdapat pilar pilar stalaktit dan stalagmit megah yang terbentuk selama ribuan tahun serta lorong petualangan geologi yang menantang. Objek ini sangat memikat bagi pecinta caving petualangan gua dan penelusuran sejarah purbakala bumi Sumbawa.'),

(14, 'Air Terjun Ai Mual', 'Brang Rea', 'Sumbawa Barat', 'Alam & Air Terjun', 'Rp 5.000', 'Jalur Trekking Hutan, Area Piknik, Parkir Kendaraan', 'air terjun, mata air pegunungan, hutan lindung, aliran sungai jernih, trekking alam, sejuk, brang rea', 'https://images.unsplash.com/photo-1473448912268-2022ce9509d8?w=800&q=80',
'Air Terjun Ai Mual berlokasi di kawasan perbukitan hijau Kecamatan Brang Rea Kabupaten Sumbawa Barat. Menawarkan panorama aliran air terjun jernih alami yang bersumber langsung dari mata air pegunungan hutan lindung. Suasana sekitar masih sangat asri dan alami diiringi kicauan burung hutan tropis sangat cocok bagi pecinta wisata petualangan alam trekking dan mandi air dingin yang menyegarkan.'),

(15, 'Bendungan Raksasa Bintang Bano', 'Brang Rea', 'Sumbawa Barat', 'Danau & Wisata Air', 'Gratis', 'Dermaga Perahu, Gardu Pandang, Taman Terbuka, Parkir Luas', 'bendungan raksasa, danau buatan, perbukitan hijau, wisata perahu, spot foto, brang rea, rekreasi air', 'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?w=800&q=80',
'Bendungan Bintang Bano di Brang Rea Sumbawa Barat merupakan bendungan termegah di NTB dengan latar belakang gugusan perbukitan hijau yang memukau. Genangan waduk air yang sangat luas menyerupai danau alami dimanfaatkan sebagai destinasi wisata rekreasi perahu motor berkeliling danau berfoto di gardu pandang ikonik dan menikmati sejuknya hembusan angin perbukitan.'),

(16, 'Pemandian Air Panas Ai Mual', 'Brang Ene', 'Sumbawa Barat', 'Alam & Terapi Kesehatan', 'Rp 5.000', 'Kolam Rendam, Kamar Mandi Bilas, Warung Minuman', 'air panas belerang, relaksasi terapi kesehatan, kolam alami, pegunungan, brang ene, pemandian', 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=800&q=80',
'Pemandian Air Panas Alami di Brang Ene Sumbawa Barat mengalirkan air hangat alami yang kaya mineral belerang alami dari perut bumi. Menjadi destinasi favorit masyarakat untuk berendam relaksasi menyembuhkan pegal linu dan terapi kulit sembari menikmati suasana pedesaan lembah pegunungan yang tenang.'),

(17, 'Pantai Kertasari', 'Taliwang', 'Sumbawa Barat', 'Pantai & Surfing', 'Gratis', 'Pondok Nelayan, Dermaga Apung, Kafe Sunset, Parkir', 'pantai, budidaya rumput laut, surfing kiri, sunset siluet rinjani, pasir putih, dermaga apung, taliwang', 'https://images.unsplash.com/photo-1499793983690-e29da59ef1c2?w=800&q=80',
'Pantai Kertasari di Taliwang Sumbawa Barat memadukan keindahan alam pesisir dengan aktivitas budidaya rumput laut tradisional masyarakat lokal. Pantai ini memiliki bentang air laut dangkal yang tenang pada bagian dalam dan memiliki gelombang ombak selancar di karang luar. Menghadap langsung ke arah barat Pantai Kertasari adalah salah satu tempat terbaik di Sumbawa Barat untuk menyaksikan panorama matahari terbenam sunset berlatar bayang siluet Pulau Lombok.'),

(18, 'Danau Rawa Lebo Taliwang', 'Taliwang', 'Sumbawa Barat', 'Alam & Danau', 'Gratis', 'Perahu Wisata, Menara Pengawas Burung, Spot Mancing, Gazebo', 'danau, rawa air tawar, bunga teratai, burung migran, perahu dayung, memancing, sunset romantis, taliwang', 'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?w=800&q=80',
'Danau Rawa Lebo Taliwang merupakan cagar danau air tawar alami terbesar di Kabupaten Sumbawa Barat terletak di pinggiran ibukota Taliwang. Danau ini dipenuhi hamparan bunga teratai liar yang mekar memesona menjadi habitat alami aneka spesies burung air rawa dan ikan air tawar. Wisatawan dapat menyewa perahu dayung tradisional nelayan mengitari danau sembari menikmati latar belakang pemandangan perbukitan dan senja yang romantis.'),

(19, 'Pantai Balad Taliwang', 'Taliwang', 'Sumbawa Barat', 'Pantai & Kuliner', 'Gratis', 'Warung Kuliner Ikan, Taman Bermain, Gazebo, Jogging Track', 'pantai, wisata keluarga, kuliner pesisir, es kelapa muda, jogging track, taman bermain, santai sore, taliwang', 'https://images.unsplash.com/photo-1519046904884-53103b34b206?w=800&q=80',
'Pantai Balad adalah destinasi wisata pesisir keluarga favorit warga ibukota Taliwang Sumbawa Barat. Memiliki garis pantai yang landai dengan pepohonan rindang di sepanjang bibir pantai dan deretan kedai kuliner lokal. Di sini pengunjung dapat bersantai di tepi laut menikmati es kelapa muda hidangan laut serta menikmati fasilitas taman bermain anak dan jogging track yang nyaman.'),

(20, 'Sentra Kuliner Tradisional Ayam Taliwang', 'Taliwang', 'Sumbawa Barat', 'Budaya & Kuliner', 'Bervariasi', 'Rumah Makan Tradisional, Tempat Parkir, Mushola', 'kuliner tradisional, ayam bakar taliwang, plecing kangkung, singang, bumbu pedas manis, kuliner legendaris, taliwang', 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800&q=80',
'Berkunjung ke Sumbawa Barat tidak lengkap tanpa menjelajahi wisata kuliner otentik di kota asalnya Taliwang. Destinasi ini menghidangkan menu kuliner khas yang telah mendunia yaitu Ayam Bakar Taliwang asli dengan bumbu pedas manis gurih plecing kangkung segar dan masakan kuah Singang berbahan dasar ikan laut segar rempah asam manis khas Sumbawa yang menggugah selera.'),

(21, 'Pantai Batu Karang Poto Batu', 'Taliwang', 'Sumbawa Barat', 'Pantai & Alam', 'Gratis', 'Batu Karang Berlubang, Gazebo, Area Memancing', 'pantai, batu karang berlubang, ombak selat alas, sunset, memancing ikan karang, taliwang, panorama laut', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
'Pantai Poto Batu di Taliwang terkenal dengan monumen batu karang hitam raksasa berlubang di tepi pantai yang diterpa deburan ombak Selat Alas. Tempat ini memiliki nilai historis dan spiritual lokal serta menjadi spot memancing favorit dan lokasi menyaksikan siluet matahari terbenam yang dramatis.'),

(22, 'Bukit Poto Batu Sunset Point', 'Taliwang', 'Sumbawa Barat', 'Dataran Tinggi & Panorama', 'Gratis', 'Jalur Anak Tangga, Spot Foto Ketinggian, Gardu Pandang', 'bukit, tebing batu cadas, panorama pantai poto batu, sunset, spot foto estetis, makam keramat, taliwang', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800&q=80',
'Bukit Poto Batu berada tepat di atas tebing Pantai Poto Batu Taliwang. Dari puncak bukit pengunjung dapat menyaksikan bentangan garis pantai pesisir barat Sumbawa dari ketinggian desiran angin laut Selat Alas serta kemegahan panorama matahari terbenam dengan latar belakang Gunung Rinjani.'),

(23, 'Desa Wisata Adat Mantar', 'Poto Tano', 'Sumbawa Barat', 'Budaya & Pegunungan', 'Rp 10.000', 'Panggung Pandang, Homestay Adat, Spot Paralayang, Kafe Kopi', 'desa adat, negeri di atas awan, paralayang internasional, ketinggian 640 mdpl, selat alas, budaya sasak sumbawa, serdadu kumbang, poto tano', 'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800&q=80',
'Desa Adat Mantar dijuluki sebagai Negeri di Atas Awan bertengger di puncak perbukitan berketinggian 640 meter di atas permukaan laut di Kecamatan Poto Tano Sumbawa Barat. Lokasi ini merupakan venue paralayang paragliding taraf internasional dengan lanskap spektakuler menatap gugusan pulau Selat Alas dan megahnya Gunung Rinjani Lombok. Desa Mantar juga kental dengan adat istiadat kearifan lokal suku Sasak Sumbawa serta pernah menjadi lokasi syuting film nasional Serdadu Kumbang.'),

(24, 'Pulau Kenawa', 'Poto Tano', 'Sumbawa Barat', 'Pulau & Bahari', 'Rp 50.000', 'Perahu Penyeberangan, Dermaga Kayu, Area Camping Ground', 'pulau kecil, savana rumput, bukit kerucut ikonik, snorkeling terumbu karang, ikan nemo, camping ground, poto tano, pasir putih', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
'Pulau Kenawa adalah pulau kecil tak berpenghuni seluas 13 hektar di perairan Poto Tano Sumbawa Barat yang telah menjadi ikon wisata dunia. Memiliki lanskap padang savana rumput luas dengan satu bukit kerucut unik di tengah pulau yang bisa didaki untuk melihat panorama 360 derajat laut biru toska. Perairan dangkal di sekitar Pulau Kenawa dihiasi terumbu karang warna warni habitat ikan nemo clownfish sangat sempurna untuk aktivitas snorkeling dan camping bermalam di bawah bintang.'),

(25, 'Pulau Paserang', 'Poto Tano', 'Sumbawa Barat', 'Pulau & Bahari', 'Rp 50.000', 'Menara Pandang, Gazebo, Jalur Tracking Bukit, Spot Snorkeling', 'pulau eksotis, menara suar pandang, sunrise sunset, snorkeling terumbu karang, pasir putih bersih, poto tano, pulau tak berpenghuni', 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=800&q=80',
'Pulau Paserang merupakan pulau eksotis tak berpenghuni tetangga Pulau Kenawa di Selat Alas Sumbawa Barat. Pulau ini menyajikan keunikan berupa menara mercusuar pandang di atas bukit sabana yang menyuguhkan pemandangan spektakuler matahari terbit sunrise dan matahari terbenam sunset. Taman laut bawah airnya menyimpan kekayaan terumbu karang alami yang sangat terjaga keasriannya bagi para penyelam dan peminat snorkeling.'),

(26, 'Pulau Namo', 'Poto Tano', 'Sumbawa Barat', 'Pulau & Bahari', 'Rp 50.000', 'Perahu Nelayan, Pantai Pasir Putih, Spot Snorkeling', 'pulau kecil, pasir putih, terumbu karang, snorkeling, wisata bahari, hidden gem pulau, poto tano, laut tenang', 'https://images.unsplash.com/photo-1505118380757-91f5f5632de0?w=800&q=80',
'Pulau Namo adalah bagian dari gugusan delapan gili pulau kecil di perairan Selat Alas Poto Tano Sumbawa Barat. Menampilkan hamparan pantai pasir putih lembut air laut bening kaca dan terumbu karang tepi pulau yang kaya akan biota laut warna warni sangat tenang untuk berenang dan bersantai.'),

(27, 'Pulau Belang Mangrove Park', 'Poto Tano', 'Sumbawa Barat', 'Pulau & Ekowisata', 'Rp 50.000', 'Jalur Perahu Nelayan, Hutan Bakau, Spot Memancing', 'pulau terpencil, hutan bakau mangrove, memancing, biota laut, snorkeling, perahu nelayan, poto tano, ekowisata', 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&q=80',
'Pulau Belang menyajikan perpaduan ekosistem pesisir bakau mangrove yang lebat dengan perairan dangkal yang tenang di Poto Tano. Wisatawan dapat menyusuri lorong lorong vegetasi bakau alami dengan perahu nelayan memancing ikan kerapu dan mengamati burung pesisir di habitat alaminya.'),

(28, 'Pulau Mandiki Sarang Burung', 'Poto Tano', 'Sumbawa Barat', 'Pulau & Petualangan', 'Rp 50.000', 'Perahu Charter, Spot Diving', 'pulau batu karang, sarang burung walet, spot diving laut dalam, terumbu karang, poto tano, petualangan bahari', 'https://images.unsplash.com/photo-1502680390469-be75c86b636f?w=800&q=80',
'Pulau Mandiki adalah pulau karang terjal di Selat Alas yang terkenal sebagai habitat alami sarang burung walet goa. Di bawah laut pulau ini terdapat tebing jurang karang drop-off spektakuler yang menjadi destinasi diving laut dalam favorit para penyelam profesional.'),

(29, 'Hiu Paus Teluk Saleh Whale Shark', 'Teluk Saleh', 'Sumbawa', 'Bahari & Konservasi', 'Rp 150.000', 'Bagan Nelayan, Perahu Tradisional, Perlengkapan Snorkeling', 'whale shark, hiu paus jinak, berenang bersama hiu paus, bagan nelayan, konservasi laut, snorkeling, teluk saleh, mamalia laut', 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=800&q=80',
'Perairan Teluk Saleh di Pulau Sumbawa dikenal luas secara internasional sebagai akuarium raksasa tempat berkumpulnya kawanan hiu paus Whale Shark terbesar di Indonesia. Wisatawan dapat menaiki perahu di subuh hari menuju bagan terapung nelayan untuk berenang dan snorkeling berdampingan secara langsung dengan ikan hiu paus raksasa yang jinak dan ramah di habitat laut alaminya.'),

(30, 'Pulau Moyo dan Air Terjun Mata Jitu', 'Labuan Badas', 'Sumbawa', 'Alam & Air Terjun', 'Rp 50.000', 'Pemandu Lokal, Perahu Boat, Homestay, Jalur Tracking Hutan', 'pulau moyo, air terjun berundak tujuh, stalaktit kapur, lady diana, kolam hijau zamrud, cagar alam laut, snorkeling, labuan badas', 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800&q=80',
'Pulau Moyo adalah cagar alam tropis berkelas dunia di utara Sumbawa yang pernah disinggahi tokoh dunia Putri Diana Lady Diana. Daya tarik utamanya adalah Air Terjun Mata Jitu yang dijuluki Queen Waterfall air terjun berundak tujuh dengan stalaktit kapur purba dan kolam air tawar alami berwarna hijau zamrud jernih di tengah hutan rimba perawan.'),

(31, 'Air Terjun Diwu Mba\'i', 'Labuan Badas', 'Sumbawa', 'Alam & Air Terjun', 'Rp 5.000', 'Jalur Tracking, Kolam Sungai Alami, Gazebo Bambu', 'air terjun, kolam alami jernih, tebing batu, rimbun pohon hutan, mandi alami, sumbawa, sejuk pegunungan', 'https://images.unsplash.com/photo-1432405972618-c60b0225b8f9?w=800&q=80',
'Air Terjun Diwu Mbai di Sumbawa tersembunyi di balik lebatnya pepohonan hutan tropis lereng bukit. Memiliki kolam air terjun alami yang sangat jernih dan sejuk dengan ayunan tali alami untuk melompat bebas ke kolam air tawar yang menyegarkan.'),

(32, 'Pantai Ai Lemak Tanjung Menangis', 'Badas', 'Sumbawa', 'Pantai & Alam', 'Gratis', 'Warung Santai, Spot Snorkeling, Gazebo Pantai', 'pantai, pasir putih, sabana pantai, legenda tanjung menangis, snorkeling, laut biru toska, badas, sumbawa', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
'Pantai Ai Lemak dan Tanjung Menangis di Labuan Badas menyajikan lanskap sabana khas pesisir Sumbawa yang berpadu dengan air laut biru toska berpasir putih. Lokasi ini sarat akan legenda rakyat Tanjung Menangis serta memiliki terumbu karang tepi pantai yang cocok untuk snorkeling menikmati ketenangan alam pesisir Sumbawa.'),

(33, 'Istana Dalam Loka Kesultanan Sumbawa', 'Sumbawa Besar', 'Sumbawa', 'Budaya & Sejarah', 'Rp 10.000', 'Museum Budaya, Pemandu Sejarah, Toilet, Parkir', 'istana kayu jati terbesar, kesultanan sumbawa, 99 tiang asmaul husna, cagar budaya sejarah, rumah panggung adat, sumbawa besar', 'https://images.unsplash.com/photo-1590059390046-5381f9b1df09?w=800&q=80',
'Istana Dalam Loka adalah monumen cagar budaya rumah panggung kayu jati terbesar di dunia peninggalan Kesultanan Samawa Sumbawa yang dibangun pada tahun 1885. Istana megah ini ditopang oleh 99 tiang kayu bulat kokoh yang menyimbolkan 99 Asmaul Husna nama Allah. Menjadi destinasi edukasi budaya untuk mempelajari sejarah arsitektur vernakular adat istiadat dan kejayaan kesultanan di tanah Sumbawa.'),

(34, 'Wisata Alam Gua Karst Liang Bukal', 'Moyo Hulu', 'Sumbawa', 'Alam & Petualangan', 'Rp 5.000', 'Jembatan Gantung, Gazebo, Sungai Alami, Area Parkir', 'gua karst, ribuan kelelawar, sungai alami jernih, jembatan gantung, tebing kapur, petualangan alam, moyo hulu', 'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&q=80',
'Liang Bukal di Moyo Hulu Sumbawa menawarkan sensasi wisata petualangan menyusuri gua alami karst yang dihuni ribuan kelelawar serta dialiri sungai berbatu yang sangat bening di bawah naungan tebing kapur rimbun. Di kawasan ini pengunjung dapat berenang di kolam sungai alami bersantai di jembatan gantung dan menikmati kesejukan alam pegunungan.'),

(35, 'Sentra Tenun Tradisional Desa Poto', 'Moyo Hilir', 'Sumbawa', 'Budaya & Kerajinan', 'Gratis', 'Galeri Tenun, Workshop Menenun, Oleh-oleh', 'kain tenun sesek, kerajinan tradisional, budaya sumbawa, oleh oleh khas, edukasi budaya, moyo hilir, kearifan lokal', 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800&q=80',
'Desa Poto di Moyo Hilir merupakan sentra kerajinan tenun ikat tradisional Sesek khas suku Sumbawa yang diwariskan turun temurun. Wisatawan dapat menyaksikan secara langsung proses menenun kain menggunakan alat tenun kayu tradisional gedogan serta membeli kain tenun dengan motif khas nan sarat makna filosofis.');

COMMIT;
