# Delivery Service Management

## Description

Delivery Service Management is a database project designed for a local delivery company. It allows the company to manage couriers, organize deliveries, track delivery statuses, and analyze its business activity.

The main objective is to create a reliable and structured database using SQL to store, manage, and retrieve delivery information.

## Technologies Used

- **MySQL** – Database management system.
- **SQL** – Database creation, data manipulation, and queries.
- **Git & GitHub** – Version control and project management.

## Database Structure

The database is named `delivery_service` and contains two main tables:

### 1. Couriers

Stores information about delivery couriers.

| Column | Description |
|---|---|
| id | Unique identifier (Primary Key) |
| name | Full name of the courier (Unique) |
| phone | Courier phone number |
| vehicle_type | Vehicle type (motorcycle or car) |
| description | Additional information (Optional) |

### 2. Deliveries

Stores information about delivery operations.

| Column | Description |
|---|---|
| id | Unique identifier (Primary Key) |
| order_reference | Unique order reference |
| description | Description of the order |
| amount | Order amount in DH |
| status | Delivery status (pending or delivered) |
| delivery_date | Delivery date |
| courier_id | Courier identifier (Foreign Key) |

### Database Relationship

- One courier can be responsible for multiple deliveries.
- Each delivery is assigned to one courier.
- The relationship between `couriers` and `deliveries` is **One-to-Many (1:N)**.

## Features

### SQL Database Creation
- Create the `delivery_service` database.
- Create `couriers` and `deliveries` tables.
- Define primary keys and foreign keys.
- Apply constraints such as `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT`.

### Data Management
- Insert at least 6 couriers.
- Insert at least 30 deliveries.
- Update an existing delivery.
- Delete an existing delivery.
- Manage different delivery statuses and dates.

### Search and Filtering
- Display all deliveries.
- Filter deliveries by status.
- Search deliveries with an amount greater than 500 DH.
- Find deliveries between two dates.
- Search deliveries by courier.
- Search by description keyword.
- Sort deliveries by date or amount.
- Display the 5 highest-value deliveries.
- Display the 10 most recent deliveries.

### Calculations and Statistics
- Calculate the total amount of all deliveries.
- Calculate the total amount of delivered orders.
- Calculate the total amount of pending orders.
- Count all deliveries.
- Calculate the average delivery amount.
- Find the highest and lowest delivery amounts.
- Calculate monthly delivery totals and counts.

## Project Structure

```text
delivery-service/
│
├── database.sql
├── README.md
└── .gitignore
```

## Installation and Setup

### 1. Clone the repository

```bash
git clone YOUR_REPOSITORY_URL
```

### 2. Navigate to the project folder

```bash
cd delivery-service
```

### 3. Import the database

Using MySQL:

```bash
mysql -u root -p < database.sql
```

### 4. Verify the database

```sql
SHOW DATABASES;

USE delivery_service;

SHOW TABLES;
```

## Learning Objectives

Through this project, I practiced:

- Creating relational databases.
- Understanding primary and foreign keys.
- Applying SQL constraints.
- Performing CRUD operations.
- Using SQL JOINs.
- Filtering and sorting data.
- Using aggregate functions such as `COUNT()`, `SUM()`, `AVG()`, `MAX()`, and `MIN()`.
- Writing SQL queries for business statistics.
- Maintaining data integrity.

## Author

**Zakariya**

## Project Information

- **Project:** Delivery Service Management
- **Category:** Back-End Development
- **Database:** MySQL
- **Duration:** 5 Days
- **Submission Date:** 18 December 2026
