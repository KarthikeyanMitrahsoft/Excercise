use exercise;

--- 1. Temporary Table

CREATE TABLE #LocalTempTable(
	ID INT IDENTITY(1,1), 
	Name VARCHAR(100), 
	StartDate DATE, 
	Priority VARCHAR(20)
);

INSERT INTO #LocalTempTable( Name,StartDate,Priority) 
SELECT TaskName, StartDate, Priority  
FROM [Task]
WHERE Priority ='Low';
SELECT * 
FROM #LocalTempTable;


--- 2. Global Temporary Table

CREATE TABLE ##GlobalTempTable(
	ID INT IDENTITY(1,1),
	ProjectName VARCHAR(100),
	Budget DECIMAL(18, 2),
	Priority varchar(20)
)

INSERT INTO ##GlobalTempTable(ProjectName,Budget,Priority) 
SELECT [Project].ProjectName,[Project].Budget,[Task].Priority 
FROM [Project] JOIN [Task] ON [Project].ProjectID=[Task].TaskID 
WHERE [Task].Priority='Medium';
SELECT * 
FROM ##GlobalTempTable

--- 3. Table Variable

DECLARE @TableVariable TABLE(
	TaskID INT IDENTITY(1,1),
	TaskName VARCHAR(100),
	DueDate DATE,
	Priority VARCHAR(20)
);

INSERT INTO @TableVariable(TaskName,DueDate,Priority) 
SELECT TaskName,DueDate,Priority 
FROM [Task]
WHERE Priority='High';
SELECT *
FROM @TableVariable;