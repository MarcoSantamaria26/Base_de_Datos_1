-- -------------------------------
-- Create Database games
-- -------------------------------
CREATE DATABASE IF NOT EXISTS games;
USE games;

--CREATE DATABASE `games` COLLATE 'utf8mb4_unicode_ci';
-- ----------------------------------------------------------
-- Create Database user "games_db_user" with password 1234 in hash
-- and grant all privileges on database "games"
-- ----------------------------------------------------------
DROP USER IF EXISTS 'games_db_user'@'localhost';

CREATE USER 'games_db_user'@'localhost' IDENTIFIED BY PASSWORD
'*A4B6157319038724E3560894F7F932C8886EBFCF';
GRANT ALL PRIVILEGES ON `games`.* TO 'games_db_user'@'localhost';

-- ----------------------------
-- FOREIGN_KEY SAFE EDITION
-- ----------------------------
SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for Users
-- ----------------------------
DROP TABLE IF EXISTS `Users`;
CREATE TABLE `Users` (
    `id` int(11) unsigned NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` varchar(255) COLLATE 'utf8mb4_unicode_ci' NOT NULL UNIQUE
) ENGINE='InnoDB' COLLATE 'utf8mb4_unicode_ci';
-- ----------------------------
-- Records of Users
-- ----------------------------
INSERT INTO `Users` VALUES ('1', 'vichaunter');
INSERT INTO `Users` VALUES ('2', 'pepito');
INSERT INTO `Users` VALUES ('3', 'jaimito');
INSERT INTO `Users` VALUES ('4', 'ataulfo');

-- ----------------------------
-- Table structure for Games
-- ----------------------------
DROP TABLE IF EXISTS `Games`;
CREATE TABLE `Games` (
    `id` int(11) unsigned NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` varchar(255) COLLATE 'utf8mb4_unicode_ci' NOT NULL UNIQUE
) ENGINE='InnoDB' COLLATE 'utf8mb4_unicode_ci';

-- ----------------------------
-- Records of Games
-- ----------------------------
INSERT INTO `Games` VALUES ('1', 'Final Fantasy VII');
INSERT INTO `Games` VALUES ('2', 'Zelda: A link to the past');
INSERT INTO `Games` VALUES ('3', 'Crazy Taxy');
INSERT INTO `Games` VALUES ('4', 'Donkey Kong Country');
INSERT INTO `Games` VALUES ('5', 'Fallout 4');
INSERT INTO `Games` VALUES ('6', 'Saints Row');
INSERT INTO `Games` VALUES ('7', 'La taba');

-- --------------------------------
-- Table structure for Users_Games
-- --------------------------------
DROP TABLE IF EXISTS `Users_Games`;
CREATE TABLE `Users_Games` (
    `users_id` int(11) unsigned NOT NULL,
    `games_id` int(11) unsigned NOT NULL,
    FOREIGN KEY (`users_id`) REFERENCES `Users` (`id`),
    FOREIGN KEY (`games_id`) REFERENCES `Games` (`id`)
) ENGINE='InnoDB' COLLATE 'utf8mb4_unicode_ci';

-- ----------------------------
-- Records of Users_Games
-- ----------------------------
INSERT INTO Users_Games VALUES ('1', '1');
INSERT INTO Users_Games VALUES ('1', '2');
INSERT INTO Users_Games VALUES ('1', '3');
INSERT INTO Users_Games VALUES ('1', '4');
INSERT INTO Users_Games VALUES ('1', '6');
INSERT INTO Users_Games VALUES ('1', '7');
INSERT INTO Users_Games VALUES ('2', '3');
INSERT INTO Users_Games VALUES ('2', '7');
INSERT INTO Users_Games VALUES ('4', '1');
INSERT INTO Users_Games VALUES ('4', '2');
INSERT INTO Users_Games VALUES ('4', '4');
INSERT INTO Users_Games VALUES ('4', '7');

-- ----------------------------
-- ACTIVATE FOREIGN_KEY CHECKS
-- ----------------------------
SET FOREIGN_KEY_CHECKS=1;