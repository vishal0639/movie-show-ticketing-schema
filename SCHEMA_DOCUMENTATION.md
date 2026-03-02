# Movie Show Ticketing Platform - Database Schema Documentation

## Overview
This document describes the database schema for a movie ticketing platform (similar to BookMyShow) that allows users to view movies, theatres, and show timings for booking tickets.

## Database Design Principles

The schema follows all normalization rules:
- **1NF (First Normal Form)**: All attributes are atomic (no multi-valued or composite attributes)
- **2NF (Second Normal Form)**: All non-key attributes are fully dependent on the primary key
- **3NF (Third Normal Form)**: No transitive dependencies (non-key attributes depend only on the primary key)
- **BCNF (Boyce-Codd Normal Form)**: Every determinant is a candidate key

## Entity Relationship Diagram

```
Theatre (1) ----< (M) Show (M) >---- (1) Movie
```

- One Theatre can have many Shows
- One Movie can be shown in many Shows
- Each Show belongs to exactly one Theatre and one Movie

## Tables and Attributes

### 1. Theatre Table

**Purpose**: Stores information about cinema/theatre locations.

| Attribute | Data Type | Constraints | Description |
|-----------|-----------|-------------|-------------|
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

**Indexes**:
- Primary Key: `theatre_id`
- Index on `city` for faster city-based searches
- Index on `location` for location-based searches

**Sample Data**:
```
theatre_id | theatre_name    | location      | city      | state        | pincode | contact_number
-----------|-----------------|---------------|-----------|--------------|---------|----------------
1          | PVR: Nexus      | For...        | Mumbai    | Maharashtra  | 400001  | +91-22-12345678
2          | PVR: Phoenix    | Phoenix Mall  | Mumbai    | Maharashtra  | 400052  | +91-22-87654321
```

---

### 2. Movie Table

**Purpose**: Stores information about movies available in the system.

| Attribute | Data Type | Constraints | Description |
|-----------|-----------|-------------|-------------|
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

**Indexes**:
- Primary Key: `movie_id`
- Index on `title` for faster title searches
- Index on `language` for language-based filtering
- Index on `certification` for certification-based filtering

**Sample Data**:
```
movie_id | title                          | certification | language | duration_minutes | release_date
---------|-------------------------------|---------------|----------|------------------|-------------
1        | Dasara                         | UA            | Telugu   | 150              | 2023-03-30
2        | Kisi Ka Bhai Kisi Ki Jaan     | UA            | Hindi    | 165              | 2023-04-21
3        | Tu Jhoothi Main Makkaar       | UA            | Hindi    | 155              | 2023-03-08
4        | Avatar: The Way of Water      | UA            | English  | 192              | 2022-12-16
```

---

### 3. Show Table

**Purpose**: Stores individual show instances linking movies to theatres with specific date, time, format, and audio details.

| Attribute | Data Type | Constraints | Description |
|-----------|-----------|-------------|-------------|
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

**Indexes**:
- Primary Key: `show_id`
- Foreign Key: `theatre_id` references `theatre(theatre_id)`
- Foreign Key: `movie_id` references `movie(movie_id)`
- Composite Index on `(theatre_id, show_date)` for faster theatre-date queries
- Composite Index on `(movie_id, show_date)` for faster movie-date queries
- Composite Index on `(show_date, show_time)` for faster datetime queries
- Unique Constraint on `(theatre_id, movie_id, show_date, show_time, format)` to prevent duplicate shows

**Sample Data**:
```
show_id | theatre_id | movie_id | show_date  | show_time | format | audio_format      | screen_number | total_seats | available_seats | price_per_ticket
--------|------------|----------|------------|-----------|--------|-------------------|---------------|-------------|-----------------|-----------------
1       | 1          | 1        | 2023-04-25 | 12:15:00  | 2D     | 4K Dolby 7.1     | Screen 1      | 200         | 150             | 250.00
2       | 1          | 2        | 2023-04-25 | 13:00:00  | 2D     | 4K ATMOS         | Screen 2      | 180         | 120             | 300.00
3       | 1          | 2        | 2023-04-25 | 16:10:00  | 2D     | 4K ATMOS         | Screen 2      | 180         | 100             | 300.00
```

---

## Normalization Analysis

### 1NF (First Normal Form) Compliance
✅ **Compliant**: All attributes are atomic
- No multi-valued attributes (e.g., no comma-separated lists)
- No composite attributes (e.g., address is split into location, city, state, pincode)

### 2NF (Second Normal Form) Compliance
✅ **Compliant**: All tables are in 2NF
- Theatre table: All attributes depend on `theatre_id` (primary key)
- Movie table: All attributes depend on `movie_id` (primary key)
- Show table: All attributes depend on `show_id` (primary key), no partial dependencies

### 3NF (Third Normal Form) Compliance
✅ **Compliant**: No transitive dependencies
- Theatre table: No non-key attribute depends on another non-key attribute
- Movie table: No transitive dependencies
- Show table: All attributes directly depend on the primary key

### BCNF (Boyce-Codd Normal Form) Compliance
✅ **Compliant**: All determinants are candidate keys
- All functional dependencies have candidate keys as determinants
- No overlapping candidate keys causing anomalies

## Relationships

1. **Theatre ↔ Show**: One-to-Many
   - One theatre can have multiple shows
   - Each show belongs to exactly one theatre
   - Enforced by foreign key `show.theatre_id → theatre.theatre_id`

2. **Movie ↔ Show**: One-to-Many
   - One movie can be shown in multiple shows
   - Each show shows exactly one movie
   - Enforced by foreign key `show.movie_id → movie.movie_id`

## Query Examples

### P2 Query: List all shows on a given date at a given theatre

```sql
SELECT 
    s.show_id,
    m.title AS movie_title,
    m.certification,
    m.language,
    s.show_date,
    s.show_time,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    s.format,
    s.audio_format,
    s.screen_number,
    s.available_seats,
    s.total_seats,
    s.price_per_ticket,
    t.theatre_name,
    t.location
FROM 
    `show` s
INNER JOIN 
    `movie` m ON s.movie_id = m.movie_id
INNER JOIN 
    `theatre` t ON s.theatre_id = t.theatre_id
WHERE 
    s.theatre_id = 1
    AND s.show_date = '2023-04-25'
    AND s.is_active = TRUE
ORDER BY 
    s.show_time ASC;
```

## Usage Instructions

1. **Setup Database**:
   ```sql
   -- Run schema.sql to create tables and insert sample data
   source schema.sql;
   ```

2. **Execute P2 Query**:
   ```sql
   -- Run queries.sql for the P2 solution and additional queries
   source queries.sql;
   ```

3. **Customize Parameters**:
   - Replace `theatre_id = 1` with your desired theatre ID
   - Replace `show_date = '2023-04-25'` with your desired date (YYYY-MM-DD format)

## Additional Features

- **Cascading Deletes**: If a theatre or movie is deleted, all associated shows are automatically deleted
- **Timestamps**: Automatic tracking of record creation and updates
- **Active Flag**: Shows can be marked as inactive without deletion
- **Indexes**: Optimized for common query patterns (theatre-date, movie-date, datetime searches)

## Future Enhancements (Not in Current Schema)

Potential additions for a complete ticketing system:
- User/Account table
- Booking/Reservation table
- Payment table
- Seat mapping table
- Reviews/Ratings table
- Theatre amenities table
