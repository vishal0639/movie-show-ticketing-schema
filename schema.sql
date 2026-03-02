-- =====================================================
-- Movie Show Ticketing Platform Database Schema
-- Following 1NF, 2NF, 3NF, and BCNF Normalization Rules
-- =====================================================

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS `show`;
DROP TABLE IF EXISTS `movie`;
DROP TABLE IF EXISTS `theatre`;

-- =====================================================
-- Table 1: Theatre
-- Stores information about cinema/theatre locations
-- =====================================================
CREATE TABLE `theatre` (
    `theatre_id` INT AUTO_INCREMENT PRIMARY KEY,
    `theatre_name` VARCHAR(255) NOT NULL,
    `location` VARCHAR(255) NOT NULL,
    `city` VARCHAR(100) NOT NULL,
    `state` VARCHAR(100) NOT NULL,
    `pincode` VARCHAR(10),
    `contact_number` VARCHAR(20),
    `email` VARCHAR(255),
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_city` (`city`),
    INDEX `idx_location` (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- Table 2: Movie
-- Stores information about movies
-- =====================================================
CREATE TABLE `movie` (
    `movie_id` INT AUTO_INCREMENT PRIMARY KEY,
    `title` VARCHAR(255) NOT NULL,
    `certification` VARCHAR(10) NOT NULL COMMENT 'UA, U, A, etc.',
    `language` VARCHAR(50) NOT NULL,
    `duration_minutes` INT,
    `release_date` DATE,
    `genre` VARCHAR(100),
    `description` TEXT,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX `idx_title` (`title`),
    INDEX `idx_language` (`language`),
    INDEX `idx_certification` (`certification`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- Table 3: Show
-- Stores individual show instances
-- Links movies to theatres with date, time, format, and audio details
-- =====================================================
CREATE TABLE `show` (
    `show_id` INT AUTO_INCREMENT PRIMARY KEY,
    `theatre_id` INT NOT NULL,
    `movie_id` INT NOT NULL,
    `show_date` DATE NOT NULL,
    `show_time` TIME NOT NULL,
    `format` VARCHAR(10) NOT NULL COMMENT '2D, 3D, IMAX, etc.',
    `audio_format` VARCHAR(50) NOT NULL COMMENT '4K Dolby 7.1, 4K ATMOS, Playhouse 4K, etc.',
    `screen_number` VARCHAR(20),
    `total_seats` INT DEFAULT 0,
    `available_seats` INT DEFAULT 0,
    `price_per_ticket` DECIMAL(10, 2),
    `is_active` BOOLEAN DEFAULT TRUE,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (`theatre_id`) REFERENCES `theatre`(`theatre_id`) ON DELETE CASCADE,
    FOREIGN KEY (`movie_id`) REFERENCES `movie`(`movie_id`) ON DELETE CASCADE,
    INDEX `idx_theatre_date` (`theatre_id`, `show_date`),
    INDEX `idx_movie_date` (`movie_id`, `show_date`),
    INDEX `idx_show_datetime` (`show_date`, `show_time`),
    UNIQUE KEY `unique_show` (`theatre_id`, `movie_id`, `show_date`, `show_time`, `format`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- Sample Data Insertions
-- =====================================================

-- Insert sample theatres
INSERT INTO `theatre` (`theatre_name`, `location`, `city`, `state`, `pincode`, `contact_number`, `email`) VALUES
('PVR: Nexus', 'For...', 'Mumbai', 'Maharashtra', '400001', '+91-22-12345678', 'nexus@pvr.com'),
('PVR: Phoenix', 'Phoenix Mall', 'Mumbai', 'Maharashtra', '400052', '+91-22-87654321', 'phoenix@pvr.com'),
('INOX: R-City', 'R-City Mall', 'Mumbai', 'Maharashtra', '400086', '+91-22-11223344', 'rcity@inox.com'),
('Cinepolis: Seawoods', 'Seawoods Grand Central', 'Navi Mumbai', 'Maharashtra', '400706', '+91-22-55667788', 'seawoods@cinepolis.com');

-- Insert sample movies
INSERT INTO `movie` (`title`, `certification`, `language`, `duration_minutes`, `release_date`, `genre`, `description`) VALUES
('Dasara', 'UA', 'Telugu', 150, '2023-03-30', 'Action, Drama', 'A gripping action drama set in a rural backdrop'),
('Kisi Ka Bhai Kisi Ki Jaan', 'UA', 'Hindi', 165, '2023-04-21', 'Action, Comedy', 'A family entertainer with action and comedy'),
('Tu Jhoothi Main Makkaar', 'UA', 'Hindi', 155, '2023-03-08', 'Romance, Comedy', 'A romantic comedy about love and deception'),
('Avatar: The Way of Water', 'UA', 'English', 192, '2022-12-16', 'Sci-Fi, Action', 'Sequel to the epic Avatar movie'),
('Pathaan', 'UA', 'Hindi', 146, '2023-01-25', 'Action, Thriller', 'A spy action thriller'),
('John Wick: Chapter 4', 'A', 'English', 169, '2023-03-24', 'Action, Thriller', 'The latest installment in the John Wick series');

-- Insert sample shows for PVR: Nexus (Theatre ID 1)
-- Shows for April 25, 2023 (Tuesday)
INSERT INTO `show` (`theatre_id`, `movie_id`, `show_date`, `show_time`, `format`, `audio_format`, `screen_number`, `total_seats`, `available_seats`, `price_per_ticket`) VALUES
(1, 1, '2023-04-25', '12:15:00', '2D', '4K Dolby 7.1', 'Screen 1', 200, 150, 250.00),
(1, 2, '2023-04-25', '13:00:00', '2D', '4K ATMOS', 'Screen 2', 180, 120, 300.00),
(1, 2, '2023-04-25', '16:10:00', '2D', '4K ATMOS', 'Screen 2', 180, 100, 300.00),
(1, 2, '2023-04-25', '18:20:00', '2D', '4K Dolby 7.1', 'Screen 2', 180, 80, 300.00),
(1, 2, '2023-04-25', '19:20:00', '2D', '4K ATMOS', 'Screen 2', 180, 90, 300.00),
(1, 2, '2023-04-25', '22:30:00', '2D', '4K ATMOS', 'Screen 2', 180, 150, 300.00),
(1, 3, '2023-04-25', '13:15:00', '2D', 'Dolby 7.1', 'Screen 3', 160, 100, 280.00),
(1, 4, '2023-04-25', '13:20:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 180, 450.00);

-- Shows for April 26, 2023 (Wednesday)
INSERT INTO `show` (`theatre_id`, `movie_id`, `show_date`, `show_time`, `format`, `audio_format`, `screen_number`, `total_seats`, `available_seats`, `price_per_ticket`) VALUES
(1, 1, '2023-04-26', '10:00:00', '2D', '4K Dolby 7.1', 'Screen 1', 200, 200, 250.00),
(1, 1, '2023-04-26', '13:30:00', '2D', '4K Dolby 7.1', 'Screen 1', 200, 180, 250.00),
(1, 2, '2023-04-26', '12:00:00', '2D', '4K ATMOS', 'Screen 2', 180, 150, 300.00),
(1, 2, '2023-04-26', '15:30:00', '2D', '4K ATMOS', 'Screen 2', 180, 140, 300.00),
(1, 2, '2023-04-26', '19:00:00', '2D', '4K Dolby 7.1', 'Screen 2', 180, 120, 300.00),
(1, 3, '2023-04-26', '11:00:00', '2D', 'Dolby 7.1', 'Screen 3', 160, 160, 280.00),
(1, 3, '2023-04-26', '14:30:00', '2D', 'Dolby 7.1', 'Screen 3', 160, 140, 280.00),
(1, 4, '2023-04-26', '12:00:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 200, 450.00),
(1, 4, '2023-04-26', '16:00:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 190, 450.00),
(1, 5, '2023-04-26', '18:00:00', '2D', '4K ATMOS', 'Screen 1', 200, 150, 350.00);

-- Shows for May 19, 2023 (Friday)
INSERT INTO `show` (`theatre_id`, `movie_id`, `show_date`, `show_time`, `format`, `audio_format`, `screen_number`, `total_seats`, `available_seats`, `price_per_ticket`) VALUES
(1, 2, '2023-05-19', '10:30:00', '2D', '4K ATMOS', 'Screen 2', 180, 180, 300.00),
(1, 2, '2023-05-19', '14:00:00', '2D', '4K ATMOS', 'Screen 2', 180, 170, 300.00),
(1, 2, '2023-05-19', '17:30:00', '2D', '4K Dolby 7.1', 'Screen 2', 180, 160, 300.00),
(1, 2, '2023-05-19', '21:00:00', '2D', '4K ATMOS', 'Screen 2', 180, 150, 300.00),
(1, 4, '2023-05-19', '11:00:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 220, 450.00),
(1, 4, '2023-05-19', '15:00:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 210, 450.00),
(1, 4, '2023-05-19', '19:30:00', '3D', 'Playhouse 4K', 'Screen 4', 220, 200, 450.00),
(1, 6, '2023-05-19', '13:00:00', '2D', '4K ATMOS', 'Screen 1', 200, 200, 400.00),
(1, 6, '2023-05-19', '16:30:00', '2D', '4K ATMOS', 'Screen 1', 200, 190, 400.00),
(1, 6, '2023-05-19', '20:00:00', '2D', '4K ATMOS', 'Screen 1', 200, 180, 400.00);

-- Additional shows for other theatres
INSERT INTO `show` (`theatre_id`, `movie_id`, `show_date`, `show_time`, `format`, `audio_format`, `screen_number`, `total_seats`, `available_seats`, `price_per_ticket`) VALUES
(2, 1, '2023-04-25', '11:00:00', '2D', '4K Dolby 7.1', 'Screen 1', 200, 150, 250.00),
(2, 2, '2023-04-25', '14:00:00', '2D', '4K ATMOS', 'Screen 2', 180, 120, 300.00),
(2, 3, '2023-04-25', '17:00:00', '2D', 'Dolby 7.1', 'Screen 3', 160, 100, 280.00),
(3, 4, '2023-04-25', '12:00:00', '3D', 'Playhouse 4K', 'Screen 1', 220, 180, 450.00),
(3, 5, '2023-04-25', '15:30:00', '2D', '4K ATMOS', 'Screen 2', 200, 150, 350.00);
