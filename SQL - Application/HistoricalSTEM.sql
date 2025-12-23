/*----------
 Title: ASSESSMENT 2: Application with supporting documentation
Module name and code:(BSU COMP 1.4) Databases
Student name: Moldovan Nicolae Dorel
Short description: 
Creating a full (3NF) database to store historical figures and 
bookable events from the file provided (HistoricalSTEM.xlsx) and set of queries.
------------*/

-- Using DROP condition to avoid errors if database with same name already exist
DROP DATABASE IF EXISTS HistoricalSTEM; 
-- --------
-- First STEP create DATABASE 
Create DATABASE HistoricalSTEM;
USE HistoricalSTEM; -- use database

-- STEP 2 - Creating TABLE to store Country of birth 
CREATE TABLE Country (
    CountryID INT AUTO_INCREMENT PRIMARY KEY, -- Adding an unique country identifier (pk)
    CountryName VARCHAR(100) NOT NULL UNIQUE  -- Country name
);

-- Step 3 - creating a field table to store uniquie research fields
CREATE TABLE Field (
    FieldID INT AUTO_INCREMENT PRIMARY KEY,  -- Create an unique field identifier (using as pk)
    FieldName VARCHAR(100) NOT NULL UNIQUE   -- Field name
);

-- Step 4 - creating a scientist table to store the biographical data for histrical figures
CREATE TABLE Scientist (
    ScientistID INT AUTO_INCREMENT PRIMARY KEY, -- Unique scientist identifier
    FullName VARCHAR(200) NOT NULL,              -- Storing Scientist full name
    BirthYear INT,                               -- Year of birth
    DeathYear INT,                               -- Year of death 
    CountryID INT NOT NULL,                      --  Asociating Country of birth for scientist from country table (PK)
    Biography TEXT,                              --  Storing biographical description
    FOREIGN KEY (CountryID) REFERENCES Country(CountryID) -- By creating a foreign key is linking Country table (FK) to associate country of birth 
);

-- Step 5 - creating a scientist field using junction table for many: many relationship between scientist and field
CREATE TABLE ScientistField (
    ScientistID INT NOT NULL,                    -- Unique Scientist reference pk
    FieldID INT NOT NULL,                        -- Unique Field reference pk
    PRIMARY KEY (ScientistID, FieldID),
    FOREIGN KEY (ScientistID) REFERENCES Scientist(ScientistID), -- linking Scientists table  
    FOREIGN KEY (FieldID) REFERENCES Field(FieldID) -- linking Field table 
);

-- Step 6 -- Create Speaker table to store speakers for events
CREATE TABLE Speaker (
    SpeakerID INT AUTO_INCREMENT PRIMARY KEY,   -- using peaker identifier to create a pk for junction
    FullName VARCHAR(150) NOT NULL,              -- Speaker name
    Expertise VARCHAR(200)                       -- Speaker expertise domain
);

-- Step 7 -- Creating a room type table to store allowed room types
CREATE TABLE RoomType (
    RoomTypeID INT AUTO_INCREMENT PRIMARY KEY,  -- Room type identifier pk
    TypeName VARCHAR(50) NOT NULL UNIQUE         -- here will be >> Lecture Room and Event Room
);

-- Step 8 - here will create Room TABLE used for events
CREATE TABLE Room (
    RoomID INT AUTO_INCREMENT PRIMARY KEY,      -- Unique room identifier pk
    RoomName VARCHAR(100) NOT NULL,              -- here will store name of the room
    Capacity INT NOT NULL,                       -- here will be room capacity for the event
    RoomTypeID INT NOT NULL,                     -- these is room type reference from pk room type table 
    FOREIGN KEY (RoomTypeID) REFERENCES RoomType(RoomTypeID) -- linking room type unique pk id to room to asociate the type of room (Lecture Room or Event Room)
);

-- Step 9 - will create an Event TABLE which will store events of lectures
CREATE TABLE Event (
    EventID INT AUTO_INCREMENT PRIMARY KEY,     -- Unique Event identifier pk
    EventTitle VARCHAR(200) NOT NULL,            -- Tirle of the Event
    EventDate DATE NOT NULL,                     -- Event date
    RequiresTicket BOOLEAN NOT NULL              -- If event will req ticket ( using bolean true/false)
);

-- Step 10 - Creating a Scients Event TABLE to link events with historical figures
CREATE TABLE EventScientist (
    EventID INT NOT NULL,                        -- add unique Event reference id
    ScientistID INT NOT NULL,                    -- adding an unique  Scientist reference id 
    PRIMARY KEY (EventID, ScientistID), -- using above as pk
    FOREIGN KEY (EventID) REFERENCES Event(EventID), -- using fk to link unique event id  with event 
    FOREIGN KEY (ScientistID) REFERENCES Scientist(ScientistID) -- using fk to link unique Scientist ID  with Scientist 
);

-- Step 11 -Create a event speaker table to link events with seakers
CREATE TABLE EventSpeaker (
    EventID INT NOT NULL,                        -- event reference unique ID
    SpeakerID INT NOT NULL,                      -- speaker reference unique ID
    PRIMARY KEY (EventID, SpeakerID), -- make them PK
    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (SpeakerID) REFERENCES Speaker(SpeakerID)
);

-- Step 12 - Make Event Room TABLE to link events with rooms using above aproache
CREATE TABLE EventRoom (
    EventID INT NOT NULL,                        -- this is event reference
    RoomID INT NOT NULL,                         --  this is room reference
    PRIMARY KEY (EventID, RoomID), -- make them PK
    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
);

-- At step 13 will create a Tiket Table to store tiket info about the event
CREATE TABLE Ticket (
    TicketID INT AUTO_INCREMENT PRIMARY KEY,    --  Unique Ticket id
    EventID INT NOT NULL,                        -- Event ref id
    Price DECIMAL(6,2) NOT NULL,                 -- price of the Tiket ( 6 - total no of digits , 2 - no of digits after decimal point )
    FOREIGN KEY (EventID) REFERENCES Event(EventID) -- linking Event table with tiket
);


-- INSERT DATA FROM PROVIDED EXCEL DOCUMENT HistoricalSTEM.xlsx

-- Scientists Country of Birth 
INSERT INTO Country (CountryName) VALUES
('Britain'),('Egypt'),('France'),('Germany'),('Italy'),('Japan'),('Poland'),('Russia'),('Serbia'),('Sweden'),('USA'),('Iran');

-- Inserting field domain names
INSERT INTO Field (FieldName) VALUES
('Mathematics'),('Computing'),('Biology'),('Physics'),('Chemistry'),('Astronomy'),('Engineering'),('Medicine');


-- Insert Scientists details
INSERT INTO Scientist (FullName, BirthYear, DeathYear, CountryID, Biography) VALUES
('Augusta Ada King (Lovelace)', 1815, 1852, 1, 'Augusta Ada King, Countess of Lovelace, was a British mathematician and computer scientist accredited with the first published computer algorithm. She also suggested that it would be possible for Computers to do more than simple calculations,perhaps even write music.'),
('Mary Cartwright', 1900, 1998, 1, 'In 1936 Mary Cartwrigt became direct of studies in Mathematics at GgirtonCollege, Cambridge. Working with Littlewood, and found solutions to problems differential equations that emerged when modelling radio and RADAR signals.These observations would later contribute to Chaos Theory.She was the first woman: to receive the Sylvester Medal, to serve on the Council of the Royal Society, to be President of the Mathematical Association, and to be President of the London Mathematical Society.'),
('Rosalind Franklin', 1920, 1958, 1, 'Rosalind Franklin graduated from the University of Cambridge in 1492, with a degree in Natural Sciences. In 1942 she worked for The British Coal Utilisation Research Association (BCURA) where she discovered the link between the molecular structure of various types of coal and their physical properties, thus improving selection process for types of coal (i.e. for fuel and gas masks).She was later awarded a PhD from Cambridge for this work. Her work on coal included the refining of X-ray crystallography techniques that she later applied to DNA, identifying 2 types of DNA and noting the helix like structure of one of them in 1951, 2 years before Watson and Crick started work on their Double Helix Model.'),
('Hertha Ayrton', 1854, 1923, 1, 'In 1899 Hertha Ayrton became the first woman to present her own paper in front of the Institution of Electrical Engineers (IEE) onthe interaction of oxygen and carbon rods in arc lighting, shortly after becoming the first female member of the IEE.In 1901 the Royal Society refused to let her read her follow up paper ''The Mechanism of the Electric Arc'', instead being presented by John Perry. Similarly, in Cambridge she passed the Mathematical Tripos exambut was not allowed to be awarded a degree, as shewas a woman.'),
('Dorothy Hodgkin', 1910, 1994, 1, 'Dorothy Hodgkin was the third woman to win a Noble prize in Chemistry (previous two being Maria Skłodowska-Curie in 1911 and Irène Joliot-Curie in 1935) for her determinations by X-ray techniques of the structures of important biochemical substances. She confirmed the structure of penicillin and discovered the structures of Vitamin B12 and Insulin. She was aFellow of the Royal Society and President of the International Union of Crystallography.'),
('Hypatia Alexandria', 360, 415, 2, 'Hypatia is the earliest female mathematician whose life is reasonably well documented. She was born between 350 and 370 AD and lived her life in Hellenised Egypt. She was regarded as the leading mathematician and astronomer in the known world during her lifetime, and taught many of the leading philosophers and mathematicians in the Greek Empire. She continued her father''s work in preserving older Greek science texts and updating many of them by correcting mathematical models. She is also the last attested member of the Alexandrian Museum. Her commentaries on Greek scientific works would be used by Scientists, including Ibn Sina, Al-Kindi, Al-Farabi, and Abu al-Wafa Buzjani during the Abbasid Empire.'),
('Émilie du Châtelet', 1706, 1749, 3, 'Known as much for her Philosophy as for her science, Émilie du Châtelet was one of the key figures in theFrench Enlightenment. Widely known for her translation into French of Isaac Newton''s Principia (still used as the standard French translation and seen by many as the completion of the scientific revolution), her commentary on the work included notion of conservation of energy derived from the principles of mechanics Newton set forth. She advocated that energy was distinct from momentum and established the basis for Kinetic Energy, which was later formalised by Leonhard Euler and Joseph-Louis Lagrange. In other work she predicted infrared rational and the nature of light.'),
('Marie-Sophie Germain', 1776, 1831, 3, 'Marie-Sophie was a French Mathematician. She began a correspondence with Adrien-Marie Legendre under the pseudonym male M Le Blanc, fearful of the attitude to society to female scientists. Legendre was impressed with Marie-Sophie work and requested a meeting, in which she relieved herself as a woman. Legendre became her mentor, later citing her work on Number Theoryas "very ingenious".She later corresponded with Carl Friedrich Gauss, again under a male pseudonym. After finding out her true identity, Gauss wrote about Marie-Sophie that she was of noble courage, extraordinary talent and superior genius, recommending her for an honorary degree for her work. Marie-Sophie made significant contributions to number theory, Fermat last theorem and elasticity theory.'),
('Irène Joliot-Curie', 1897, 1956, 3, 'Irène Joliot-Curie, daughter of Marie Curie, won the Noble Prize in Chemistry for the discovery of artificial radioactivity.Alongside her husband, she identified the positron and neutron, discovered an the accurate weight of the neutron, and pioneered the work into nuclear fission. She worked on France first nuclear reactor.'),
('Yvonne Choquet-Bruhat', 1923, NULL, 3, 'Yvonne Choquet-Bruhat was a French mathematician and physicist. She worked with Albert Einstein and proved the local existence and uniqueness of the vacuum Einstein equations, which began the field of study in dynamics in General Relativity. She showed that there were solutions to the Yang-Mills, Higgs, and Spinor Field Equations in 3+1 Dimensions, and pioneered the work on supergravity which is integral to 11 Dimensional models of the universe.'),
('Emmy Noether', 1882, 1935, 4, 'Described as ''the most significant creative mathematical genius thus far produced'' by Albert Einstein. Emmy Noether was a mathematician whose work showing how the laws of conservation were derived from the laws of symmetry solved a problem withEinstein’s maths in the theory of relativity. She created the theoretical groundwork for the Standard Model of Particle Physics. Born 1882 in Germany, Noether died in 1935 aged 53.'),
('Ida Noddack', 1896, 1978, 4, 'Nominated 3 times for a Nobel prize in Chemistry (1933, 1935, and 1937) for the discovery of rhenium and masurium, Ida Noddack was a German physicist and Chemist. Her work investigating and refutingEnrico Fermi chemical proofs in 1934, instead stating that the breakdown of elements into non-neighbouring elements. While her work was dismissed at the time, work by Irène Joliot-Curie, Frédéric Joliot-Curie and Pavle Savić, and later byOtto Hahn and Fritz Strassmann, showed her hypothesis to be correct, leading to the discovery of nuclear fission.'),
('Maria Goeppert Mayer', 1906, 1972, 4, 'Maria Goeppert Mayer was a German theoretical physicist that worked on the Manhattan Project with Edward Teller. Her doctoral work looked at the possibility of two-photon absorption by atoms, the standard unit of which is now named after her. She was awarded a Noble Prize in Physics for her model on the structure of nuclear shells, a prize she shared with Johannes Hans Daniel Jensen and Eugene Wigner.'),
('Maria Gaetana Agnesi', 1718, 1799, 5, 'Maria Agnesi was the first woman to publish an original mathematics book in her own name, others having previously done commentaries correcting previous work, and the first woman appoints as a mathematics professor at a university in 1750, a role she was given by Pope Benedict XIV.Her book Analytical Institutions for the Use of Italian Youth was regarded as the best introduction to Euler, covering both differential and integral calculus.'),
('Fumiko Yonezawa', 1938, 2019, 6, 'Fumiko Yonezawa was a Japanese theoretical physicist. She created computer visualisation of the amorphous structures of semiconductors and liquid metals. In 1996 she became the first female President of the Physics Society of Japan, and was awarded the Saruhasi Prize and a L Oréal-UNESCO Award for Women in Science.'),
('Marie Skłodowska Curie', 1867, 1934, 7, 'Marie Curie was the first woman to win a Noble Prize (1903), and one of only 4 people to win two Noble prizes. Born In Poland, Marie moved to Paris for an undergraduate degree inphysics, chemistry, and mathematics, later doing a PhD. Marie established the foundation for our current Theory of Radioactivity. She discovered two new elements (Radium and Polonium) and pioneered work into radiotheopy for cancer. She was overlooked by the Royal Swedish Academy of Sciences for the Nobel Prize in Physics, initially naming only her husband Pierre Curie and fellow physicist Henri Becquerel. Magnus Goesta Mittag-Leffler, a committee member, notified Pierre of Maire not being on the nomination paper. Pierre complained to the commiette and had Marie added to the nomination papers.'),
('Julia Lermontova', 1846, 1919, 8, 'Julia Lermontova was a Russian chemist. She is known as the first Russian female doctor in chemistry, and the third woman to have been given a doctorate in Europe. She studied at the Universities of Heidelberg and Berlin before she received her doctorate by the University of Göttingen in 1874. She was inducted to the Russian Chemical Society in 1875. Her research included work on2-methyl-2-butenoic acid, she was the first woman to work in the field of oil research where she developed a device for the continuous distillation of petroleum, she worked on a new method of synthesizing hydrocarbons later used in the production of motor fuels.This process is now known as theButlerov–Eltekov–Lermontova''s reaction. When Eltekov presented the work at the 1878 coference of te Russiann Cheical Society, Butlerov made the attendees aware of Julia s work on the project.'),
('Mileva Marić', 1875, 1948, 9, 'Mileva Marić Einstein was a Serbian Physicist, mathematician, and first wife of Albert Einstein.She attended Zurich Polytechnic alongside her future husband, but was denied her diploma. She is currently the subject on on-going debate on how much she worked with Einstein during 1905, a year sometimes refered to as Einstein s Miracle year, and how much she supported his work during their marriage. In letters between them, Albert refered to our theory of relative motion on several occasions and there are several reports of her correcting his papers before being submitted for publication.'),
('Sophia Brahe', 1559, 1643, 10, 'Sophia Brahe, 1559 - 1643, was a Danish noble woman and horticulturalist with knowledge of astronomy, chemistry, and medicine. She assisted her brother Tycho Brahe with his astronomical observations. The work that Sophia aided her brother in is now seen as the basis of modern orbit predictions of the planets and solar system.Tycho and Sophia collected the most accurate measurements to date (prior to the telescope invention) of the positions of the planets with respect to time. The siblings observedSN 1572, Tycho s Supernova, leading many to realise that the earth was not the centre of the universe. Her work was funded by Frederick The Great of Prussia, and data passed onto Johannes Kepler and lay the groundwork of Isaac Newton.'),
('Maria Christina Bruhn', 1732 , 1808, 10, 'In 1773 Maria Christina Bruhn entered a competition, commissioned by the Swedish Army and King Gustav III, into the creation of moister- and fire-proof storage canisters for artillery shells. During the 1774 testing, all prototypes were rejected as non-suitable. Maria reported her work to the Royal Swedish Academy of Sciences(KVA) and applied to various types of cardboard. She continued testing canisters with the Swedish Cadet Force until 1780. In 1783 she was informed that her work had been claimed by a Major Wagenfelt, who had attended the 1774 test. Supported by Captain Adolf Fredrik Lindfeldt, the KVA, and the Swedish Kings Council, Bruhn petitioned the Swedish College of War and in 1786 they awarded her the prize and recognition for inventing safe canisters.'),
('Grace Hopper', 1906, 1992, 11, 'Grace Hopper was an American computer scientist and United States Navy rear admiral. One of the first programmers of the Harvard Mark I computer, she was a pioneer of computer programming who invented one of the first linkers. She popularized the idea of machine-independent programming languages, which led to the development of COBOL, an early high-level programming language based on her idea that code could be written in English words. Prior to joining the Navy, Hopper earned a Ph.D. in mathematics from Yale University and was a professor of mathematics at Vassar College.Hopper was awarded 40 honorary degrees. She is often accredited with the popularising of the term "debugging" in regards to computers, and has a Arleigh Burke-class guided-missile destroyer named after her.'),
('Stephanie Kwolek', 1923, 2014, 11, 'Stephanie Kwolek worked for the DuPont company between 1946 and 1986, where she discovered the first synthetic fibre of exceptional strength and stiffness named poly-paraphenylene terephthalamide, more commonly known as Kevlar. She became the first woman to win the Lavoisier Medal,she was also awarded the Chemical Pioneer Award from the American Institute of Chemists, and an Award for Creative Invention from the American Chemical Society.'),
('Katherine Johnson', 1918, 2020, 11, 'Katherine Johnson is an American mathematician whose calculations of orbital mechanics as a NASA employee were critical to the success of the first and subsequent U.S. crewed spaceflights. She was involved in the Mercury project,America''s manned space flight program, and the rendezvous paths for the Apollo Lunar Module and command module for the moon landings.She was one of only three black students to integrate West Virginia’s graduate schools.She worked for NASA from 1953 – 1986. Katerine was later awarded 6 honorary doctorates for her work on the mathematics of space flight.'),
('Mary Jackson', 1921, 1944, 11, 'Mary Jackson was an American mathematician and aerospace engineer at the National Advisory Committee for Aeronautics, which in 1958 was succeeded by the National Aeronautics and Space Administration (NASA).Jackson worked as an engineer in several NASA divisions: the Compressibility Research Division, Full-Scale Research Division, High-Speed Aerodynamics Division, and the Subsonic-Transonic Aerodynamics Division. She is a named author on 12 technical papers for NACA and NASA. Her work on theaerodynamics of aircraft atsupersonic speeds improved the performance of US planes and assisted in the design of the US spacecraft.'),
('Sofya Kovalevskaya ', 1850, 1891, 8, 'Sofya was the first woman to gain a modern Doctorate, with her dissertation covering partial differential equations, the dynamics of Saturn''s rings, and on elliptic integrals.She provided the full results forlocal existence and uniqueness for analytic partial differential equations associated with Cauchy initial value problems, now known as the Cauchy–Kovalevskaya theorem, after a special case was shown by Augustin Cauchy 30 years before. In 1889 Sofya was appointed as a full Possessor, the first woman to be appointed to such a position.'),
('Maryam Mirzakhani', 1977, 2017, 12, 'In 2014, Maryam Mirzakhani became the first woman and first Iranian to win the Fields Medal, an award given to the top 2 - 4 mathematicians under 40 worldwide. The committee cited her work on the dynamics and geometry of Riemann surfaces and their moduli spaces. She was also the first Iranian woman to receive a gold medal in the International Mathematical Olympiad, getting a second gold medal in the following year. Her PhD work on Geodesics solved an open problem in The Theory of Relativity.');

-- Link Scientists to field Junction table >> because Scientists can contrubbute to many fields ( Mapping ) 
-- First numbers fom comma 1 to 26 representing scientist list , second no representing the field
INSERT INTO ScientistField VALUES
(1,1),(1,2), -- Math and Comp
(2,1), -- Math
(3,3),(3,4), -- Biology and Physic
(4,7),(4,1),(4,4), -- Engineering,  Math and Physic
(5,3),(5,5), -- Biology and Chemistry 
(6,1),(6,6), -- Math and Astronomy
(7,1),(7,4), -- Math and Physic
(8,1),(8,4), -- Math and Physic
(9,5),(9,4), -- Chemistry and Phisic
(10,1),(10,4), -- Math and Physic
(11,1),(11,4), -- Math and Physic
(12,5),(12,4), -- Chemistry and Physic
(13,4), -- Physic
(14,1), -- Math
(15,4),(15,2), -- Physic and Comp
(16,4),(16,5), -- Physic and Chemistry
(17,5), -- Chemistry
(18,1),(18,4), -- Math and Physic
(19,6),(19,5),(19,8), -- Astronomy, Chemistry and Medicine
(20,5), -- Chemistry
(21,2), -- Computing
(22,5), -- Chemistry
(23,1), -- Math
(24,1), -- Math
(25,1), -- Math
(26,1); -- Math

-- Insert data to EVENT to fulfil the requirement

INSERT INTO Speaker (FullName, Expertise) VALUES
('Dr Alexa Blake', 'History of Computing');

-- Inserting type of rooms
INSERT INTO RoomType (TypeName) VALUES
('Lecture Room'),
('Event Room');

-- Inserting values  for lecture room
INSERT INTO Room (RoomName, Capacity, RoomTypeID) VALUES
('LR101', 120, 1);

-- Create event with req tiket
INSERT INTO Event (EventTitle, EventDate, RequiresTicket) VALUES
('The Life and Legacy of Marie Curie', '2026-02-10', TRUE);

INSERT INTO EventScientist VALUES (1,16); -- EVENT 1 - NO 16 REPRESENTING MARIE CURIE Scientist
INSERT INTO EventSpeaker VALUES (1,1); -- associating a speaker to the event id
INSERT INTO EventRoom VALUES (1,1); -- associating a room ( room no 1 ) 
INSERT INTO Ticket (EventID, Price) VALUES (1, 12.00); -- event id and price of the tiket (£12.00)

/*---------------
ASSESSMENT QUERIES
-----------------*/

-- 1.	List all historical figures that were born in France (1 mark)
SELECT s.FullName -- specify columm source
FROM Scientist s -- "s" is table alias
JOIN Country c ON s.CountryID = c.CountryID -- join tables
WHERE c.CountryName = 'France'; -- searching for specific Country

-- 2.	List all historical figures that contributed to Computing (1 mark)
SELECT DISTINCT s.FullName
FROM Scientist s -- "s" is table alias
JOIN ScientistField sf ON s.ScientistID = sf.ScientistID -- join tables
JOIN Field f ON sf.FieldID = f.FieldID -- join tables
WHERE f.FieldName = 'Computing'; -- searching for specific field

-- 3.	List all historical figures that contributed to more than 1 field (1 mark)
SELECT FullName FROM Scientist s -- selecting name from scientists
JOIN ScientistField sf ON s.ScientistID=sf.ScientistID -- join tables >> scientist with field 
GROUP BY FullName -- group names
HAVING COUNT(*)>1; -- list more then 1 >1 formula to see scientist who contrubute >1 field

-- 4.	Mary Jackson’s death is incorrectly listed. Update this date to 2005 (1 mark)
-- Selecting the Scientist
SELECT ScientistID
FROM Scientist
WHERE FullName = 'Mary Jackson';

-- Updating death year
UPDATE Scientist
SET DeathYear = 2005
WHERE ScientistID = 24;

-- Displaying updated Table 
SELECT ScientistID, FullName, BirthYear, DeathYear
FROM Scientist
WHERE ScientistID = 24;

-- 5.	List all historical figures who died before they were 40 (1 mark)
SELECT FullName -- selecting the Name
FROM Scientist -- from scientist TABLE
WHERE DeathYear IS NOT NULL -- Where death year is not null
AND (DeathYear - BirthYear) < 40; -- from birth to death year < 40

-- 6.	Which countries have the most historical figures listed (1 mark) ==> Britain with five scientists
SELECT c.CountryName, COUNT(s.ScientistID) AS ScientistCount -- selecting country name and scientist unique ID to count
FROM Country c -- from country table
JOIN Scientist s ON c.CountryID = s.CountryID -- Joining tables scientist with country
GROUP BY c.CountryName -- grouping country name
ORDER BY ScientistCount DESC; -- counting countries descening

-- 7.	Are any historical figures still alive? If so who (1 mark)
SELECT FullName, BirthYear, DeathYear -- selecting name , birth and death year for displayng acuracy
FROM Scientist -- from Scientist TABLE
WHERE DeathYear IS NULL; -- where death is NULL 

-- 8.	Which historical figures worked for NASA (1 mark)
SELECT FullName,Biography
FROM Scientist
WHERE Biography LIKE '%NASA%'; -- using '%NASA%' to search trough biography

-- 9.	Which historical figures worked with Einstein? (2 marks)
SELECT FullName,Biography FROM Scientist -- Selecting full name and Bio description from Scientist TABLE
WHERE Biography LIKE '%Einstein%' -- Searching for key word '%Einstein%
AND FullName<>'Albert Einstein'; -- where full name 'Albert Einstein' appear

-- 10.	Which countries have the most fields of research contributions (2 marks) >> Britain = 6 fields
SELECT CountryName,COUNT(DISTINCT FieldID) AS Fields -- selecting and displayng  Fields contributions
FROM Scientist s -- from scientist table
JOIN Country c ON s.CountryID=c.CountryID -- joining country 
JOIN ScientistField sf ON s.ScientistID=sf.ScientistID -- join scientist field table with scientist id
GROUP BY CountryName; -- grouping by Country names

-- 11.	Add an event for at least 1 scientist fulfilling the requirements listed in the normalisation section (3 marks)
-- STEP 1 - Creating an event and state that tiket is required
INSERT INTO Event (EventTitle, EventDate, RequiresTicket)
VALUES ('The Life of Ada Lovelace', '2025-06-21', TRUE);

-- STEP 2 - Link the event to scientist ( in these case Ada Lovelace ) 
INSERT INTO EventScientist (EventID, ScientistID)
VALUES (
    (SELECT EventID FROM Event WHERE EventTitle = 'The Life of Ada Lovelace'),
    (SELECT ScientistID FROM Scientist WHERE FullName = 'Augusta Ada King (Lovelace)')
);

-- STEP 3 - Is to Link the event to a speaker
INSERT INTO EventSpeaker (EventID, SpeakerID)
VALUES (
    (SELECT EventID FROM Event WHERE EventTitle = 'The Life of Ada Lovelace'),
    1
);

-- STEP 4 - LINK the event to a Room
INSERT INTO EventRoom (EventID, RoomID)
VALUES (
    (SELECT EventID FROM Event WHERE EventTitle = 'The Life of Ada Lovelace'),
    1
);

-- STEP 5 - Create ticket info for the event
INSERT INTO Ticket (EventID, Price)
VALUES (
    (SELECT EventID FROM Event WHERE EventTitle = 'The Life of Ada Lovelace'),
    15.00
);

-- Additional STEP to display the event
SELECT EventTitle, EventDate,Price
FROM Event e
JOIN Ticket t ON e.EventID = t.EventID
WHERE e.EventTitle = 'The Life of Ada Lovelace';

-- 12.	Amend (one of) the event(s) you created by changing the date (1 mark)
UPDATE Event
SET EventDate = '2026-07-22'
WHERE EventID = 2
AND EventTitle = 'The Life of Ada Lovelace';
  
  -- Display updated event
SELECT EventID, EventTitle, EventDate
FROM Event
WHERE EventTitle = 'The Life of Ada Lovelace';

-- 13.	Add a new scientist to the database. They need to meet the criteria of the existing scientists in the database (3 marks + 1 bonus for obscurity of scientist)
-- STEP 1: Ensure the country exists
INSERT IGNORE INTO Country (CountryName)
VALUES ('Britain');

-- STEP 2 - Insert the new obscure scientist
INSERT INTO Scientist (FullName, BirthYear, DeathYear, CountryID, Biography)
VALUES (
    'Cecilia Payne-Gaposchkin',1900,1979,
    (SELECT CountryID FROM Country WHERE CountryName = 'Britain'),
    'British-born American astronomer and astrophysicist. Her work on the cosmic makeup of the universe and the nature of variable stars was foundational to modern astrophysics.'
    );
    
-- STEP 3: Link scientist to field (Astronomy)  
INSERT INTO ScientistField (ScientistID, FieldID)
VALUES (
    (SELECT ScientistID FROM Scientist WHERE FullName = 'Cecilia Payne-Gaposchkin'),
    (SELECT FieldID FROM Field WHERE FieldName = 'Astronomy')
);  

-- Step 4 - Displayng the new obscure Scientist
SELECT 
    s.ScientistID,
    s.FullName,
    s.BirthYear,
    s.DeathYear,
    c.CountryName,
    s.Biography
FROM Scientist s
JOIN Country c ON s.CountryID = c.CountryID
WHERE s.FullName = 'Cecilia Payne-Gaposchkin';































