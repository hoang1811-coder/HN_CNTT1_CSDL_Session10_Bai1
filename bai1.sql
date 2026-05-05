DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100) NOT NULL,
    Age INT,
    Room_Number VARCHAR(10),
    HIV_Status VARCHAR(20),              
    Mental_Health_History TEXT       
);

INSERT INTO Patients (Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History) VALUES
('Nguyễn Văn A', 30, 'P101', 'Negative', 'None'),
('Trần Thị B', 25, 'P102', 'Positive', 'Depression'),
('Lê Văn C', 40, 'P103', 'Negative', 'Anxiety'),
('Phạm Thị D', 35, 'P104', 'Positive', 'Bipolar Disorder');

CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

