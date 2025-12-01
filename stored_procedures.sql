DROP procedure IF EXISTS `annual_patient_treatment_summary`;

DELIMITER $$
CREATE PROCEDURE `annual_patient_treatment_summary`(IN `year` CHAR(4))
BEGIN
SELECT patient.*, `owner`.fullName, COUNT(treatment.treatID) AS treatmentCount
FROM patient INNER JOIN `owner` USING(ownerID)
LEFT JOIN diagnosis USING(patientID) LEFT JOIN treatment USING(diagID)
WHERE YEAR(DATE(treatment.treatedAt)) = `year`
GROUP BY patient.patientID, diagnosis.diagID
HAVING treatmentCount > 0;
END$$
DELIMITER ;