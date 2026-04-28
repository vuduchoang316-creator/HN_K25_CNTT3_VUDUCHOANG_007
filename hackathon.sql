create database kt180;
use kt180;

create table Constructors (
	team_id varchar(5) primary key,
    team_name varchar(100) not null unique,
    engine_suppliier varchar(100) not null,
    base_country varchar(50) not null , 
    budget_cap decimal(15,2) not null check (budget_cap >= 0)
);

create table Drivers (
	drive_id varchar(5) primary key ,
    full_name varchar(100) not null,
    team_id varchar(5) not null,
    nationality varchar(50) not null,
    permanrnt_nunmber int not null unique,
    foreign key (team_id) references Constructors (team_id)
);

create table Races (
	race_id varchar(5) primary key,
    race_name varchar(100) not null unique,
    circuit_name varchar(100) not null ,
    race_date date not null,
    total_laps int not null check(total_laps > 0)
);

create table Results (
	result_id int primary key,
    race_id varchar(5) not null,
    drive_id varchar(5) not null,
    grid_position int not null,
    finish_position int default null,
    points int not null check(points >= 0),
    foreign key (race_id) references Races (race_id),
    foreign key (drive_id)references Drivers (drive_id)
);

-- 2
alter table Results
add constraint unique(race_id,drive_id);

-- 3
insert into Constructors (team_id , team_name ,engine_suppliier, base_country,budget_cap)
values 
('T01', 'Red Bull Racing' , 'Honda RBPT' , 'Austria' , 135000000),
('T02','Mercedes_AMG PETRONAS','Mercedes','Germany',135000000),
('T03','Scuderia Ferrari','Ferrari','Italy',135000000),
('T04','McLaren Formula','Mercedes','UK',135000000),
('T05','Aston Martin Aramo','Mercedes','UK',135000000);

insert into Drivers (drive_id, full_name, team_id ,nationality,permanrnt_nunmber)
values
('D01','Max Verstappen','T01','Netherlands',1),
('D02','Sergio Perez','T01','Mexico',11),
('D03','Lewis Hamilton','T02','UK',44),
('D04','Charles Leclers','T03','Monaco',16),
('D05','Lando Norris','T04','UK',4);

insert into Races (race_id , race_name,circuit_name,race_date,total_laps)
values
('R01','Bahrain Grand Prix','Bahrain Interational Circuit','2025-03-02',57),
('R02','Saudi Arabian GP','Jeddeh Corniche Circuit','2025-03-09',50),
('R03','Australian Grand Prix','Albert Park Circuit','2025-03-23',58),
('R04','Janpanese Grand Prix','Suzuka International Circuit','2025-04-06',53);

insert into Results (result_id, race_id , drive_id , grid_position,finish_position,points)
values
(1,'R01','D01',1,1,25),
(2,'R01','D02',4,2,18),
(3,'R01','D03',9,7,6),
(4,'R02','D01',1,1,25),
(5,'R02','D04',2,3,15),
(6,'R03','D04',2,3,15),
(7,'R03','D01',1,NULL,0);

-- 4 
update Results 
set points = 26
where result_id = 1;

-- 5
update Constructors 
set engine_suppliier = 'Ferrari'
where team_id = 'T02';

set sql_safe_updates = 0;
-- 6
delete from Results 
where finish_position is null;

-- 7
alter table Results 
add constraint chk check (points between 0 and 26);

-- 8
alter table Constructors
modify engine_suppliier varchar(100) default 'Unknown';

-- 9
alter table Drivers 
add contract_expiry date ;

-- 10 
select 
race_name
from Races
where race_date < '2025-04-01';

-- 11
select 
full_name ,
nationality
from Drivers 
where team_id = 'T01';

-- 12
select 
team_id ,
team_name ,
budget_cap
from Constructors 
order by budget_cap desc ;

-- 13
select 
full_name,
permanrnt_nunmber
from Drivers 
order by permanrnt_nunmber desc 
limit 3;

-- 14 
select 
race_name,
circuit_name
from Races 
limit 2 
offset 1 ;

-- 15
update Results 
set points = 0
where finish_position is null;

-- 16 
update Drivers 
set nationality = upper(nationality);

-- 17 
delete from Races 
where race_id not in (
	select race_id 
    from Results
);

-- 18
select 
r.result_id,
d.full_name,
c.team_name,
r.finish_position 
from Results r
inner join Drivers d
on d.drive_id = r.drive_id
inner join Constructors c 
on c.team_id = d.team_id
where r.finish_position  <= 3
;

-- 19 
select 
c.team_name ,
count(r.grid_position)as total
from Constructors c
join Drivers d
on c.team_id = d.team_id 
join Results r
on r.drive_id = d.drive_id
where r.grid_position = 1
group by c.team_id , c.team_name;

-- 20 
select 
d.full_name ,
sum(r.points) as total_points
from Results r
inner join Drivers d
on r.drive_id = d.drive_id
group by r.drive_id ;

-- 21 
select 
nationality,
count(full_name)
from Drivers
group by  nationality
having count(full_name) >= 2;

-- 22 
select 
race_name,
total_laps
from Races
where total_laps > (
	select avg(total_laps)
    from Races
);

-- 23
select 
full_name 
from Drivers
where drive_id in (
	select drive_id
    from Results
    where finish_position = 1
);
-- 24
select 
team_name
from Constructors
where engine_suppliier = 'Mercedes';
-- 25 
select 
c.team_name ,
sum(r.points)as total_points
from Constructors c
join Drivers d
on c.team_id = d.team_id 
join Results r
on r.drive_id = d.drive_id
group by c.team_id , c.team_name;

