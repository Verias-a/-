-- --------------------------------------------------------
-- Хост:                         127.0.0.1
-- Версия сервера:               8.0.46 - MySQL Community Server - GPL
-- Операционная система:         Win64
-- HeidiSQL Версия:              12.22.0.7382
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Дамп структуры базы данных magazin1
CREATE DATABASE IF NOT EXISTS `magazin1` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `magazin1`;

-- Дамп структуры для таблица magazin1.category
CREATE TABLE IF NOT EXISTS `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `Brand` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `is_active` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.category: ~6 rows (приблизительно)
INSERT INTO `category` (`id`, `name`, `Brand`, `created_at`, `is_active`) VALUES
	(1, 'Apple', 'Apple Inc.', '2026-11-28 09:33:42', 1),
	(2, 'Samsung', 'Samsung Electronics', '2026-11-28 09:33:43', 1),
	(3, 'Nike', 'Nike, Inc', '2026-11-28 09:33:44', 1),
	(4, 'Xiaomi', 'Xiaomi Corporation', '2026-11-28 09:33:44', 1),
	(5, 'Sony', 'Sony Group Corporation', '2026-11-28 09:33:45', 1),
	(6, 'Adidas', 'Adidas AG', '2026-11-28 09:33:46', 0);

-- Дамп структуры для таблица magazin1.client
CREATE TABLE IF NOT EXISTS `client` (
  `id` int NOT NULL AUTO_INCREMENT,
  `surname` varchar(255) NOT NULL DEFAULT '0',
  `name` varchar(255) NOT NULL DEFAULT '0',
  `patronymic` varchar(255) DEFAULT '0',
  `email` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL DEFAULT '0',
  `country` varchar(255) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.client: ~5 rows (приблизительно)
INSERT INTO `client` (`id`, `surname`, `name`, `patronymic`, `email`, `phone`, `country`) VALUES
	(1, 'Иванов', 'Иван', 'Иванович', 'ivanov@example.com', '+79001234567', 'Россия'),
	(2, 'Петрова', 'Анна', 'Сергеевна', 'petrova@mail.ru', '+79119876543', 'Россия'),
	(3, 'Смирнов', 'Дмитрий', 'Александрович', 'smirnov.d@gmail.com', '+375291234567', 'Беларусь'),
	(4, 'Степанова', 'Елена', 'Владимировна	', 'stepanova@yandex.ru', '+79265551234', 'Казахстан'),
	(5, 'Сергеев', 'Данил', 'Петрович', 'sergeevr@email.ru', '+491701234567', 'Германия');

-- Дамп структуры для таблица magazin1.returns_tovars
CREATE TABLE IF NOT EXISTS `returns_tovars` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `name_tovars` varchar(255) NOT NULL DEFAULT 'Товар для возврата',
  `reasons` varchar(255) NOT NULL DEFAULT 'Причины возврата',
  `status_return` varchar(255) NOT NULL DEFAULT 'Статус возврата',
  `compensation` mediumint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.returns_tovars: ~5 rows (приблизительно)
INSERT INTO `returns_tovars` (`id`, `order_id`, `name_tovars`, `reasons`, `status_return`, `compensation`) VALUES
	(1, 1, 'Смартфон iPhone 15 Pro', 'Бракованный экран, не работает сенсор', 'Возврат принят', 129990),
	(2, 2, 'Кроссовки Nike Air Max 90', 'Не подошел размер (малы)', 'Ожидает отправки', 0),
	(3, 3, 'Кофемашина DeLonghi', 'Не комплект (нет капучинатора)', 'Проверка товара', 2000),
	(4, 4, 'Рюкзак Xiaomi Mi City', 'Передумал, не понравился цвет', 'Отказано', 0),
	(5, 5, 'Ноутбук MacBook Air M3', 'Заводской дефект клавиатуры', 'Возврат завершен', 154980);

-- Дамп структуры для таблица magazin1.reviews
CREATE TABLE IF NOT EXISTS `reviews` (
  `id` int NOT NULL,
  `client_id` int DEFAULT NULL,
  `tovar_id` int DEFAULT NULL,
  `review_tovar` varchar(255) DEFAULT NULL,
  `ozenka` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `client_id` (`client_id`),
  KEY `tovar_id` (`tovar_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`tovar_id`) REFERENCES `tovars` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.reviews: ~5 rows (приблизительно)
INSERT INTO `reviews` (`id`, `client_id`, `tovar_id`, `review_tovar`, `ozenka`) VALUES
	(1, 1, 1, 'Отличный смартфон, камера просто супер!', 5),
	(2, 2, 3, 'Кроссовки удобные, но размер маломерит.', 4),
	(3, 3, 5, 'Кофемашина сломалась через неделю.', 1),
	(4, 1, 2, 'Лучший рюкзак для города!', 5),
	(5, 4, 4, 'Наушники хорошие, но шумоподавление могло быть лучше', 3);

-- Дамп структуры для таблица magazin1.tov_and_cat
CREATE TABLE IF NOT EXISTS `tov_and_cat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tov_id` int NOT NULL DEFAULT '0',
  `cat_id` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `tov_id` (`tov_id`),
  KEY `tov_and_cat_ibfk_1` (`cat_id`),
  CONSTRAINT `tov_and_cat_ibfk_1` FOREIGN KEY (`cat_id`) REFERENCES `category` (`id`),
  CONSTRAINT `tov_and_cat_ibfk_2` FOREIGN KEY (`tov_id`) REFERENCES `tovars` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.tov_and_cat: ~5 rows (приблизительно)
INSERT INTO `tov_and_cat` (`id`, `tov_id`, `cat_id`) VALUES
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 4, 4),
	(5, 5, 5);

-- Дамп структуры для таблица magazin1.tovars
CREATE TABLE IF NOT EXISTS `tovars` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT '',
  `weight` float DEFAULT NULL,
  `price` float DEFAULT NULL,
  `date` timestamp NULL DEFAULT NULL,
  `Brend` varchar(255) DEFAULT '',
  `kol_vo` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.tovars: ~5 rows (приблизительно)
INSERT INTO `tovars` (`id`, `name`, `description`, `weight`, `price`, `date`, `Brend`, `kol_vo`) VALUES
	(1, 'Смартфон iPhone 15 Pro', 'Флагманский смартфон с чипом A17 Pro', 0.221, 129990, '2026-11-28 03:24:48', 'Apple', 15),
	(2, 'Ноутбук MacBook Air M3', 'Ультратонкий ноутбук с чипом M3', 1.24, 149990, '2026-11-28 03:27:13', 'Apple', 8),
	(3, 'Кроссовки Nike Air Max 90', 'Классические кроссовки с амортизацией Air', 0.65, 12490, '2026-11-28 03:28:05', 'Nike', 42),
	(4, 'Кофемашина DeLonghi Magnifica S', 'Автоматическая кофемашина с капучинатором', 9.5, 34990, '2026-11-28 03:28:51', 'DeLonghi', 5),
	(5, 'Рюкзак Xiaomi Mi City Backpack 2', 'Городской рюкзак 17L с отделением для ноутбука', 0.48, 2990, '2026-11-28 03:29:57', 'Xiaomi', 30);

-- Дамп структуры для таблица magazin1.tovars_order_client
CREATE TABLE IF NOT EXISTS `tovars_order_client` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tovar_id` int DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `total_price` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tovar_id` (`tovar_id`),
  KEY `client_id` (`client_id`),
  CONSTRAINT `tovars_order_client_ibfk_1` FOREIGN KEY (`tovar_id`) REFERENCES `tovars` (`id`),
  CONSTRAINT `tovars_order_client_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы magazin1.tovars_order_client: ~3 rows (приблизительно)
INSERT INTO `tovars_order_client` (`id`, `tovar_id`, `client_id`, `status`, `total_price`) VALUES
	(1, 1, 1, NULL, NULL),
	(2, 2, 2, NULL, NULL),
	(3, 3, 3, NULL, NULL);


-- Дамп структуры базы данных music_list
CREATE DATABASE IF NOT EXISTS `music_list` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `music_list`;

-- Дамп структуры для таблица music_list.cat_and_track
CREATE TABLE IF NOT EXISTS `cat_and_track` (
  `id` int NOT NULL AUTO_INCREMENT,
  `track_id` int DEFAULT NULL,
  `cate_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы music_list.cat_and_track: ~2 rows (приблизительно)
INSERT INTO `cat_and_track` (`id`, `track_id`, `cate_id`) VALUES
	(1, 1, 1),
	(2, 2, 1),
	(3, 3, 2);

-- Дамп структуры для таблица music_list.category_music
CREATE TABLE IF NOT EXISTS `category_music` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы music_list.category_music: ~2 rows (приблизительно)
INSERT INTO `category_music` (`id`, `name`) VALUES
	(1, 'Русский рок'),
	(2, 'Поп-хиты');

-- Дамп структуры для таблица music_list.track_playlist
CREATE TABLE IF NOT EXISTS `track_playlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title_music` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы music_list.track_playlist: ~5 rows (приблизительно)
INSERT INTO `track_playlist` (`id`, `title_music`, `author`, `time`, `date`) VALUES
	(1, 'Группа крови', 'Кино', ' 4:30', '2026-12-07 23:10:32'),
	(2, 'Звезда по имени Солнце', 'Кино', '4:15', '2026-12-07 23:11:38'),
	(3, 'Bad Guy', 'Billie Eilish', '3:14', '2026-12-07 23:12:02'),
	(4, 'Флейта', 'Поль Мориа', '3:59', '2026-12-12 17:46:57'),
	(5, 'Релакс.mp3', 'Арфа Флейта', '3:28', '2026-12-12 17:56:08');


-- Дамп структуры базы данных registration
CREATE DATABASE IF NOT EXISTS `registration` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `registration`;

-- Дамп структуры для таблица registration.cat_news
CREATE TABLE IF NOT EXISTS `cat_news` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `news_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_cat_news_news` (`category_id`),
  KEY `FK_cat_news_category_2` (`news_id`),
  CONSTRAINT `FK_cat_news_category_2` FOREIGN KEY (`news_id`) REFERENCES `category` (`id`),
  CONSTRAINT `FK_cat_news_news` FOREIGN KEY (`category_id`) REFERENCES `news` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы registration.cat_news: ~5 rows (приблизительно)
INSERT INTO `cat_news` (`id`, `category_id`, `news_id`) VALUES
	(1, 1, 1),
	(2, 2, 2),
	(3, 3, 3),
	(4, 4, 4),
	(5, 5, 5),
	(6, 6, 6);

-- Дамп структуры для таблица registration.category
CREATE TABLE IF NOT EXISTS `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` enum('Объявление','Обновление','Акция','Техническое','Общее') DEFAULT 'Объявление',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы registration.category: ~6 rows (приблизительно)
INSERT INTO `category` (`id`, `name`) VALUES
	(1, 'Объявление'),
	(2, 'Акция'),
	(3, 'Обновление'),
	(4, 'Техническое'),
	(5, 'Общее'),
	(6, 'Обновление');

-- Дамп структуры для таблица registration.messages
CREATE TABLE IF NOT EXISTS `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender` varchar(100) DEFAULT NULL,
  `message` text,
  `time` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы registration.messages: ~6 rows (приблизительно)
INSERT INTO `messages` (`id`, `sender`, `message`, `time`) VALUES
	(1, 'Вы', 'gt', '2026-12-12 12:30:09'),
	(2, 'Гость', 'Ответ', '2026-12-13 17:29:11'),
	(3, 'Иванов Иван', 'Ответ мой', '2026-12-13 17:36:03'),
	(4, 'Иванов Иван', 'я', '2026-12-13 17:41:12'),
	(5, 'Гость', 'Hello', '2026-12-13 18:03:15'),
	(6, 'Иванов Иван', 'Hello? Who you', '2026-12-13 18:03:45');

-- Дамп структуры для таблица registration.news
CREATE TABLE IF NOT EXISTS `news` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'Уникальный идентификатор',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Заголовок новости',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Содержание новости',
  `author_id` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `FK_news_regist` (`author_id`),
  CONSTRAINT `FK_news_regist` FOREIGN KEY (`author_id`) REFERENCES `regist` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- Дамп данных таблицы registration.news: ~6 rows (приблизительно)
INSERT INTO `news` (`id`, `title`, `content`, `author_id`) VALUES
	(1, '📢 Новое обновление платформы!', 'Мы добавили новые функции: магазин, музыку и улучшенный мессенджер. ', 1),
	(2, '🎉 Акция: скидка 20% на премиум', 'Только до конца месяца! Получите премиум-подписку со скидкой 20%. ', 8),
	(3, '📰 Важное объявление от администрации', 'важаемые пользователи! С 15 декабря запланированы технические работы. ', 10),
	(4, '🔧 Технические работы завершены', 'Все системы работают в штатном режиме. Приносим извинения за неудобства.', 2),
	(5, '🎵 Добавлен раздел музыки', 'Теперь вы можете слушать музыку прямо в мессенджере! ', 11),
	(6, '🛒 Открыт магазин товаров', 'В мессенджере появился магазин. Покупайте товары, отслеживайте заказы ', 10);

-- Дамп структуры для таблица registration.regist
CREATE TABLE IF NOT EXISTS `regist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `surname` varchar(60) NOT NULL,
  `name` varchar(60) NOT NULL,
  `patronymic` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(11) NOT NULL,
  `password` text NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Дамп данных таблицы registration.regist: ~4 rows (приблизительно)
INSERT INTO `regist` (`id`, `surname`, `name`, `patronymic`, `email`, `phone`, `password`) VALUES
	(1, 'Иванов', 'Иван', 'Иванович', 'Ivan.mail.ru', '89525537492', '1'),
	(2, 'Сергеев', 'Сергей', 'Сергеевич', 'Ser.mail.ru', '89567365456', '2'),
	(8, 'Павлов', 'Павел', 'Павлович', 'pavel.mail.ru', '89534385627', '4'),
	(10, 've', 'v', 'ves', 'vesi.mail.ru', '8947654662', '5'),
	(11, 'Степанов', 'Степан', 'Степанович', 'Step.mail.ru', '89352756876', '6');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
