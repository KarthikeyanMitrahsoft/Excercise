use exercise;

--Add new column (Description) to the Project table with Not null Constraints 

alter table Project 
add Description varchar(200) not null default '';

--Rename Column name as ProjectDescription.

EXEC sp_rename 'Project', 'ProjectDescription';

-- Alter Constraints of description to  Null.

alter table ProjectDescription 
alter column Description varchar(200)  NULL;


