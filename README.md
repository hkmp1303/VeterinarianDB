# Veterinary Clinic Database

The database is designed for a community veterinary clinic which focuses on providing medical and behavioral care to pets. This system has not been specifically designed for providing services to livestock which would have additional table requirements and differing entity scopes from the current design. For example, the inclusion of livestock could require a location table to depict onsite versus off site appointments. The system manages administrative, diagnotic and demographic data, such as appointments, diagnosis and veterinary specialization to document medical and behavioral serivces rendered to customers and their pets.

### User roles
- Receptonist - register new patients, book appointments
- Veterinarians - record medical documentation including diagnoses, treatment and patient roles.
- Administrators - oversee the system, manage patient and staff data and deduce supply needs.

### Information managed
- Owner identity and contact information
- Patient demographics such as species, birthdate and microchip number
- Veterinarians and their specializations
- Appointments, diagnoses and treatments
- Species classifications, exotic or domestic

The system ensures traceability between owners, patients and healthcare events.

# Table Structure

## EER Diagram

![Veterinary EER Diagram](diagram.png)
<br>

View full diagram [here](https://www.yworks.com/yed-live/?file=https://gist.githubusercontent.com/hkmp1303/e6d6c9b90db04ed4578fe87b956ef386/raw/c31d684e0a2d42b39fc73dcbf617c7211199f24c/Untitled%20Document).
### EER Diagram Key
  - Fields are clustered together by table
  - Yellow fields are Foreign keys
  - Green fields are primary keys
  - Rombs are pivot tables
<br>

### Primary and Foreign Keys

All tables use an INT UNSIGNED AUTO_INCREMENT primary key
- **Primary Keys**
  - Patient table: PatientID
  - Veterinarian table: VetID
  - Owner table: OwnerID
  - Species table: SpeciesID
  - Specialization table: SpecialID
  - Treatment: TreatID
  - Treatment Type: TreatmentTypeID
  - Diagnosis table: DiagID
  - Appointment table: ApptID
- **Foreign Keys**
  - Patient table
    - SpeciesID
    - OwnerID
  - Specialization table
    - SpeciesID
    - TreatmentTypeID
  - Treatment table
    - VetID
    - DiagID
    - TreatmentTypeID
  - Diagnosis table
    - VetID
    - PatientID
  - Appointment
    - VetID
    - PatientID

### The database consists of the following main tables:

### Patient
This table refers to the animal recieving care or health management services.

### Owner
The person responsible for the patient's welfare and care which also reflects legal and fiduciary responsibility for the animal. Their contact information is stored.

### Veterinarian
The animal professional who is providing medical or behavioral care to the patient. The system stores their specializations, contact information and basic demographic information.

### Specialization
The specific proficencies of a particular veterinarian such as behavioral, surgical or routine care. Some specializations have a strong relationship with various treatments and diagnoses. Other specializations have a strong relationship with species.

### Specializes_in
This tables links veterinarians to one or many specializations (M-M).

### Species
The species of the patient which is differentiated by species type, domestic or exotic, as well as species and by breed within the patient table. Species was initally considered an attribute of the patient table. However, in order to normalize the data for use in the specialization table as well as the patient table, this attribute was refactored into it's own table.

### Diagnosis
The patient's condition(s) which are managed by one or more veterinarian at the clinic. Diagnosis has a weak realtionship to treatments.

### Treatement
The procedure(s) or protocol(s) provided by a veterinarian to a patient during an appointment optionally based on their diagnos(es).

### Treatment Type
This table stores the name and treatment type ID which allows for the categorization of treatments.

### Appointment
This table provides a record of visits to the clinic by a patient and their owner. This table stores the details of those visits.

### Provided_at
This table links treatments and appointments. Many treatments can be provided at an appointment. One treatment can be repeated multiple times at many appointmnets.



## Relationships and Reasoning

**One to Many (1-M)**
- One owner can have many pets (patients)
- One veterinarian can make many diagnoses.
- One species can belong to many patients.
**Many to Many (M-M):**
- Veterinarians can have multiple specializations, and each specialization can apply to multiple veterinarians. This relationship is expressed in the Specializes_in table.

### Structure Reasoning
- Avoids data duplication: By storeing data fields in only one table and joining them as needed by using a foreign key
- Separation of concerns: concepts are spearated into thier own tables to provide clarity now and in the future if implimented in code.
- Scalable: the structure allows expansion by adding additional data to current tables or adding entirely new data entities
- Real-world relationships: The database was designed to support actual uses cases. For example, veterinarians with multiple specialities.

## Normalization

The schema follows Third Normal Form (3NF). No deviations from normalization were appropriate for this design.
- 1NF:
  - All tables contain atomic values with no repeating groups
- 2NF:
  - Non key attributes depend on the full primary key.
  - Associative pivot tables use composite keys or sperate IDs to enforce full dependency
- 3NF
  - All attributes are dependant only on the key
  - Derived or redundant data are stored only once. For example, species name or owner information is stored once and referenced using foreign key(s).

## Choice of Data types

Several data types were chosen for clarity and efficiency. These data types ensure consistency and appropriate memory usage:
- INT UNSIGNED
  - Used for primary keys and foreign keys bcuse IDs are numberic and never negative
- VARCHAR(45)
  - Used for several attributes which vary unpredictably in length but remain single line attributes without containing linebreaks.
    A default length of 45 was used for ease of development, a phone number can indeed fit in 15 characters but having more enables one to input work/home landline/cell number combinations.
- TEXT
  - Used for notes and descriptions where input is expected to exceed a single line, data is likely to be appended and stored over time.
- DATE / DATETIME
  - Used for birthdates and appointment times to support sorting, filtering and date functions.
- ENUM
  - Used for fields with restricted valid values, confirmed or unconfirmed. This data type is easily expandable.

## Security Aspects
To protect data integrity the following strategies were used:
- Primary key and Foreign Key constraints were used to prevent orphan records and ensure all relationships remain valid
- NOT NULL constraints were applied to fields where missing data woudl cause ambiguity
- UNIQUE constraints were applied to values like email address and microchip numbers that must not be duplicated. Within the patient table, there is a composite unique constraint consisting of the ownerID and pet name to prevent duplicate registrations.
- Indexing frequently searched columns
  - Examples INDEX (patientID) or INDEX (vetID) improves performance for appointment or diagnosis filtering
  - Foreign key constraints are automatically indexed in MySQL Workbench.

 ## Author
 Heather Payne
