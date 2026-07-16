CREATE DATABASE  IF NOT EXISTS `lacrima` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lacrima`;
-- MySQL dump 10.13  Distrib 8.0.46, for macos15 (arm64)
--
-- Host: localhost    Database: lacrima
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'beeb6fc0-5feb-11f1-b164-978f056c0e01:1-140,
e6ac8000-5fe9-11f1-8f23-5996e5b6e34f:1-750';

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Vita','vita','line'),(2,'Carezza','carezza','line'),(3,'Luce','luce','line'),(4,'Toner','toner','product_type'),(5,'Serum','serum','product_type'),(6,'Cream','cream','product_type'),(7,'Balm','balm','product_type'),(8,'Wash','wash','product_type');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_product`
--

DROP TABLE IF EXISTS `category_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `product_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_product_category_id_product_id_index` (`category_id`,`product_id`),
  KEY `category_product_product_id_foreign` (`product_id`),
  CONSTRAINT `category_product_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_product`
--

LOCK TABLES `category_product` WRITE;
/*!40000 ALTER TABLE `category_product` DISABLE KEYS */;
INSERT INTO `category_product` VALUES (13,1,7),(15,1,8),(1,2,1),(3,2,2),(5,2,3),(7,3,4),(9,3,5),(11,3,6),(2,4,1),(8,4,4),(4,5,2),(10,5,5),(6,6,3),(12,6,6),(14,7,7),(16,8,8);
/*!40000 ALTER TABLE `category_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_product`
--

DROP TABLE IF EXISTS `order_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `quantity` smallint NOT NULL,
  `price_at_purchase` decimal(7,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_product_product_id_order_id_index` (`product_id`,`order_id`),
  KEY `order_product_order_id_foreign` (`order_id`),
  CONSTRAINT `order_product_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_product`
--

LOCK TABLES `order_product` WRITE;
/*!40000 ALTER TABLE `order_product` DISABLE KEYS */;
INSERT INTO `order_product` VALUES (1,1,1,1,32.00),(2,3,2,1,52.00),(3,2,3,1,45.00),(4,3,3,1,52.00),(5,7,4,1,28.00),(6,1,5,1,32.00),(7,2,5,1,45.00),(8,3,5,1,52.00),(9,8,6,1,24.00),(10,4,7,1,34.00),(11,5,8,1,48.00),(12,5,9,1,48.00),(13,6,9,1,55.00),(14,3,10,1,52.00),(15,6,11,1,55.00),(16,4,12,1,34.00),(17,5,12,1,48.00),(18,6,12,1,55.00),(19,5,13,1,48.00),(20,1,14,1,32.00),(21,1,15,1,32.00),(22,4,15,1,34.00),(23,5,15,1,48.00),(24,8,15,1,24.00),(25,6,16,1,55.00),(26,4,17,1,34.00),(27,5,17,1,48.00),(28,8,18,1,24.00),(29,4,19,1,34.00),(30,7,20,1,28.00);
/*!40000 ALTER TABLE `order_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `guest_email` varchar(255) NOT NULL,
  `guest_name` varchar(200) NOT NULL,
  `guest_surname` varchar(200) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `address` varchar(255) NOT NULL,
  `house_number` varchar(15) NOT NULL,
  `postal_code` varchar(12) NOT NULL,
  `city` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'aerith.silverleaf@rivendell.mail','Aerith','Silverleaf','+393331234567','Via degli Alberi','12','20100','Milan','Italy',32.00,'2026-01-16 13:22:15'),(2,'drogo.underhill@shire.net','Drogo','Underhill','+447700900077','Bagshot Row','3','OX1 2JD','Oxford','United Kingdom',52.00,'2026-01-18 17:45:30'),(3,'legolas.greenleaf@woodland.realm','Legolas','Greenleaf','+33612345678','Rue du Est','45','75001','Paris','France',97.00,'2026-01-22 10:05:00'),(4,'rosie.cotton@green-dragon.inn','Rosie','Cotton','+393479876543','Piazza della Repubblica','7B','50123','Florence','Italy',28.00,'2026-02-02 19:30:12'),(5,'elrond.peredhel@imladris.org','Elrond','Peredhel','+491712345678','Lindenstrasse','89','10115','Berlin','Germany',129.00,'2026-02-14 07:15:44'),(6,'bilbo.baggins@bagend.com','Bilbo','Baggins','+15550199234','Oak Avenue','101','90210','Beverly Hills','United States',24.00,'2026-02-28 15:40:22'),(7,'galadriel.loth@goldenwood.net','Galadriel','Nenya','+34611223344','Paseo del Prado','14','28014','Madrid','Spain',34.00,'2026-03-21 08:12:05'),(8,'pippin.took@great-smials.hobbit','Peregrin','Took','+393394455666','Via del Corso','210','00186','Rome','Italy',48.00,'2026-03-25 12:55:18'),(9,'arwen.undomiel@imladris.org','Arwen','Undomiel','+33789456123','Avenue des Champs-Élysées','8','75008','Paris','France',103.00,'2026-04-03 19:04:40'),(10,'samwise.gamgee@gardener.sh','Samwise','Gamgee','+447700900088','Grange Road','54','CB3 9AS','Cambridge','United Kingdom',52.00,'2026-04-12 08:30:00'),(11,'celebrian.silver@woodland.org','Celebrian','Silverwind','+491729876543','Schillerstrasse','33','80336','Munich','Germany',55.00,'2026-04-19 15:18:25'),(12,'merry.brandybuck@buckland.hobbit','Meriadoc','Brandybuck','+393281112233','Via Dante','4','40125','Bologna','Italy',137.00,'2026-05-01 09:44:12'),(13,'thranduil.oropher@woodland.realm','Thranduil','Oropher','+34655443322','Carrer de Mallorca','401','08013','Barcelona','Spain',48.00,'2026-05-10 17:22:50'),(14,'primula.brandy@shire.net','Primula','Brandybuck','+15550144890','River Road','12A','10011','New York','United States',32.00,'2026-05-15 06:05:33'),(15,'haldir.lorien@marchwarden.org','Haldir','Lorien','+393456789012','Corso Vittorio Emanuele II','88','10121','Turin','Italy',138.00,'2026-05-24 13:30:19'),(16,'lobelia.sackville@bagend.com','Lobelia','Sackville','+447700900099','High Street','15','EH1 1RE','Edinburgh','United Kingdom',55.00,'2026-06-02 08:12:44'),(17,'glorfindel.gold@gondolin.mail','Glorfindel','Goldenhair','+393319988776','Via dei Calzaiuoli','3','50122','Florence','Italy',82.00,'2026-06-11 14:50:00'),(18,'milo.burrows@shire.net','Milo','Burrows','+491731112233','Hauptstrasse','142','60311','Frankfurt','Germany',24.00,'2026-06-20 10:05:15'),(19,'lindir.rivendell@imladris.org','Lindir','Melodious','+33698765432','Rue de la Pompe','78','75116','Paris','France',34.00,'2026-06-28 17:14:22'),(20,'poppy.proudfoot@shire.net','Poppy','Proudfoot','+393665544332','Via San Tommaso','19','10121','Turin','Italy',28.00,'2026-07-04 12:20:01');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `size` varchar(50) NOT NULL,
  `short_description` varchar(255) NOT NULL,
  `mktg_description` text NOT NULL,
  `price` decimal(7,2) NOT NULL,
  `ingredients` text NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL,
  `image_main` text NOT NULL,
  `image_pt01` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Carezza Soothing Toner - 200ml','carezza-soothing-toner-200ml','200ml','A hydrating veil that comforts delicate skin with Pure Lacrima, ancient Elven botanicals and the secret formulations entrusted by the Nymphs.','Every ritual begins with comfort. Carezza Soothing Toner blends Pure Lacrima, willingly gifted by Unicorns after finding relief, with restorative botanicals cultivated by the Elves and ancient formulations whispered by the Nymphs. Together, they replenish hydration, soothe sensitive skin and prepare it to receive every ritual that follows. Like the first quiet breath after a long cry, it reminds your skin that peace always comes first.',32.00,'Aqua (Purified Water), Lacrima unicornis alba (Pure Lacrima Complex™), Glycerin (Vegetable Glycerin), Filix susurrans (Whisper Fern Extract), Bryophyta argentisylva (Silverleaf Moss Extract), Nymphaea noctiluca (Moonwater Lily Extract), Nymph\'s Secret Formula™ (Botanical Harmony Complex), Crystal Emulsion™ (Hydrating Delivery System), Hyaluronic Acid, Panthenol (Provitamin B5), Phenoxyethanol, Ethylhexylglycerin.','2026-01-15 08:00:00','2026-01-15 08:00:00','images/carezza/carezza-toner-main.png','images/carezza/carezza-toner-pt01.png'),(2,'Carezza Hydrating Serum - 30ml','carezza-hydrating-serum-30ml','30ml','A revitalizing elixir that restores softness and resilience through Pure Lacrima and the ancient wisdom of the Elven forests.','Every drop carries the serenity of a soul returned to light. Carezza Hydrating Serum joins rare botanicals patiently nurtured by Elven hands and secret formulas preserved by the Nymphs to restore moisture, elasticity and comfort. The skin appears renewed, balanced and deeply cared for. A blessing for those who feel deeply.',45.00,'Aqua (Purified Water), Lacrima unicornis alba (Pure Lacrima Complex™), Radix astralis (Starroot Extract), Orchis rorem (Dew Orchid Extract), Bryophyta argentisylva (Silverleaf Moss Extract), Nymph\'s Secret Formula™ (Botanical Harmony Complex), Forest Fermentation™ (Biofermented Activator), Niacinamide (Vitamin B3), Hydrolyzed Collagen, Xanthan Gum, Allantoin, Sodium Citrate (Gentle pH Stabilizer), Tetrasodium Glutamate Diacetate.','2026-01-15 08:00:00','2026-01-15 08:00:00','images/carezza/carezza-serum-main.png','images/carezza/carezza-serum-pt01.png'),(3,'Carezza Moisturizing Cream - 50ml','carezza-moisturizing-cream-50ml','50ml','A nourishing cream that protects fragile skin with the comforting embrace of Pure Lacrima and sacred botanical remedies.','Some forms of protection are almost invisible. Carezza Moisturizing Cream combines the soothing virtues of Pure Lacrima with nourishing herbs cultivated by the Elves and ancient formulations revealed by the Nymphs. It strengthens the skin barrier, locks in hydration and wraps the complexion in lasting comfort. Like resting beneath the silver trees, where every weary soul finds shelter.',52.00,'Aqua (Purified Water), Caprylic/Capric Triglyceride (Coconut Derived Emollient), Lacrima unicornis alba (Pure Lacrima Complex™), Bryophyta argentisylva (Silverleaf Moss Extract), Filix susurrans (Whisper Fern Extract), Salvia sylvarum (Sylvan Sage Extract), Elven Botanical Complex™ (Silverleaf Moss, Whisper Fern, Dew Orchid, Sylvan Sage), Nymph\'s Secret Formula™, Butyrospermum Parkii Butter (Shea Butter), Cetearyl Olivate (Olive Derived Emulsifier), Sorbitan Olivate, Ceramide NP (Ceramides), Tocopherol (Vitamin E).','2026-01-15 08:00:00','2026-01-15 08:00:00','images/carezza/carezza-cream-main.png','images/carezza/carezza-cream-pt01.png'),(4,'Luce Brightening Toner - 200ml','luce-brightening-toner-200ml','200ml','A brightening toner that awakens your natural radiance with Pure Lacrima and luminous botanical infusions.','Light is never created—it is remembered. Pure Lacrima, gathered only when Unicorns offer their crystal tears of relief, joins radiant botanicals tended by the Elves and luminous formulations safeguarded by the Nymphs. The complexion appears clearer, fresher and beautifully balanced. Because true light has always belonged to you.',34.00,'Aqua (Purified Water), Lacrima unicornis alba (Pure Lacrima Complex™), Campanula lunaris (Moonbell Blossom Extract), Helianthema velata (Sunveil Flower Extract), Lunar Distillation™ (Moon-Purified Botanical Extract), Aloe Barbadensis Leaf Juice (Aloe Vera Juice), Ascorbyl Glucoside (Stabilized Vitamin C), Propanediol, Betaine, Sodium Phytate, Potassium Sorbate.','2026-03-20 09:00:00','2026-03-20 09:00:00','images/luce/luce-toner-main.png','images/luce/luce-toner-pt01.png'),(5,'Luce Illuminating Serum - 30ml','luce-illuminating-serum-30ml','30ml','A concentrated brightening serum that reveals your skin\'s quiet light through Pure Lacrima and sacred Elven alchemy.','The Elves know that every soul carries its own light. Luce Illuminating Serum unites Pure Lacrima with brightening botanicals and secret Nymph formulations to improve luminosity, refine the complexion and soften visible signs of fatigue. Radiance returns naturally, never forced. Your light was never lost — only waiting to be remembered.',48.00,'Aqua (Purified Water), Lacrima unicornis alba (Pure Lacrima Complex™), Flora aetheris (Aether Bloom Extract), Campanula lunaris (Moonbell Blossom Extract), Radix astralis (Starroot Extract), Crystal Emulsion™ (Fast-Absorbing Delivery System), Nymph\'s Secret Formula™, 3-O-Ethyl Ascorbic Acid (High-Penetration Vitamin C), Sodium Hyaluronate (Hyaluronic Acid), Tocopheryl Acetate, Glycerin, Carbomer.','2026-03-20 09:00:00','2026-03-20 09:00:00','images/luce/luce-serum-main.png','images/luce/luce-serum-pt01.png'),(6,'Luce Nourishing Cream - 50ml','luce-nourishing-cream-50ml','50ml','A luminous moisturizer that nourishes while revealing a naturally radiant complexion with Pure Lacrima.','The final step is the one that lets the light remain. Pure Lacrima, precious Elven botanicals and the Nymphs\' hidden knowledge come together to deeply nourish, protect and illuminate the skin. Day after day, the complexion appears smoother, brighter and harmoniously balanced. A quiet glow worthy of the gentlest souls.',55.00,'Aqua (Purified Water), Simmondsia Chinensis Seed Oil (Jojoba Oil), Lacrima unicornis alba (Pure Lacrima Complex™), Helianthema velata (Sunveil Flower Extract), Flora aetheris (Aether Bloom Extract), Nymph\'s Secret Formula™, Cetearyl Alcohol, Glyceryl Stearate, Mica (Glow Mineral), Titanium Dioxide, Squalane (Vegetable Squalane), Argania Spinosa Kernel Oil (Argan Oil), Xanthan Gum, Benzyl Alcohol.','2026-03-20 09:00:00','2026-03-20 09:00:00','images/luce/luce-cream-main.png','images/luce/luce-cream-pt01.png'),(7,'Vita Purifying Balm - 100ml','vita-purifying-balm-100ml','100ml','A cleansing balm that melts away impurities while preserving the skin\'s purity through Pure Lacrima and sacred botanical oils.','Every renewal begins by letting go. Vita Purifying Balm blends Pure Lacrima with cleansing botanicals cultivated in the Elven gardens and gentle formulations entrusted to them by the Nymphs. It effortlessly dissolves makeup, impurities and daily residue while respecting the skin\'s delicate balance. Leave behind only what no longer belongs to you, and begin again.',28.00,'Prunus Amygdalus Dulcis Oil (Sweet Almond Oil), Camellia Oleifera Seed Oil (Camellia Seed Oil), Prunus Armeniaca Kernel Oil (Apricot Kernel Oil), Lacrima unicornis alba (Pure Lacrima Complex™ - Lipophilic Solution), Salvia sylvarum (Sylvan Sage Extract), Orchis rorem (Dew Orchid Extract), Nymph\'s Secret Formula™, Tocopherol (Vitamin E), Polyglyceryl-4 Oleate (Rinse-off Emulsifier), Caprylic/Capric Trygliceride, Hydrogenated Vegetable Oil.','2026-01-15 08:05:00','2026-01-15 08:05:00','images/vita/vita-balm-main.png','images/vita/vita-balm-pt01.png'),(8,'Vita Gentle Wash - 200ml','vita-gentle-wash-200ml','200ml','A gentle daily cleanser that purifies and refreshes the skin with Pure Lacrima, Elven botanicals and the Nymphs\' secret formulations, preserving its natural harmony.','Purity reveals itself in the gentlest of gestures. Vita Gentle Wash combines Pure Lacrima, lovingly gifted by Unicorns, with soothing botanicals cultivated by the Elves and ancient formulations entrusted to them by the Nymphs. Its delicate cleansing foam lifts away remaining impurities while respecting the skin\'s natural barrier, leaving the complexion fresh, balanced and comforted. A quiet ritual that prepares your skin to welcome every blessing that follows.',24.00,'Aqua (Purified Water), Disodium Laureth Sulfosuccinate (Ultra-Gentle Water-Soluble Cleansing Agent), Sodium Lauroyl Sarcosinate, Lacrima unicornis alba (Pure Lacrima Complex™), Salvia sylvarum (Sylvan Sage Extract), Filix susurrans (Whisper Fern Extract), Nymph\'s Secret Formula™, Forest Fermentation™, Decyl Glucoside (Plant-Derived Foaming Agent), Glycerin, Sodium Citrate (Gentle pH Stabilizer), Sodium Benzoate.','2026-01-15 08:10:00','2026-01-15 08:10:00','images/vita/vita-wash-main.png','images/vita/vita-wash-pt01.png');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-10 17:12:18
