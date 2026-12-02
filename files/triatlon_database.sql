BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS Athlete_Clubs(
athlete_id INT,
club_id INT,
join_date DATE,
PRIMARY KEY (athlete_id, club_id),
FOREIGN KEY (athlete_id) REFERENCES Athletes (athlete_id),
FOREIGN KEY (club_id) REFERENCES Clubs (club_id)
);
CREATE TABLE IF NOT EXISTS Athletes (
    athlete_id INT PRIMARY KEY,
    coach_id INT, 
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    country TEXT NOT NULL,
    gender TEXT,
    birth_date DATE NOT NULL,
    FOREIGN KEY (coach_id) REFERENCES Coaches(coach_id)
);
CREATE TABLE IF NOT EXISTS Categories(
category_id INT PRIMARY KEY,
category_name TEXT NOT NULL,
min_age INT,
max_age INT,
gender TEXT
);
CREATE TABLE IF NOT EXISTS Clubs (
    club_id INT PRIMARY KEY,
    club_name TEXT NOT NULL,
    city TEXT
);
CREATE TABLE IF NOT EXISTS Coaches (
    coach_id INT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    specialization TEXT,  -- 'Swim', 'Bike', 'Run', 'General'
    experience_years INT
);
CREATE TABLE IF NOT EXISTS Event_Sponsors(
event_id INT,
sponsor_id INT,
contribution_amount NUMERIC, 
PRIMARY KEY (event_id, sponsor_id),
FOREIGN KEY (event_id) REFERENCES Events (event_id),
FOREIGN KEY (sponsor_id) REFERENCES Sponsors (sponsor_id)
);
CREATE TABLE IF NOT EXISTS Event_Staff(
event_id INT,
staff_id INT,
PRIMARY KEY (event_id, staff_id),
FOREIGN KEY (event_id) REFERENCES Events (event_id),
FOREIGN KEY (staff_id) REFERENCES Staff (staff_id)
);
CREATE TABLE IF NOT EXISTS Events(
event_id INT PRIMARY KEY,
venue_id INT,
event_name TEXT,
event_date DATE NOT NULL,
total_distance_type TEXT,
FOREIGN KEY (venue_id) REFERENCES Venues (venue_id)
);
CREATE TABLE IF NOT EXISTS Penalties(
penalty_id INT PRIMARY KEY,
registration_id INT,
violation_type TEXT, 
penalty_time INT,
FOREIGN KEY (registration_id) REFERENCES Registrations (registration_id)
);
CREATE TABLE IF NOT EXISTS Registrations(
registration_id INT PRIMARY KEY,
athlete_id INT NOT NULL,
event_id INT NOT NULL, 
category_id INT NOT NULL,
bib_number INT UNIQUE,
status TEXT DEFAULT 'Registered',
FOREIGN KEY (athlete_id) REFERENCES Athletes (athlete_id),
FOREIGN KEY (event_id) REFERENCES Events (event_id),
FOREIGN KEY (category_id) REFERENCES Categories (category_id)
);
CREATE TABLE IF NOT EXISTS Results(
registration_id INT PRIMARY KEY,
swim_time_sec INT,
t1_time_sec INT, 
bike_time_sec INT,
t2_time_sec INT,
run_time_sec INT,
FOREIGN KEY (registration_id) REFERENCES Registrations (registration_id)
);
CREATE TABLE IF NOT EXISTS Sponsors(
sponsor_id INT PRIMARY KEY,
company_name TEXT NOT NULL,
industry TEXT
);
CREATE TABLE IF NOT EXISTS Staff(
staff_id INT PRIMARY KEY,
first_name TEXT,
last_name TEXT, 
staff_role TEXT
);
CREATE TABLE IF NOT EXISTS Venues(
venue_id INT PRIMARY KEY,
venue_name TEXT NOT NULL,
address TEXT,
water_type TEXT
);
INSERT INTO "Athlete_Clubs" ("athlete_id","club_id","join_date") VALUES (1001,101,'2015-01-01'),
 (1005,102,'2018-03-12'),
 (1006,105,'2020-05-20'),
 (1011,105,'2021-02-10'),
 (1017,105,'2022-04-15'),
 (1021,105,'2023-01-10'),
 (1004,110,'2017-11-15');
INSERT INTO "Athletes" ("athlete_id","coach_id","first_name","last_name","country","gender","birth_date") VALUES (1001,50,'Jan','Frodeno','Germany','Male','1981-08-18'),
 (1003,55,'Daniela','Ryf','Switzerland','Female','1987-05-29'),
 (1006,65,'Mikhail','Volkov','Kazakhstan','Male','1985-12-10'),
 (1008,55,'Anne','Haug','Germany','Female','1983-01-20'),
 (1011,70,'Bauyrzhan','Saparov','Kazakhstan','Male','1982-03-14'),
 (1012,60,'Patrick','Lange','Germany','Male','1986-08-25'),
 (1002,70,'Kristian','Blummenfelt','Norway','Male','1994-02-14'),
 (1004,60,'Lucy','Charles-Barclay','UK','Female','1993-08-30'),
 (1005,50,'Gustav','Iden','Norway','Male','1996-05-01'),
 (1009,60,'Lionel','Sanders','Canada','Male','1991-02-22'),
 (1013,65,'Laura','Philipp','Germany','Female','1995-04-23'),
 (1015,55,'Kat','Matthews','UK','Female','1991-03-13'),
 (1017,70,'Aigul','Muratova','Kazakhstan','Female','1990-05-05'),
 (1019,55,'Taylor','Knibb','USA','Female','1998-02-14'),
 (1007,70,'Sam','Laidlow','France','Male','2001-12-23'),
 (1014,50,'Magnus','Ditlev','Denmark','Male','2000-10-31'),
 (1016,60,'Joe','Skipper','UK','Male','1988-03-25'),
 (1018,50,'Cameron','Wurf','Australia','Male','1983-08-03'),
 (1020,60,'Clement','Mignon','France','Male','2002-01-21'),
 (1021,65,'Assel','Saparova','Kazakhstan','Female','2003-11-15');
INSERT INTO "Categories" ("category_id","category_name","min_age","max_age","gender") VALUES (1,'M_Adult',18,29,'Male'),
 (2,'M_Masters_1',30,39,'Male'),
 (3,'M_Masters_2',40,49,'Male'),
 (4,'M_Senior',50,99,'Male'),
 (5,'F_Adult',18,29,'Female'),
 (6,'F_Masters_1',30,39,'Female'),
 (7,'F_Masters_2',40,49,'Female'),
 (8,'F_Senior',50,99,'Female');
INSERT INTO "Clubs" ("club_id","club_name","city") VALUES (101,'Trivium Hamburg','Hamburg'),
 (102,'Boulder Tri Club','Boulder'),
 (105,'Almaty Multisport','Almaty'),
 (110,'London Fields Tri','London'),
 (115,'Nice Matin Tri','Nice');
INSERT INTO "Coaches" ("coach_id","first_name","last_name","specialization","experience_years") VALUES (50,'Dan','Lorang','Performance',15),
 (55,'Brett','Sutton','Olympic',30),
 (60,'Matt','Dixon','Endurance',18),
 (65,'Elena','Belova','Swimming',10),
 (70,'Mark','Allen','Ironman Legend',25);
INSERT INTO "Event_Sponsors" ("event_id","sponsor_id","contribution_amount") VALUES (301,410,1500000),
 (310,405,900000),
 (305,415,600000),
 (320,420,1300000),
 (301,401,2500000);
INSERT INTO "Event_Staff" ("event_id","staff_id") VALUES (301,901),
 (301,905),
 (310,910),
 (320,915),
 (301,920);
INSERT INTO "Events" ("event_id","venue_id","event_name","event_date","total_distance_type") VALUES (301,201,'Ironman World Championship Kona','2025-10-14','Full'),
 (305,205,'Ironman 70.3 Nice','2025-06-22','Half'),
 (310,210,'Challenge Roth','2025-07-06','Full'),
 (315,215,'Ironman New Zealand','2025-03-01','Full'),
 (320,220,'Ironman 70.3 Astana','2025-07-13','Half');
INSERT INTO "Penalties" ("penalty_id","registration_id","violation_type","penalty_time") VALUES (801,5001,'Drafting',300),
 (802,5008,'Littering',60),
 (803,5007,'Helmet Strap',15),
 (804,5003,'Blocking',300);
INSERT INTO "Registrations" ("registration_id","athlete_id","event_id","category_id","bib_number","status") VALUES (5001,1001,301,3,1,'Finished'),
 (5002,1001,310,3,101,'Finished'),
 (5003,1002,301,2,2,'Finished'),
 (5004,1007,301,1,7,'Finished'),
 (5005,1003,301,6,10,'Finished'),
 (5006,1004,305,6,303,'Finished'),
 (5007,1006,320,3,501,'Finished'),
 (5008,1011,320,3,505,'DQ'),
 (5009,1017,320,6,507,'Finished'),
 (5010,1021,320,5,521,'Finished'),
 (5011,1014,301,1,45,'Finished'),
 (5012,1016,301,2,16,'Finished'),
 (5013,1005,301,2,46,'Finished'),
 (5014,1005,305,2,105,'Finished'),
 (5015,1019,305,5,115,'DNF'),
 (5016,1020,305,1,77,'Finished'),
 (5017,1008,301,6,9,'Finished'),
 (5018,1008,305,6,909,'DNS'),
 (5019,1012,310,2,33,'Registered');
INSERT INTO "Results" ("registration_id","swim_time_sec","t1_time_sec","bike_time_sec","t2_time_sec","run_time_sec") VALUES (5001,2800,90,15000,60,9800),
 (5002,2750,85,14900,55,9700),
 (5003,2700,80,14800,50,9600),
 (5004,2680,78,14750,48,9550),
 (5005,3000,100,16500,70,10800),
 (5006,1450,95,8200,65,5200),
 (5007,1500,120,7800,90,5400),
 (5009,1650,130,8500,100,6000),
 (5010,1580,110,8300,85,5900),
 (5011,3100,120,16000,80,11000),
 (5012,3150,125,15900,85,11200),
 (5013,2900,100,15500,70,10200),
 (5014,1350,90,7900,60,5100),
 (5016,1420,95,8100,65,5300),
 (5017,3050,110,16200,75,10500);
INSERT INTO "Sponsors" ("sponsor_id","company_name","industry") VALUES (401,'RedBull','Beverages'),
 (405,'Canyon','Bicycles'),
 (410,'ROKA','Eyewear'),
 (415,'HOKA','Footwear'),
 (420,'Kaspi.kz','Fintech');
INSERT INTO "Staff" ("staff_id","first_name","last_name","staff_role") VALUES (901,'Jimmy','Riccitello','Head Referee'),
 (905,'Paul','Kaye','Race Announcer'),
 (910,'Diane','Rawlinson','Technical Delegate'),
 (915,'Saken','Umarov','Volunteer Manager'),
 (920,'Mads','Fischer','Anti-Doping Officer');
INSERT INTO "Venues" ("venue_id","venue_name","address","water_type") VALUES (201,'Kailua-Kona Pier','Hawaii, USA','Open Ocean'),
 (205,'Promenade des Anglais','Nice, France','Sea'),
 (210,'Mainz-Donau Canal','Roth, Germany','Canal'),
 (215,'Lake Taupo','New Zealand','Lake'),
 (220,'Sayran Lake','Almaty, Kazakhstan','Lake');
COMMIT;
