use exercise;

--Query 1: Retrieve tasks along with their project details

SELECT [Task].TaskName,Project.* 
FROM [Task]
JOIN [Project] ON [Project].ProjectID=[Task].ProjectID;

--Query 2: Retrieve all projects and any associated tasks, including projects with no tasks

SELECT Project.*,Task.TaskName FROM [Project]
left JOIN [Task] ON [Task].ProjectID=[Project].ProjectID;

--Query 3: Retrieve all tasks and any associated projects, including tasks with no associated project

SELECT Task.*, Project.ProjectName FROM [Project]
RIGHT JOIN [Task] ON [Task].ProjectID=[Project].ProjectID;
 
--Query 4: Add New Column as ParentProjectId as nullable in project Table, Enter valid Record for ParentProjectID use self Join to get Parent and Children Details.

select * from Task
SELECT * 
FROM [Project]
ALTER TABLE [Project]
ADD ParentProjectId INT NULL; 

UPDATE  [Project]
SET ParentProjectId=1 
WHERE ProjectID=2;

UPDATE  [Project]
SET ParentProjectId=1 
WHERE ProjectID=3;

UPDATE  [Project]
SET ParentProjectId=2
WHERE ProjectID=4;

SELECT * FROM [Project];
SELECT child.ProjectID AS childID, parent.ProjectID AS parentID, child.ProjectName AS childProjectName,
parent.ProjectName AS parentProjectName
FROM [Project] AS child
JOIN [Project] AS parent
ON child.ParentProjectId=parent.ProjectID;


WITH ProjectCTE
AS
(
    SELECT 
    ProjectID,
    ProjectName,
    ParentProjectID
    FROM Project
    WHERE ParentProjectID IS NULL

    UNION ALL

    SELECT
    P.ProjectID,
    P.ProjectName,
    P.ParentProjectID
    FROM Project AS P
    JOIN ProjectCTE AS C
    ON P.ParentProjectID = C.ProjectID
)

SELECT * FROM ProjectCTE;

insert into Project values('Website Redesign', '2024-01-01', '2024-06-30', 15000.00, 'In Progress')

--Query 5: Returns the current date and time (there are two function verify those).

SELECT GETDATE() AS CURRENTGETDate;
SELECT CURRENT_TIMESTAMP AS CURRENTIMESTAMP;

--Query 6: Extracts a specific part of a date of Any record in Project Start and End Date.

SELECT  YEAR(StartDate) AS YearOfStartDate ,
		MONTH(StartDate) AS MonthOfStartDate,
		DAY(StartDate) AS DayOfStartDate,
		YEAR(EndDate) AS YearOfEndDate,
		MONTH(EndDate) AS MonthOfEndDate,
		DAY(EndDate) AS DayOfEndDate
FROM [Project]
WHERE ProjectID=2

--Query 7: Returns the difference between two dates of Any record in Project Start and End Date.

SELECT StartDate,EndDate, DATEDIFF(DAY, StartDate,EndDate) AS DateDifference
FROM [Project];

--Query 8: Formats a date to 'yyyy-MM-dd' of Any record in Project Start Date.

SELECT * FROM [Project];
SELECT FORMAT(StartDate, 'yyyy-MM-dd') AS StartDateOfProject
FROM [Project]
WHERE ProjectID=2;

--Query 9: Retrieve Tasks for Each Project Using CROSS APPLY.

SELECT Task.TaskID,Task.TaskName,a.ProjectName 
FROM Task
cross apply (SELECT ProjectName 
FROM Project 
WHERE Project.ProjectID=Task.ProjectID)a
