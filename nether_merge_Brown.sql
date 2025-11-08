-- Question One 
select max(spawns) as largest_number from fortress1; 
-- Quesion Two 
select mob_name from fortress1 where spawns > any(select spawns from fortress2); 
-- Question Three
select mob_name, biome_id from fortress1 where (mob_name, biome_id) in(select mob_name, biome_id from fortress2);
-- Question Four 
select f1.mob_name, f1.biome_id, f1.spawns, (select avg(spawns) from fortress1 where biome_id = f1.biome_id) as average, case when f1.spawns >  (select avg(spawns) from fortress1 where biome_id = f1.biome_id) then 'Above Average' when f1.spawns <  (select avg(spawns) from fortress1 where biome_id = f1.biome_id) then 'Below Average' end as status from fortress1 f1; 
-- Question Five 
select f1.mob_name, f1.biome_id, f1.spawns from fortress1 f1 where spawns > (select avg(avg(spawns)) from fortress1 group by biome_id); 
-- Question Six 
with average_one as (select biome_id, avg(spawns) as average from fortress1 group by biome_id), average_two as (select biome_id, avg(spawns) as average from fortress2 group by biome_id) select biome_name, average_one, average_two 
-- Question Seven 
insert into fortress1 (mob_name, biome_id, spawns, last_seen) select f2.mob_name, f2.biome_id, f2.spawns, f2.last_seen from fortress2 f2 where not exists (select * from fortress1 f1 where f2.mob_name = f1.mob_name);  
-- Question Eight
merge into fortress1 f1 using fortress2 f2 on (f1.mob_name = f2.mob_name) when matched then update set f1.biome_id = f2.biome_id, f1.spawns = f2.spawns, f1.last_seen = f2.last_seen when not matched then insert(mob_name, biome_id, spawns, last_seen) values (f2.mob_name, f2.biome_id, f2.spawns, f2.last_seen);