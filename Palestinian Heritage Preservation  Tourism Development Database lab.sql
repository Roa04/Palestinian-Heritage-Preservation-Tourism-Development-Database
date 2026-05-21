create database palestinian_heritage ;
use palestinian_heritage;

create table heritage_site
( 
site_id int  auto_increment,
name varchar(20),
type varchar(30),
threat_status varchar(30),
era varchar(30),
location varchar(255),
description text,
constraint pk_site primary key  (site_id), 
constraint unique_site unique (site_id),
constraint check_threat_status CHECK (threat_status IN ('safe', 'endangered', 'destroyed'))
);
/*Heritage_ category (Category_ ID, name, description)*/
create table heritage_category
( 
category_id int  auto_increment,
name varchar(20),
type varchar(30),
description text,
constraint pk_category primary key  (category_id), 
constraint unique_category unique (category_id)
);

create table site_category
( 
sc_id int  auto_increment,
site_id int,
category_id int,
constraint pk_sc primary key  (sc_id), 
constraint unique_sc unique (sc_id),
constraint fk_sitecategory foreign key  (site_id) references heritage_site(site_id) ON DELETE CASCADE,
constraint fk_categorysite foreign key  (category_id) references heritage_category(category_id) ON DELETE CASCADE
);

create table user
( 
user_id int  auto_increment,
name varchar(20)  not null,
role varchar(20),
password varchar (30),
email varchar(30),
phone varchar(10),
created_at timestamp,
constraint pk_user primary key  (user_id), 
constraint unique_user unique (user_id),
constraint check_user CHECK (role IN ('admin', 'curator', 'contributor','Participant'))
 );
 
create table event(
event_id int auto_increment,
title varchar(30) ,
start_time datetime,
end_time datetime,
location varchar(255),
description text,
site_id int,
constraint pk_event primary key (event_id),
constraint fk_site_event foreign key (site_id) references heritage_site(site_id) ON DELETE CASCADE

);

create table organizes
(
o_id int auto_increment,
user_id int,
event_id int,
constraint pk_organize primary key (o_id),
constraint fk_organizer foreign key (user_id) references user(user_id) ON DELETE CASCADE,
constraint fk_organizedevent foreign key (event_id) references event(event_id) ON DELETE CASCADE

);

create table intangible_heratige
(
intangible_heritage_id int auto_increment,
title varchar(30) not null,
heritage_type varchar(20),
description text,
user_id int,
constraint pk_ih primary key (intangible_heritage_id),
constraint fk_user_ih foreign key (user_id) references user(user_id) ON DELETE CASCADE
);

create table preservation_report
(
report_id int auto_increment,
user_id int not null,
site_id int not null,
report_type varchar(30),
description text,
time_stamp timestamp,
constraint pk_report primary key (report_id),
constraint fk_report_user foreign key (user_id) references user(user_id) ON DELETE CASCADE,
constraint fk_report_site foreign key (site_id) references heritage_site(site_id) ON DELETE CASCADE ,
constraint check_report CHECK (report_type IN ('damage', 'maintenance', 'vandalism'))
);

create table tourism_service
(
service_id int auto_increment,
name varchar(30) not null,
type varchar(30),
location varchar(255),
description text,
owner_id int not null,
email varchar(50),
phone varchar(10) not null,
site_id int,
constraint pk_service primary key (service_id),
constraint fk_site_service foreign key (site_id) references heritage_site(site_id) ON DELETE CASCADE
);
-- Insert into heritage_site
INSERT INTO heritage_site (name, type, threat_status, era, location, description)
VALUES  ('Al-Aqsa Mosque', 'Religious', 'endangered', 'Islamic', 'Jerusalem', 'The third holiest site in Islam'),
('Church of Nativity', 'Religious', 'safe', 'Byzantine', 'Bethlehem', 'Birthplace of Jesus Christ'),
('Hisham\'s Palace', 'Archaeological', 'endangered', 'Umayyad', 'Jericho', 'Umayyad desert palace with famous mosaics'),
('Tell es-Sultan', 'Archaeological', 'safe', 'Bronze Age', 'Jericho', 'Ancient city ruins, one of oldest inhabited places'),
('Great Mosque of Gaza', 'Religious', 'destroyed', 'Mamluk', 'Gaza City', 'Historic mosque damaged in conflicts');

-- Insert into heritage_category
INSERT INTO heritage_category (name, type, description)
VALUES ('Islamic Heritage', 'Religious', 'Sites related to Islamic history and culture'),
('Christian Heritage', 'Religious', 'Sites important to Christian history'),
('Archaeological', 'Historical', 'Ancient ruins and archaeological sites'),
('Cultural Landscape', 'Natural', 'Areas combining nature and human interaction'),
('Traditional Craft', 'Intangible', 'Traditional Palestinian crafts and skills');

-- Insert into site_category
INSERT INTO site_category (site_id, category_id)
VALUES (1, 1),(2, 2),(3, 3),(4, 3),(5, 1);

-- Insert into user
INSERT INTO user (name, role, password, email, phone, created_at)
VALUES ('Ahmed', 'admin', 'admin123', 'ahmed@heritage.pal', '0599123456', NOW()),
('Maria', 'curator', 'curator456', 'maria@heritage.pal', '0599234567', NOW()),
('Khalid', 'contributor', 'contrib789', 'khalid@heritage.pal', '0599345678', NOW()),
('Layla', 'Participant', 'parti012', 'layla@heritage.pal', '0599456789', NOW()),
('Yousef', 'admin', 'admin345', 'yousef@heritage.pal', '0599567890', NOW());

-- Insert into event
INSERT INTO event (title, start_time, end_time, location, description, site_id)
VALUES ('Heritage Tour', '2023-11-15 09:00:00', '2023-11-15 17:00:00', 'Jerusalem', 'Guided tour of Old City sites', 1),
('Mosaic Workshop', '2023-12-05 10:00:00', '2023-12-05 14:00:00', 'Jericho', 'Learn traditional mosaic techniques', 3),
('Christmas Celebration', '2023-12-24 18:00:00', '2023-12-25 01:00:00', 'Bethlehem', 'Annual Christmas Eve celebration', 2),
('Archaeology Seminar', '2024-01-20 11:00:00', '2024-01-20 15:00:00', 'Online', 'Latest findings in Palestinian archaeology', 4),
('Restoration Fundraiser', '2024-02-10 19:00:00', '2024-02-10 22:00:00', 'Ramallah', 'Fundraiser for Gaza heritage restoration', 5);

-- Insert into organizes
INSERT INTO organizes (user_id, event_id) VALUES (1, 1),(2, 2),(3, 3),(4, 4),(5, 5);

-- Insert into intangible_heratige
INSERT INTO intangible_heratige (title, heritage_type, description, user_id)
VALUES ('Palestinian Embroidery', 'Craft', 'Traditional tatreez embroidery techniques', 3),
('Dabke Dance', 'Performing Arts', 'Traditional Palestinian folk dance', 2),
('Olive Oil Soap Making', 'Craft', 'Traditional Nablus soap production', 1),
('Zajal Poetry', 'Oral Tradition', 'Traditional improvised Palestinian poetry', 4),
('Palestinian Cuisine', 'Culinary', 'Traditional cooking methods and recipes', 5);

-- Insert into preservation_report
INSERT INTO preservation_report (user_id, site_id, report_type, description, time_stamp)
VALUES (2, 1, 'damage', 'Cracks observed in eastern wall', NOW()),
(3, 3, 'maintenance', 'Completed mosaic cleaning project', NOW()),
(1, 5, 'vandalism', 'Graffiti found on northern wall', NOW()),
(4, 2, 'maintenance', 'Routine roof inspection completed', NOW()),
(5, 4, 'damage', 'Erosion affecting northern section', NOW());

-- Insert into tourism_service
INSERT INTO tourism_service (name, type, location, description, owner_id, email, phone, site_id)
VALUES ('Old City Guides', 'Tour Operator', 'Jerusalem', 'Specialized heritage tours', 1, 'tours@oldcity.pal', '0599111222', 1),
('Bethlehem Nights', 'Hotel', 'Bethlehem', 'Boutique hotel near Nativity Church', 2, 'stay@bethlehem.pal', '0599222333', 2),
('Jericho Tours', 'Tour Operator', 'Jericho', 'Archaeological site tours', 3, 'book@jericho.pal', '0599333444', 3),
('Heritage Crafts', 'Souvenirs', 'Ramallah', 'Traditional handicrafts shop', 4, 'shop@crafts.pal', '0599444555', NULL),
('Gaza Guide', 'Tour Guide', 'Gaza City', 'Specialist in Gaza heritage sites', 5, 'guide@gaza.pal', '0599555666', 5);














