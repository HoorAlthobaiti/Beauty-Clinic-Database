CREATE TABLE Client (
    Client_ID NUMBER(6) PRIMARY KEY,
    First_name VARCHAR(50) NOT NULL,
    Last_name VARCHAR(50) NOT NULL,
    Client_phone NUMBER(12),
    DOB DATE,
    skin_type VARCHAR(30)
);

CREATE TABLE Client_Allergies (
    Client_ID NUMBER(6),
    allergies VARCHAR(100),
    PRIMARY KEY (Client_ID, allergies),
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID)
        ON DELETE CASCADE
);

CREATE TABLE Staff (
    Staff_id NUMBER(6) PRIMARY KEY,
    Staff_name VARCHAR(100) NOT NULL,
    Staff_phone NUMBER(12)
);

CREATE TABLE Receptionist (
    Staff_id NUMBER(6) PRIMARY KEY,
    R_salary NUMBER(10, 2),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
        ON DELETE CASCADE
);

CREATE TABLE Beautician (
    Staff_id NUMBER(6) PRIMARY KEY,
    B_salary NUMBER(10, 2),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
        ON DELETE CASCADE
);

CREATE TABLE Dermatologist (
    Staff_id NUMBER(6) PRIMARY KEY,
    D_salary NUMBER(10, 2),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
        ON DELETE CASCADE
);

CREATE TABLE Treatment (
    Treatment_ID NUMBER(6) PRIMARY KEY,
    Treatment_name VARCHAR(100) NOT NULL,
    price NUMBER(10, 2) NOT NULL
);

CREATE TABLE Appointment (
    Appointment_id NUMBER(6) PRIMARY KEY,
    Appointment_date DATE NOT NULL,
    Appointment_time TIMESTAMP NOT NULL,
    Status VARCHAR(30),
    Client_ID NUMBER(6) NOT NULL,
    Staff_id NUMBER(6) NOT NULL,
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID),
    FOREIGN KEY (Staff_id) REFERENCES Staff(Staff_id)
);

CREATE TABLE Includes (
    Appointment_id NUMBER(6),
    Treatment_ID NUMBER(6),
    PRIMARY KEY (Appointment_id, Treatment_ID),
    FOREIGN KEY (Appointment_id) REFERENCES Appointment(Appointment_id)
        ON DELETE CASCADE,
    FOREIGN KEY (Treatment_ID) REFERENCES Treatment(Treatment_ID)
);

CREATE TABLE Feedback (
    Appointment_id NUMBER(6),
    SeqNo NUMBER(6),
    Rating NUMBER(1) CHECK (Rating BETWEEN 1 AND 5),
    Comments VARCHAR(500),
    PRIMARY KEY (Appointment_id, SeqNo),
    FOREIGN KEY (Appointment_id) REFERENCES Appointment(Appointment_id)
        ON DELETE CASCADE
);



INSERT INTO Client VALUES (1, 'Hoor',    'Althobaiti',    966501110001, DATE '1998-03-14', 'Dry');
INSERT INTO Client VALUES (2, 'Sadeem',  'Alajaji',       966501110002, DATE '1995-07-22', 'Oily');
INSERT INTO Client VALUES (3, 'Danah',   'Alghamdi',      966501110003, DATE '2000-11-05', 'Sensitive');
INSERT INTO Client VALUES (4, 'Adallah', 'Alabduljabbar', 966501110004, DATE '1992-01-30', 'Combination');
INSERT INTO Client VALUES (5, 'Hessa',   'Aldosari',      966501110005, DATE '1988-09-18', 'Normal');

INSERT INTO Client_Allergies VALUES (1, 'Latex');
INSERT INTO Client_Allergies VALUES (1, 'Fragrance');
INSERT INTO Client_Allergies VALUES (3, 'Nickel');
INSERT INTO Client_Allergies VALUES (3, 'Fragrance');
INSERT INTO Client_Allergies VALUES (4, 'Penicillin');

INSERT INTO Treatment VALUES (1, 'Hydrating Facial',   250.00);
INSERT INTO Treatment VALUES (2, 'Laser Hair Removal', 400.00);
INSERT INTO Treatment VALUES (3, 'Chemical Peel',      300.00);
INSERT INTO Treatment VALUES (4, 'Acne Treatment',     350.00);
INSERT INTO Treatment VALUES (5, 'Hair Treatment',     200.00);

INSERT INTO Staff VALUES (1,  'Maha Alzahrani',        966551000001);
INSERT INTO Staff VALUES (2,  'Amal Alghamdi',         966551000002);
INSERT INTO Staff VALUES (3,  'Shahd Almalki',         966551000003);
INSERT INTO Staff VALUES (4,  'Joud Alsubaie',         966551000004);
INSERT INTO Staff VALUES (5,  'Rawan Alanazi',         966551000005);
INSERT INTO Staff VALUES (6,  'Layan Alharthi',        966551000006);
INSERT INTO Staff VALUES (7,  'Ghada Alyami',          966551000007);
INSERT INTO Staff VALUES (8,  'Sondos Alruwaili',      966551000008);
INSERT INTO Staff VALUES (9,  'Atheer Alsalmi',        966551000009);
INSERT INTO Staff VALUES (10, 'Wejdan Alhajri',        966551000010);
INSERT INTO Staff VALUES (11, 'Dr. Hanan Alshamrani',  966551000011);
INSERT INTO Staff VALUES (12, 'Dr. Mona Alsaif',       966551000012);
INSERT INTO Staff VALUES (13, 'Dr. Eman Alduraibi',    966551000013);
INSERT INTO Staff VALUES (14, 'Dr. Lujain Almansour',  966551000014);
INSERT INTO Staff VALUES (15, 'Dr. Salma Alfaifi',     966551000015);

INSERT INTO Receptionist VALUES (1, 6000.00);
INSERT INTO Receptionist VALUES (2, 6200.00);
INSERT INTO Receptionist VALUES (3, 6000.00);
INSERT INTO Receptionist VALUES (4, 6500.00);
INSERT INTO Receptionist VALUES (5, 6100.00);

INSERT INTO Beautician VALUES (6,  7000.00);
INSERT INTO Beautician VALUES (7,  7200.00);
INSERT INTO Beautician VALUES (8,  7500.00);
INSERT INTO Beautician VALUES (9,  7100.00);
INSERT INTO Beautician VALUES (10, 7300.00);

INSERT INTO Dermatologist VALUES (11, 18000.00);
INSERT INTO Dermatologist VALUES (12, 19000.00);
INSERT INTO Dermatologist VALUES (13, 17500.00);
INSERT INTO Dermatologist VALUES (14, 20000.00);
INSERT INTO Dermatologist VALUES (15, 18500.00);

INSERT INTO Appointment VALUES (1, DATE '2026-11-02', TIMESTAMP '2026-11-02 10:00:00', 'Completed', 1, 6);
INSERT INTO Appointment VALUES (2, DATE '2026-11-06', TIMESTAMP '2026-11-06 14:00:00', 'Completed', 3, 11);
INSERT INTO Appointment VALUES (3, DATE '2026-11-09', TIMESTAMP '2026-11-09 09:30:00', 'Completed', 4, 12);
INSERT INTO Appointment VALUES (4, DATE '2026-11-16', TIMESTAMP '2026-11-16 10:30:00', 'Confirmed', 2, 9);
INSERT INTO Appointment VALUES (5, DATE '2026-11-18', TIMESTAMP '2026-11-18 12:00:00', 'Booked',    5, 13);

INSERT INTO Includes VALUES (1, 1);
INSERT INTO Includes VALUES (2, 3);
INSERT INTO Includes VALUES (3, 4);
INSERT INTO Includes VALUES (4, 1);
INSERT INTO Includes VALUES (5, 4);

INSERT INTO Feedback VALUES (1, 1, 5, 'Excellent service and a very clean clinic');
INSERT INTO Feedback VALUES (1, 2, 4, 'Friendly staff');
INSERT INTO Feedback VALUES (2, 1, 5, 'The doctor explained everything clearly');
INSERT INTO Feedback VALUES (2, 2, 4, 'Visible improvement after one week');
INSERT INTO Feedback VALUES (3, 1, 3, 'Treatment was fine, waiting time was long');

COMMIT;


SELECT Appointment_id, Appointment_date, Status
FROM Appointment
WHERE Appointment_date BETWEEN
DATE '2026-11-02' AND DATE '2026-11-09';

SELECT A.Appointment_id,
       C.First_name,
       C.Last_name,
       S.Staff_name,
       A.Appointment_date,
       A.Status
FROM Appointment A
JOIN Client C
ON A.Client_ID = C.Client_ID
JOIN Staff S
ON A.Staff_id = S.Staff_id
WHERE A.Status IN ('Confirmed', 'Booked');

SELECT Status,
       COUNT(Appointment_id) AS Total_Appointments
FROM Appointment
GROUP BY Status;

SELECT Appointment_id,
       AVG(Rating) AS Average_Rating
FROM Feedback
GROUP BY Appointment_id
HAVING AVG(Rating) >= 4;

SELECT Treatment_name, price
FROM Treatment
WHERE price >
      (SELECT AVG(price)
       FROM Treatment);


SELECT S.Staff_id, S.Staff_name
FROM Staff S
JOIN Receptionist R
ON S.Staff_id = R.Staff_id

UNION

SELECT S.Staff_id, S.Staff_name
FROM Staff S
JOIN Beautician B
ON S.Staff_id = B.Staff_id;



UPDATE Appointment
SET Status = 'Confirmed'
WHERE Appointment_id = 5;


DELETE FROM Feedback
WHERE Appointment_id = 3
AND SeqNo = 1;