CREATE VIEW `long_ago_appointment` AS
    SELECT patient.*
    FROM `patient`
        LEFT JOIN `appointment` USING(`patientID`)
    WHERE `appointment`.`apptID` IS NULL
        OR DATE_ADD(`appointment`.`startAt`, INTERVAL 1 YEAR) < NOW();