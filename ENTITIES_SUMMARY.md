# Entities, Attributes, and Table Structures Summary

## Overview
This document provides a quick reference for all entities, their attributes, and table structures in the movie ticketing platform database.

---

## Entity 1: Theatre

### Purpose
Stores information about cinema/theatre locations where movies are shown.

### Attributes

| Attribute Name | Data Type | Constraints | Description |
|----------------|-----------|-------------|-------------|
| `theatre_id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each theatre |
| `theatre_name` | VARCHAR(255) | NOT NULL | Name of the theatre (e.g., "PVR: Nexus") |
| `location` | VARCHAR(255) | NOT NULL | Location/address of the theatre |
| `city` | VARCHAR(100) | NOT NULL | City where theatre is located |
| `state` | VARCHAR(100) | NOT NULL | State where theatre is located |
| `pincode` | VARCHAR(10) | NULL | Postal code |
| `contact_number` | VARCHAR(20) | NULL | Contact phone number |
| `email` | VARCHAR(255) | NULL | Contact email address |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP ON UPDATE | Last update timestamp |

### Table Structure
```sql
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
);
```

### Sample Data
| theatre_id | theatre_name | location | city | state | pincode | contact_number |
|------------|--------------|----------|------|-------|---------|----------------|
| 1 | PVR: Nexus | For... | Mumbai | Maharashtra | 400001 | +91-22-12345678 |
| 2 | PVR: Phoenix | Phoenix Mall | Mumbai | Maharashtra | 400052 | +91-22-87654321 |

---

## Entity 2: Movie

### Purpose
Stores information about movies available in the system.

### Attributes

| Attribute Name | Data Type | Constraints | Description |
|----------------|-----------|-------------|-------------|
| `movie_id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each movie |
| `title` | VARCHAR(255) | NOT NULL | Movie title |
| `certification` | VARCHAR(10) | NOT NULL | Censor certification (UA, U, A, etc.) |
| `language` | VARCHAR(50) | NOT NULL | Movie language (Hindi, English, Telugu, etc.) |
| `duration_minutes` | INT | NULL | Movie duration in minutes |
| `release_date` | DATE | NULL | Movie release date |
| `genre` | VARCHAR(100) | NULL | Movie genre(s) |
| `description` | TEXT | NULL | Movie description/synopsis |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP ON UPDATE | Last update timestamp |

### Table Structure
```sql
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
);
```

### Sample Data
| movie_id | title | certification | language | duration_minutes | release_date |
|----------|-------|---------------|----------|------------------|--------------|
| 1 | Dasara | UA | Telugu | 150 | 2023-03-30 |
| 2 | Kisi Ka Bhai Kisi Ki Jaan | UA | Hindi | 165 | 2023-04-21 |
| 3 | Tu Jhoothi Main Makkaar | UA | Hindi | 155 | 2023-03-08 |
| 4 | Avatar: The Way of Water | UA | English | 192 | 2022-12-16 |

---

## Entity 3: Show

### Purpose
Stores individual show instances linking movies to theatres with specific date, time, format, and audio details.

### Attributes

| Attribute Name | Data Type | Constraints | Description |
|----------------|-----------|-------------|-------------|
| `show_id` | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier for each show |
| `theatre_id` | INT | NOT NULL, FOREIGN KEY | Reference to theatre table |
| `movie_id` | INT | NOT NULL, FOREIGN KEY | Reference to movie table |
| `show_date` | DATE | NOT NULL | Date of the show |
| `show_time` | TIME | NOT NULL | Time of the show |
| `format` | VARCHAR(10) | NOT NULL | Show format (2D, 3D, IMAX, etc.) |
| `audio_format` | VARCHAR(50) | NOT NULL | Audio format (4K Dolby 7.1, 4K ATMOS, Playhouse 4K, etc.) |
| `screen_number` | VARCHAR(20) | NULL | Screen number/name |
| `total_seats` | INT | DEFAULT 0 | Total number of seats in the screen |
| `available_seats` | INT | DEFAULT 0 | Number of available seats |
| `price_per_ticket` | DECIMAL(10, 2) | NULL | Price per ticket |
| `is_active` | BOOLEAN | DEFAULT TRUE | Whether the show is active/available |
| `created_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Record creation timestamp |
| `updated_at` | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP ON UPDATE | Last update timestamp |

### Table Structure
```sql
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
);
```

### Sample Data
| show_id | theatre_id | movie_id | show_date | show_time | format | audio_format | screen_number | total_seats | available_seats | price_per_ticket |
|---------|------------|----------|-----------|-----------|--------|--------------|---------------|-------------|-----------------|------------------|
| 1 | 1 | 1 | 2023-04-25 | 12:15:00 | 2D | 4K Dolby 7.1 | Screen 1 | 200 | 150 | 250.00 |
| 2 | 1 | 2 | 2023-04-25 | 13:00:00 | 2D | 4K ATMOS | Screen 2 | 180 | 120 | 300.00 |
| 3 | 1 | 2 | 2023-04-25 | 16:10:00 | 2D | 4K ATMOS | Screen 2 | 180 | 100 | 300.00 |

---

## Relationships

### Theatre ↔ Show
- **Type**: One-to-Many
- **Description**: One theatre can have multiple shows, but each show belongs to exactly one theatre
- **Foreign Key**: `show.theatre_id` → `theatre.theatre_id`
- **Cascade**: ON DELETE CASCADE

### Movie ↔ Show
- **Type**: One-to-Many
- **Description**: One movie can be shown in multiple shows, but each show shows exactly one movie
- **Foreign Key**: `show.movie_id` → `movie.movie_id`
- **Cascade**: ON DELETE CASCADE

---

## Normalization Summary

All tables comply with:
- ✅ **1NF (First Normal Form)**: All attributes are atomic
- ✅ **2NF (Second Normal Form)**: No partial dependencies
- ✅ **3NF (Third Normal Form)**: No transitive dependencies
- ✅ **BCNF (Boyce-Codd Normal Form)**: All determinants are candidate keys

---

## Total Entity Count
**3 Entities**: Theatre, Movie, Show

## Total Attribute Count
- **Theatre**: 10 attributes
- **Movie**: 10 attributes
- **Show**: 15 attributes

**Total**: 35 attributes across all entities
