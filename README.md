# 🎟️ BookMyShow SQL Database & Analytics

![MySQL](https://shields.io)
![SQL](https://shields.io)
![Status](https://shields.io)

A relational database schema and exploratory data analysis (EDA) project modeled after the **BookMyShow** ticketing and event-booking platform. This repository contains Data Definition Language (DDL) scripts to build the normalized database and Data Query Language (DQL) scripts to extract key business metrics.

---

## 📋 Table of Contents
- [Database Schema](#-database-schema)
- [Entity Relationships](#-entity-relationships)
- [Key Analytical Queries](#-key-analytical-queries)
- [Getting Started](#-getting-started)
- [Project Structure](#-project-structure)

---

## 🗄️ Database Schema

The `bookmyshow` database consists of **6 relational tables** designed to track venues, events, customers, show schedules, ticket bookings, and user reviews.

| Table | Primary Key | Description | Foreign Keys |
| :--- | :--- | :--- | :--- |
| `venues` | `venue_id` | Stores venue names, types, cities, areas, seating capacities, and screen/hall counts. | — |
| `events` | `event_id` | Stores event titles, categories, languages, genres, durations, release dates, and critic ratings. | — |
| `customers` | `customer_id` | Tracks user demographics, locations, signup dates, membership tiers, and category preferences. | — |
| `shows` | `show_id` | Connects events to venues with show dates, times, base prices, and show capacities. | `event_id` → `events`<br>`venue_id` → `venues` |
| `bookings` | `booking_id` | Logs customer reservations, seats booked, total amounts, payment modes, and booking statuses. | `customer_id` → `customers`<br>`show_id` → `shows` |
| `ratings` | `rating_id` | Records customer reviews (constrained between `1` and `5`) and review dates. | `customer_id` → `customers`<br>`event_id` → `events` |

---

## 🔗 Entity Relationships

```text
  customers ──< bookings >── shows >── events
      │                        │         │
      └───────< ratings >──────┼─────────┘
                               ▼
                             venues
```

---

## 📊 Key Analytical Queries

The SQL script answers several core business and operational questions:

1. **Database Record Audits:** Performs row count checks across all 6 tables (`venues`, `events`, `customers`, `shows`, `bookings`, `ratings`) to verify data ingestion.
2. **Metro Venue Capacity Analysis:** Filters venues in major hubs (Bangalore and Mumbai) and ranks them by `total_capacity`.
3. **Event Inventory by Category:** Aggregates total events available across different entertainment categories.
4. **Pricing Insights:** Joins `events` and `shows` to calculate the rounded average `base_price` per event category.
5. **Geographic Footprint:** Counts distinct venues per city to evaluate regional presence.
6. **Confirmed Category Revenue:** Joins `bookings`, `shows`, and `events` to compute total revenue from confirmed (`"booked"`) transactions grouped by category.

---

## 🚀 Getting Started

### Prerequisites
* **MySQL 8.0+** (or MariaDB / compatible RDBMS)
* A SQL client such as **MySQL Workbench**, **DBeaver**, or **VS Code**

### Installation & Execution
1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd bookmyshow-sql-analytics
   ```
2. **Initialize the schema:**
   Open your SQL client and run the `CREATE DATABASE` and `CREATE TABLE` statements in order so parent tables (`venues`, `events`, `customers`) are created before child tables (`shows`, `bookings`, `ratings`).
3. **Load your dataset:**
   Import your CSV files or run your `INSERT INTO` scripts to populate the tables.
4. **Run the queries:**
   Execute the `SELECT` statements to generate insights.

---

## 📁 Project Structure

```text
bookmyshow-sql-analytics/
├── bookmyshow.sql      # Schema definitions and analytical queries
└── README.md           # Project documentation
```

---

## 🤝 Contributing
Contributions, issues, and feature requests are welcome! Feel free to fork the repository and submit a pull request with additional analytical queries or schema optimizations.
