[README (1).md](https://github.com/user-attachments/files/37008547/README.1.md)
# Beauty Clinic Database

A relational database for a beauty clinic, written in Oracle SQL. It manages clients, staff, treatments, appointments, and client feedback.

The script creates 10 related tables, fills them with sample data, and runs example queries.

## ER Diagram

```mermaid
erDiagram
    Client ||--o{ Client_Allergies : has
    Client ||--o{ Appointment : books
    Staff ||--o{ Appointment : handles
    Staff ||--o| Receptionist : "is a"
    Staff ||--o| Beautician : "is a"
    Staff ||--o| Dermatologist : "is a"
    Appointment ||--o{ Includes : contains
    Treatment ||--o{ Includes : "is part of"
    Appointment ||--o{ Feedback : receives
```

## Tables

| Table              | Description                                        | Primary key                    |
|--------------------|----------------------------------------------------|--------------------------------|
| `Client`           | Client details and skin type                       | `Client_ID`                    |
| `Client_Allergies` | Allergies of each client (multivalued attribute)   | `Client_ID`, `allergies`       |
| `Staff`            | Information shared by all staff members            | `Staff_id`                     |
| `Receptionist`     | Receptionists and their salaries                   | `Staff_id`                     |
| `Beautician`       | Beauticians and their salaries                     | `Staff_id`                     |
| `Dermatologist`    | Dermatologists and their salaries                  | `Staff_id`                     |
| `Treatment`        | Treatments and their prices                        | `Treatment_ID`                 |
| `Appointment`      | Appointments linking a client with a staff member  | `Appointment_id`               |
| `Includes`         | Treatments in each appointment (many-to-many)      | `Appointment_id`, `Treatment_ID` |
| `Feedback`         | Ratings and comments for each appointment          | `Appointment_id`, `SeqNo`      |

## Queries

| Query                                              | Concept                   |
|----------------------------------------------------|---------------------------|
| Appointments between two dates                     | `BETWEEN`                 |
| Confirmed and booked appointments with client and staff names | `JOIN`, `IN`   |
| Number of appointments for each status             | `GROUP BY`, `COUNT`       |
| Appointments with an average rating of 4 or more   | `HAVING`, `AVG`           |
| Treatments priced above the average                | Subquery                  |
| All receptionists and beauticians                  | `UNION`                   |
| Confirm an appointment                             | `UPDATE`                  |
| Remove a feedback entry                            | `DELETE`                  |

### Example

```sql
SELECT Treatment_name, price
FROM Treatment
WHERE price > (SELECT AVG(price) FROM Treatment);
```

The average price in the sample data is 300, so the result is:

| Treatment_name     | price |
|--------------------|-------|
| Laser Hair Removal | 400   |
| Acne Treatment     | 350   |

## Data Integrity

- Primary and foreign keys connect all tables
- `NOT NULL` on required fields
- `CHECK` keeps ratings between 1 and 5
- `ON DELETE CASCADE` removes dependent rows, such as the feedback of a deleted appointment

## How to Run

1. Open Oracle SQL Developer and connect to your database.
2. Open `BeautyClinic.sql`.
3. Click **Run Script** (F5).

Run the script in a schema that does not already contain these tables.

## Note

All data in this project is sample data.
