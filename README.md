# 🏢 Coworking Space Scheduler Database

A robust MySQL implementation for managing a shared workspace environment. This system handles resource allocation, customer bookings, and automated scheduling logic to prevent conflicts.

## 📂 Project Files
*   **`coworking_scheduler.sql`**: Full script including schema creation, relational constraints, and 10 business logic queries.
*   **`README.md`**: Documentation and query guide.

## 🛠️ Database Schema
The database is built on three high-integrity tables:
1.  **Resources**: Catalogs office assets like Conference Halls, Meeting Rooms, and Equipment (Projectors, PCs).
2.  **Customers**: Maintains a directory of members and their contact information.
3.  **Reservations**: The core engine that maps customers to resources with specific `StartTime` and `EndTime` timestamps.

## 🚀 Setup Instructions
1. Open your database management tool (e.g., [MySQL Workbench](https://www.mysql.com) or [DBeaver](https://dbeaver.io)).
2. (Optional) Run `CREATE DATABASE coworking_scheduler;`.
3. Execute the `coworking_scheduler.sql` script to generate the schema and sample data.

## 📊 Application Queries
The implementation includes 10 specific queries designed to solve common coworking operational challenges:

| ID | Query Goal | Operational Value |
|:---|:---|:---|
| **Q1** | Availability Check | Prevents double-booking by checking specific time slots. |
| **Q2** | Top Customers | Identifies high-value members based on booking frequency. |
| **Q3** | Resource Utilization | Calculates average booking duration to optimize room turnover. |
| **Q4** | Daily Schedule | Generates a management report for a specific date. |
| **Q5** | Underutilized Assets | Lists resources that have never been booked (ROI analysis). |
| **Q6** | Booking by Type | Breaks down demand between "Rooms" and "Equipment". |
| **Q7** | Monthly Reporting | Tracks growth and seasonal usage trends over time. |
| **Q8** | Next Available Slot | Helps staff tell customers exactly when a room will be free. |
| **Q9** | Maintenance Planning | Totals the hours used per resource to schedule repairs. |
| **Q10** | Integrity Check | A safety query to detect any overlapping booking errors. |

## ⚙️ Technical Highlights
*   **Conflict Prevention**: Uses DATETIME logic to ensure resources aren't used by two people at once.
*   **Relational Integrity**: Utilizes Foreign Keys (`FK_Customer`, `FK_Resource`) to ensure every booking is tied to a valid user and item.
*   **Automated IDs**: Implements `AUTO_INCREMENT` for seamless data entry.

