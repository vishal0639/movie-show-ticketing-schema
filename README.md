# Movie Show Ticketing Platform - Database Schema

This repository contains the complete database schema design for a movie ticketing platform (similar to BookMyShow) that allows users to view movies, theatres, and show timings.

## 📋 Assignment Overview

### P1: Database Schema Design
- List all entities, their attributes, and table structures
- Ensure tables follow 1NF, 2NF, 3NF, and BCNF normalization rules
- Provide SQL queries to create tables with sample data

### P2: Query Implementation
- Write a query to list all shows on a given date at a given theatre along with their respective show timings

## 📁 Files in this Repository

1. **`schema.sql`** - Complete database schema with:
   - CREATE TABLE statements for all entities
   - Sample data INSERT statements
   - Indexes and foreign key constraints

2. **`queries.sql`** - SQL queries including:
   - P2 solution query
   - Alternative queries using theatre name
   - Additional useful queries for date ranges and movie listings

3. **`SCHEMA_DOCUMENTATION.md`** - Comprehensive documentation covering:
   - Entity relationship diagrams
   - Detailed table structures with all attributes
   - Normalization analysis (1NF, 2NF, 3NF, BCNF)
   - Sample data examples
   - Query explanations

4. **`ENTITIES_SUMMARY.md`** - Quick reference guide with:
   - List of all entities
   - Attributes for each entity
   - Table structure summary

## 🗄️ Database Entities

### 1. Theatre
Stores cinema/theatre location information.

**Key Attributes**: theatre_id, theatre_name, location, city, state, contact_number

### 2. Movie
Stores movie information.

**Key Attributes**: movie_id, title, certification, language, duration_minutes, release_date

### 3. Show
Stores individual show instances linking movies to theatres.

**Key Attributes**: show_id, theatre_id, movie_id, show_date, show_time, format, audio_format

## 🚀 Quick Start

### Prerequisites
- MySQL 5.7+ or MySQL 8.0+
- MySQL client or MySQL Workbench

### Setup Instructions

1. **Create Database**:
   ```sql
   CREATE DATABASE movie_ticketing;
   USE movie_ticketing;
   ```

2. **Run Schema Script**:
   ```sql
   source schema.sql;
   ```
   Or execute the contents of `schema.sql` in your MySQL client.

3. **Verify Data**:
   ```sql
   SELECT COUNT(*) FROM theatre;
   SELECT COUNT(*) FROM movie;
   SELECT COUNT(*) FROM `show`;
   ```

4. **Run P2 Query**:
   ```sql
   source queries.sql;
   ```
   Or execute the P2 query from `queries.sql` with your desired parameters.

## 📊 Example P2 Query Usage

```sql
-- List all shows on April 25, 2023 at PVR: Nexus (theatre_id = 1)
SELECT 
    s.show_id,
    m.title AS movie_title,
    m.certification,
    m.language,
    s.show_date,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    s.format,
    s.audio_format,
    s.screen_number,
    s.available_seats,
    s.price_per_ticket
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

## ✅ Normalization Compliance

All tables are designed to comply with:
- ✅ **1NF**: All attributes are atomic
- ✅ **2NF**: No partial dependencies
- ✅ **3NF**: No transitive dependencies
- ✅ **BCNF**: All determinants are candidate keys

See `SCHEMA_DOCUMENTATION.md` for detailed normalization analysis.

## 📝 Sample Data

The schema includes sample data for:
- 4 theatres (including PVR: Nexus, PVR: Phoenix, INOX: R-City, Cinepolis: Seawoods)
- 6 movies (Dasara, Kisi Ka Bhai Kisi Ki Jaan, Tu Jhoothi Main Makkaar, Avatar: The Way of Water, Pathaan, John Wick: Chapter 4)
- Multiple shows across different dates (April 25, April 26, May 19, 2023)

## 🔍 Key Features

- **Referential Integrity**: Foreign key constraints ensure data consistency
- **Cascading Deletes**: Automatic cleanup when parent records are deleted
- **Indexes**: Optimized for common query patterns
- **Timestamps**: Automatic tracking of record creation and updates
- **Active Flag**: Shows can be marked inactive without deletion

## 📖 Documentation

For detailed information, please refer to:
- **`SCHEMA_DOCUMENTATION.md`** - Complete schema documentation
- **`ENTITIES_SUMMARY.md`** - Quick reference for entities and attributes

## 🧪 Testing

All SQL queries are directly executable on MySQL database. Tested with:
- MySQL 8.0+
- MySQL 5.7+

## 📄 License

This is an assignment submission for educational purposes.

## 👤 Author

Database schema designed for movie ticketing platform assignment.
