-- Create a new client, returns the new patient id
INSERT INTO `owner` (`address`, fullName, phone, email, notes)
VALUES ('Kattsunsgatan 22', 'Katnis Everdeen', '070384596', 'katts4ever@gmail.com', 'Revolutionary animal rights mascot, patient bites; billed monthly');

INSERT INTO patient (ownerID, speciesID, `name`, microchipID, DOB, breed, registeredAt)
VALUES (LAST_INSERT_ID(), (SELECT speciesID FROM species WHERE `name` = 'cat'), 'Hawthorn', '', '2025-10-31', 'Oriental shorthair', '2025-11-20');

SELECT LAST_INSERT_ID();

-- Modify/Update pet microchip number via patientID
UPDATE patient SET microchipID = '3434658452'
WHERE patientID = 24;

-- delete specific data from diagnosis via patient name
DELETE FROM diagnosis
WHERE patientID = (SELECT patientID FROM patient WHERE name = 'Purrl');

-- List veterinarians paginated, first page
SELECT * FROM veterinarian ORDER BY vetID LIMIT 10 OFFSET 0;

-- List patients paginated, second page
SELECT * FROM patient ORDER BY `name` DESC LIMIT 10 OFFSET 10;

-- List patients with owners and number of treatments recieved in 2024
SELECT patient.*, `owner`.fullName AS `owner`, COUNT(treatment.treatID) AS treatmentCount
FROM patient INNER JOIN `owner` USING(ownerID)
LEFT JOIN diagnosis USING(patientID) LEFT JOIN treatment USING(diagID)
WHERE YEAR(DATE(treatment.treatedAt)) = '2024'
GROUP BY patient.patientID
HAVING treatmentCount > 0;

-- Find patient by species
SELECT patient.*, species.species FROM patient INNER JOIN species USING(speciesID)
WHERE species.species LIKE '%fox%';

-- View
-- List patients without an appointment the last year
SELECT * FROM overdue_appointment;

-- Stored procedure
-- List patients with owners and number of treatments recieved in 2024
CALL annual_patient_treatment_summary('2024');
