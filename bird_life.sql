select * from birds
limit 100;


select birds."Common_Name" , birds."Flyover_Observed" 
from birds where birds."Flyover_Observed" = True


select * from grassland
limit 10

--S
select grassland."Observer",
     SUM(grassland."End_Time" - grassland."Start_Time") as Duration
from grassland
group by grassland."Observer"

--duration in forest
select birds."Observer",
     SUM(birds."End_Time" - birds."Start_Time") as Duration
from birds
group by birds."Observer"

--maximum visit by observer in forest 
select b."Observer",
       max(b."Visit") as forest_visitor
from birds as b
group by b."Observer"

--maximum visit by observer in grassland
select g."Observer",
       max(g."Visit") as grassland_visitor
from grassland as g
group by g."Observer"

--common Name of recognized by id_method in forest
select b."ID_Method",
       b."Common_Name"
from birds as b
group by b."ID_Method", b."Common_Name"

--common Name of recognized by id_method in grassland
select g."ID_Method",
       g."Common_Name"
from grassland as g
group by g."ID_Method", g."Common_Name"

--distance of observing in forest
Select b."Observer",
max(b."Distance")as maximun_distance,
min(b."Distance")as minimum_distance
from birds as b 
Group by b."Observer"

--distance of observing in grassland
Select g."Observer",
max(g."Distance")as maximun_distance,
min(g."Distance")as minimum_distance
from grassland as g 
Group by g."Observer"

--identify the species with interval by observer in forest
Select b."Observer", b."ID_Method",b."Common_Name",
max(b."Interval_Length") as maximun_Interval,
min(b."Interval_Length") as minimum_Interval
from birds as b 
Group by b."ID_Method",b."Observer",b."Common_Name"
order by b."Common_Name" Asc

--identify the species with interval by observer in grassland
Select g."Observer", g."ID_Method",g."Common_Name",
max(g."Interval_Length") as maximun_Interval_grassland,
min(g."Interval_Length") as minimum_Interval_grassland
from grassland as g 
Group by g."ID_Method",g."Observer",g."Common_Name"
order by g."Common_Name" Asc


--partner in flying watchlist by forest
select b."Common_Name", b."Scientific_Name"
from birds as b
where b."PIF_Watchlist_Status" = true
group by b."Common_Name", b."Scientific_Name"
Order by b."Common_Name" desc

--partner in flying watchlist by grassland
select g."Common_Name", g."Scientific_Name"
from grassland as g
where g."PIF_Watchlist_Status" = true
group by g."Common_Name", g."Scientific_Name"
Order by g."Common_Name" desc

--for finding the duplicated 
select b."Admin_Unit_Code",b."Site_Name",b."Plot_Name",
b."Location_Type", b."Year", b."Date", b."Start_Time",
b."End_Time", b."Observer", b."Visit", b."Interval_Length",
b."ID_Method", b."Distance", b."Flyover_Observed",
b."Common_Name", b."Scientific_Name", b."AcceptedTSN",
b."NPSTaxonCode", b."AOU_Code", b."PIF_Watchlist_Status",
b."Regional_Stewardship_Status", b."Temperature", b."Humidity",
b."Sky", b."Wind", b."Disturbance", b."Initial_Three_Min_Cnt",
count(*) as duplicated_value from birds as b
group by b."Admin_Unit_Code",b."Site_Name",b."Plot_Name",
b."Location_Type", b."Year", b."Date", b."Start_Time",
b."End_Time", b."Observer", b."Visit", b."Interval_Length",
b."ID_Method", b."Distance", b."Flyover_Observed",
b."Common_Name", b."Scientific_Name", b."AcceptedTSN",
b."NPSTaxonCode", b."AOU_Code", b."PIF_Watchlist_Status",
b."Regional_Stewardship_Status", b."Temperature", b."Humidity",
b."Sky", b."Wind", b."Disturbance", b."Initial_Three_Min_Cnt"

--wind condition in forest and grassland
select b."Common_Name" as forest_name , g."Common_Name" as grassland_name,b."Wind"
from birds as b 
join grassland as g on 
b."Common_Name"= g."Common_Name"
group by b."Wind",b."Common_Name", g."Common_Name"

--birds observed at the time of flying in forest
select b."Common_Name",b."Flyover_Observed",b."Observer",count(*) as total_bird
from birds as b 
where b."Flyover_Observed" = True
group by b."Common_Name",b."Flyover_Observed",b."Observer"

--birds observed at the time of flying in grassland
select g."Common_Name",g."Flyover_Observed",g."Observer",count(*) as total_bird
from grassland as g
where g."Flyover_Observed" = True
group by g."Common_Name",g."Flyover_Observed",g."Observer"

--in grassland
select g."Flyover_Observed",g."Observer",count(*) as total_bird
from grassland as g
where g."Flyover_Observed" = True
group by g."Flyover_Observed",g."Observer"

--in forest
select b."Flyover_Observed",b."Observer",count(*) as total_bird
from birds as b 
where b."Flyover_Observed" = True
group by b."Flyover_Observed",b."Observer"


--Observer min temp in forest
SELECT b."Observer",
       min(ROUND(ABS(b."Temperature"))) AS min_temperature
FROM birds AS b
GROUP BY b."Observer"


--Observer min temp in grassland
SELECT g."Observer",
       min(ROUND(ABS(g."Temperature"))) AS min_temperature
FROM grassland AS g
GROUP BY g."Observer"

--Observer max Humidity in forest
SELECT b."Observer",
       max(ROUND(ABS(b."Humidity"))) AS max_humidity
FROM birds AS b
GROUP BY b."Observer"

--Observer max Humidity in forest
SELECT g."Observer",
       max(ROUND(ABS(g."Humidity"))) AS max_humidity
FROM birds AS g
GROUP BY g."Observer"

--1st three min observation in forest
select distinct count(b."Common_Name") as Count_number ,b."Initial_Three_Min_Cnt"
from birds as b
where b."Initial_Three_Min_Cnt" = True
group by b."Initial_Three_Min_Cnt"

--1st three min observation in grassland
select distinct count(g."Common_Name") as Count_number ,g."Initial_Three_Min_Cnt"
from grassland as g
where g."Initial_Three_Min_Cnt" = True
group by g."Initial_Three_Min_Cnt"


--conservation priority within the region
select b."Common_Name",b."Regional_Stewardship_Status",g."Common_Name"
from birds as b
left join grassland as g
on b."Common_Name" = g."Common_Name"
where b."Regional_Stewardship_Status" = True
group by b."Common_Name",b."Regional_Stewardship_Status",g."Common_Name"

--admin_unit_code by common name in forest and grassland
select count(b."Common_Name")as Total_forest_bird, b."Admin_Unit_Code",count(g."Common_Name")as
Total_grassland_bird
from birds as b
left join grassland as g
on b."Admin_Unit_Code" = g."Admin_Unit_Code" 
group by b."Admin_Unit_Code"
having count(b."Common_Name") > 100
order by b."Admin_Unit_Code" desc

--disturbance in forest
select count(b."Common_Name") as forest_effect,b."Observer", b."Disturbance",count(g."Common_Name")as Grassland_effect
from birds as b 
left join grassland as g 
on b."Common_Name" = g."Common_Name"
group by b."Disturbance",b."Observer"




