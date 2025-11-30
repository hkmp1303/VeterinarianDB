--
-- Dumping data for table `veterinarian`
--

LOCK TABLES `veterinarian` WRITE;
/*!40000 ALTER TABLE `veterinarian` DISABLE KEYS */;
INSERT INTO veterinarian
VALUES (1, 'Greta Thunberg', 'greta.thunberg@hamas.com', '070123456'),
(2, 'Anna Lind', 'anna.lind@gav.se', '071234234'),
(3, 'Robyn', 'robyn@guldbaggen.se', '076894578'),
(4, 'Ingrid Bergman', 'ingrid.bergman@filmstaden.se', '073849572'),
(5, 'Greta Garbo', 'greta.garbo@nfbio.se', '070959847'),
(6, 'Alicia Viknader', 'alicia.viknader@cannes.fr', '079483729'),
(7, 'Linda Skugge', 'linda.skugge@bok.se', '070374582'),
(8, 'Alexander Skarsgård', 'alex.skars@sfbio.se', '071945839'),
(9, 'Astrid Lindgren', 'astrid.pippi@villavillerkulla.se', '070987403'),
(10, 'Selma Lagerlöf', 'selma.holgerson@selmapris.se', '070845932'),
(11, 'Anja Pärson', 'anja.alpine@guld.se', '070436785'),
(12, 'Carolina Klüft', 'carolina.sprint@olympics.eu', '070457896'),
(13, 'Nanne Grönvall', 'nanne@guldbaggen.se', '070485968'),
(14, 'Maria Lundqvist', 'maria.qvist@opera.se', '070938488'),
(15, 'Lisa Ekdal', 'lisa.ekdal@guldbaggen.se', '070484776');
/*!40000 ALTER TABLE `veterinarian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `owner`
--

LOCK TABLES `owner` WRITE;
/*!40000 ALTER TABLE `owner` DISABLE KEYS */;
INSERT INTO 'owner'
VALUES (1, 'Frihetsvägen 17', 'Maya Angelou', '078456934', 'maya@cuba.cu', ''),
(2, 'Boktok 43', 'Toni Morrison', '070485734', 'chloe.morrison@howard.edu', ''),
(3, 'Bostongatan 65', 'Sylvia Plath', '070748389', 'poet@belljar.com', ''),
(4, 'Pasadinagatan 45', 'Octavia Butler', '070090210', 'maya@cuba.cu', ''),
(5, 'Datorgatan 01', 'Grace Hopper', '078456934', 'grace.hops@cobal.net', ''),
(6, 'Rymdgatan 99', 'Katherine Johnson', '070989789', 'tragectory@nasa.gov', ''),
(7, 'Tradvägen 67', 'Radia Perlman', '070475832', 'spanning.tree@stprotocol.edu', ''),
(8, 'San Diegogatan 12', 'Carol Greider', '070547896', 'carol.biologist@molecular.cu', ''),
(9, 'Alabamagatan 90', 'Mae Jemison', '070495756', 'mae.j@astro.net', ''),
(10, 'Clark Cottagevägen 87', 'Mary Keller', '070987897', 'sister.mary@basic.net', ''),
(11, 'Jämlikhetsvägen 18', 'Brianna Wu', '0703534530', 'brianna.wu@revolution60.com', ''),
(12, 'Cpugatan 11', 'Lynn Conway', '070202148', 'chip.design@revolution.net', ''),
(13, 'Lincvägen 56', 'Mary Allen Wilkes', '070543765', 'operate@system.net', ''),
(14, 'Standardsvägen 64', 'Evelyn Boyd Granville', '070975322', 'phd.math@yale.edu', ''),
(15, 'Läraregatan 23', 'Jean Sammet', '070756234', 'natural.language@cobol.net', ''),
(16, 'Aivägen 84', 'Daphne Koller', '070525256', 'cofounder@coursera.edu', '');
/*!40000 ALTER TABLE `owner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `species`
--

LOCK TABLES `species` WRITE;
/*!40000 ALTER TABLE `species` DISABLE KEYS */;
INSERT INTO species
VALUES (1, 'Cat', 'Domestic'),
(2, 'Dog', 'Domestic'),
(3, 'Rabbit', 'Domestic'),
(4, 'Guinea Pig', 'Domestic'),
(5, 'Rat', 'Domestic'),
(6, 'Ferret', 'Domestic'),
(7, 'Mouse', 'Domestic'),
(8, 'Gerbil', 'Domestic'),
(9, 'Betta Fish', 'Domestic'),
(10, 'Cockatiel', 'Domestic'),
(11, 'Canary', 'Domestic'),
(12, 'Tortoise', 'Exotic'),
(13, 'Iguana', 'Exotic'),
(14, 'Axolotl', 'Exotic'),
(15, 'Sugar Glider', 'Exotic'),
(16, 'Hermit Crab', 'Exotic'),
(17, 'Chinchilla', 'Exotic'),
(18, 'Cockatoo', 'Exotic'),
(19, 'Fennec Fox', 'Exotic'),
(20, 'Chameleon', 'Exotic'),
(21, 'Insect', 'Exotic'),
(22, 'Parrot', 'Exotic'),
(23, 'Snake', 'Exotic'),
(24, 'Tarantula', 'Exotic'),
(25, 'Scorpion', 'Exotic'),
(26, 'Gecko', 'Exotic');
/*!40000 ALTER TABLE `species` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO patient
VALUES (1, 16, 12, 'Laggy', '0010101010', '2019-08-14', 'Leopard Tortoise', '2023-11-02 14:22:11', "Carries his shell like it's designer luggage."),
(2, 16, 17, 'Cache', '0010101010', '2017-05-09', 'Long-tailed Chinchilla', '2024-03-18 09:44:52', "Dust bath addict—refuses to share."),
(3, 15, 13, 'Bugsy', '4645745754', '2018-02-27', 'Snow Iguana', '2022-12-01 16:08:29', "Sunbathes so hard you'd think he was solar-powered."),
(4, 14, 24, 'Debugger', '', '2016-11-03', 'Chilean Rose Tarantula', '2025-01-17 11:55:48', "Axolotl who smiles like he knows your secrets."),
(5, 13, 2, 'Snippet', '7860875456', '2014-06-22', 'Whippet', '2023-04-29 13:10:07', "Runs zoomies at 200 Mbps."),
(6, 12, 8, 'Bluetooth', '5345353534', '2020-07-10', 'Mongolian Gerbil', '2024-07-26 15:44:31', "Tries to tunnel through anything, including shoes."),
(7, 11, 2, 'Chip', '3643645767', '2013-03-02', 'Beagle', '2022-09-14 08:22:55', "Knows exactly when treat bags rustle."),
(8, 10, 3, 'Floppy', '2435354656', '2021-05-28', 'Holland Lop', '2025-02-10 17:03:14', "Professional carrot thief."),
(9, 9, 18, 'Ada-Byte', '2353456575', '1984-09-17', 'Moluccan Cockatoo', '2023-08-21 12:58:44', "Screams like a dial-up modem when excited."),
(10, 8, 20, 'Vector', '9769674553', '2012-04-16', 'Veiled Chameleon', '2024-10-06 10:11:30', "Changes colors depending on mood: mostly drama."),
(11, 7, 14, 'Gizmo', '', '2019-03-12', 'Firebelly Axolotl', '2022-05-19 12:01:22', "Thinks the tank filter is a mortal enemy."),
(12, 6, 15, 'Glitch', '9769678465', '2020-01-31', 'Pied Sugar Glider', '2023-06-30 09:43:12', "Sleeps in pockets without permission."),
(13, 5, 20, 'Pixel', '6456335346', '2011-10-21', 'Veiled Chameleon', '2024-11-15 10:56:03', "Camouflages only when someone says 'vet'."),
(14, 5, 5, 'Patch', '8686796797', '2023-01-02', 'Dumbo Rat', '2023-12-27 14:38:41', "Chews wires like it's his side hustle."),
(15, 5, 19, 'Loopy', '6457658686', '2016-12-14', 'Fox', '2022-03-07 13:12:55', "Big ears, chaos too strong."),
(16, 5, 25, 'Segfaultee', '', '2014-09-03', 'Emperor Scorpion', '2024-01-09 11:27:29', "Will pinch you for absolutely no reason."),
(17, 4, 23, 'Widget', '8918347741', '1998-04-02', 'Ball Python', '2025-01-03 15:44:01', "Does the 'snake yawn' at least five times a day."),
(18, 3, 6, 'FizzBuzz', '8345739472', '2017-06-13', 'Albino Ferret', '2023-09-22 08:12:44', "War dances like he’s possessed."),
(19, 2, 1, 'Purrl', '2313120017', '2015-11-19', 'Abyssinian', '2024-03-03 19:55:55', "Will sit on your keyboard on purpose."),
(20, 2, 16, 'Bash', '', '2018-04-29', 'Strawberry Hermit Crab', '2023-07-11 16:21:18', "Switches shells like they're outfits."),
(21, 1, 22, 'Pi', '1231242353', '1987-02-15', 'Macaw', '2022-10-09 10:49:03', "Knows over 100 words and uses all of them loudly."),
(22, 1, 22, 'Tau', '8918347741', '1979-07-08', 'African Grey', '2024-02-24 13:22:40', "Judges everyone. Constantly."),
(23, 1, 9, 'Sigma', '', '2022-12-11', 'Halfmoon', '2024-05-02 17:39:26', "Stares into your soul through the glass.");
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `treatment_type`
--

LOCK TABLES `treatment_type` WRITE;
/*!40000 ALTER TABLE `treatment_type` DISABLE KEYS */;
INSERT INTO treatment_type
VALUES (1, 'Dental'),
(2, 'Behavioral training'),
(3, 'Hygiene'),
(4, 'Surgical'),
(5, 'Wound care'),
(6, 'Grooming'),
(7, 'Imaging'),
(8, 'Nutrition'),
(9, 'Travel Documentation'),
(10, 'Annual Physical'),
(11, 'Physcial Therapy'),
(12, 'Vaccinations'),
(13, 'Laboratory'),
(14, 'Diagnostic'),
(15, 'Anesthesia');
/*!40000 ALTER TABLE `treatment_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `diagnosis`
--

LOCK TABLES `diagnosis` WRITE;
/*!40000 ALTER TABLE `diagnosis` DISABLE KEYS */;
INSERT INTO diagnosis
VALUES (1, 1, 1, '2024-01-02 10:00:00', 'Light cough', 'Test result is indicating a light cough; further diagnostic imaging recommended.'),
(2, 2, 17, '2024-04-01 14:00:00', 'Dusty nose', 'Allergic response to dust; hygiene treatments advised!'),
(3, 3, 13, '2024-02-15 11:30:00', 'Solar-powered fatigue', 'May need dietary adjustments and more sun exposure.'),
(4, 4, 24, '2024-01-10 09:45:00', 'Web-shuffling anxiety', 'Behavioral training suggested for relaxation techniques.'),
(5, 5, 2, '2024-03-20 12:30:00', 'Zoomie overload', 'Physical therapy recommended to channel energy safely.'),
(6, 6, 8, '2024-05-10 09:00:00', 'Sneaky tunnel syndrome', 'Behavioral training to curb excessive digging habits.'),
(7, 7, 2, '2024-01-15 13:00:00', 'Treat radar malfunction', 'Diagnostics needed to ensure healthy appetite.'),
(8, 8, 3, '2024-02-01 16:00:00', 'Carrot addiction', 'Nutritional guidance to balance diet required.'),
(9, 9, 18, '2024-01-20 11:30:00', 'Shell anxiety', 'Surgical options may alleviate discomfort related to shell.'),
(10, 10, 20, '2024-03-15 08:00:00', 'Color coordination issues', 'Annual physical recommended for overall health check.'),
(11, 11, 14, '2024-02-20 14:00:00', 'Filter fear', 'Behavioral training to reduce fear of tank equipment needed.'),
(12, 12, 15, '2024-04-25 09:30:00', 'Snack sneaking behavior', 'Dental check-up suggested to ensure oral health.'),
(13, 13, 20, '2024-03-12 15:00:00', 'Keyboard creepiness', 'Behavioral training can help manage this odd habit.'),
(14, 14, 5, '2024-02-28 11:00:00', 'Sock thievery anxiety', 'Behavioral training will help discourage this behavior.'),
(15, 15, 19, '2024-01-05 10:30:00', 'Whisker wariness', 'Grooming session suggested for better comfort and care.');
/*!40000 ALTER TABLE `diagnosis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO appointment
VALUES (1, 1, 1, '2023-12-22 14:00:00', '2024-01-02 08:15:00', 'Confirmed', ''),
(2, 2, 2, '2024-03-25 07:30:00', '2024-04-01 08:00:00', 'Confirmed', ''),
(3, 3, 3, '2024-02-05 08:10:00', '2024-02-15 13:00:00', 'Confirmed', ''),
(4, 4, 4, '2024-01-02 07:30:00', '2024-01-10 08:00:00', 'Confirmed', ''),
(5, 5, 5, '2024-03-12 07:30:00', '2024-03-20 08:00:00', 'Confirmed', ''),
(6, 6, 6, '2024-05-02 07:30:00', '2024-05-10 08:00:00', 'Confirmed', ''),
(7, 7, 7, '2024-01-06 07:30:00', '2024-01-15 08:00:00', 'Confirmed', ''),
(8, 8, 8, '2024-01-22 07:30:00', '2024-02-01 08:00:00', 'Confirmed', ''),
(9, 9, 9, '2024-01-12 07:30:00', '2024-01-20 12:30:00', 'Confirmed', ''),
(10, 10, 10, '2024-03-05 07:30:00', '2024-03-15 08:00:00', 'Confirmed', ''),
(11, 11, 11, '2024-02-03 07:30:00', '2024-02-20 08:00:00', 'Confirmed', ''),
(12, 12, 12, '2024-04-12 07:30:00', '2024-04-25 08:00:00', 'Confirmed', ''),
(13, 13, 13, '2024-03-03 07:30:00', '2024-03-12 08:00:00', 'Confirmed', ''),
(14, 14, 14, '2024-04-05 07:30:00', '2024-04-14 08:00:00', 'Confirmed', ''),
(15, 15, 15, '2024-04-07 07:30:00', '2024-04-14 12:30:00', 'Confirmed', '');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `specialization`
--

LOCK TABLES `specialization` WRITE;
/*!40000 ALTER TABLE `specialization` DISABLE KEYS */;
INSERT INTO specialization
VALUES (1, NULL, 1, 'Dentist'),
(2, 2, 2, 'Dog trainer'),
(3, NULL, 6, 'Groomer'),
(4, NULL, 4, 'General Surgery'),
(5, NULL, 9, 'Administration, travel'),
(6, NULL, NULL, 'Nutrition'),
(7, NULL, 7, 'X-ray Specialist'),
(8, 18, NULL, 'Exotic Birds'),
(9, 9, NULL, 'Betta Expert'),
(10, 23, 2, 'Snake Charmer'),
(11, 22, NULL, 'Parrots'),
(12, NULL, 11, 'Physical Therapist'),
(13, NULL, 15, 'Anesthesiology'),
(14, NULL, 14, 'Rare Diseases'),
(15, NULL, 13, 'Genetic Disorders');
/*!40000 ALTER TABLE `specialization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `specializes_in`
--

LOCK TABLES `specializes_in` WRITE;
/*!40000 ALTER TABLE `specializes_in` DISABLE KEYS */;
INSERT INTO specializes_in
VALUES (1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15);
/*!40000 ALTER TABLE `specializes_in` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `treatment`
--

LOCK TABLES `treatment` WRITE;
/*!40000 ALTER TABLE `treatment` DISABLE KEYS */;
INSERT INTO treatment
VALUES (1, 1, 1, 14, '2024-01-02 08:20:00'),
(2, 2, 2, 14, '2024-04-01 08:20:00'),
(3, 3, 3, 14, '2024-02-15 13:10:00'),
(4, 4, 4, 14, '2024-01-10 08:18:00'),
(5, 5, 5, 14, '2024-03-20 08:21:00'),
(6, 6, 6, 14, '2024-05-10 08:15:00'),
(7, 7, 7, 14, '2024-01-15 08:23:00'),
(8, 8, 8, 14, '2024-02-01 08:22:00'),
(9, 9, 9, 14, '2024-01-20 13:02:00'),
(10, 10, 10, 14, '2024-03-15 08:15:00'),
(11, 11, 11, 14, '2024-02-20 08:14:00'),
(12, 12, 12, 14, '2024-04-25 08:20:00'),
(13, 13, 13, 14, '2024-03-12 08:20:00'),
(14, 14, 14, 14, '2024-04-14 08:30:00'),
(15, 15, 15, 14, '2024-04-14 13:01:00');
/*!40000 ALTER TABLE `treatment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `provided_at`
--

LOCK TABLES `provided_at` WRITE;
/*!40000 ALTER TABLE `provided_at` DISABLE KEYS */;
INSERT INTO provided_at
VALUES (14, 1),
(14, 2),
(14, 3),
(14, 4),
(14, 5),
(14, 6),
(14, 7),
(14, 8),
(14, 9),
(14, 10),
(14, 11),
(14, 12),
(14, 13),
(14, 14),
(14, 15);
/*!40000 ALTER TABLE `provided_at` ENABLE KEYS */;
UNLOCK TABLES;
