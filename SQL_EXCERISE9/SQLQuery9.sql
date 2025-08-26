USE exercise;

--1. Create a view named vw_ActiveProjects that lists all projects that are currently active (i.e., EndDate is NULL).

CREATE OR ALTER VIEW vw_ActiveProjects AS
SELECT [ProjectID],[ProjectName],[StartDate],[EndDate],[Budget],[Status] 
FROM project
where EndDate IS NULL AND (Status='In Progress' OR Status='Not Started');


--2. Create a view named vw_HighPriorityTasks that lists all tasks with Priority set to 'High'.

CREATE OR ALTER VIEW vw_HighPriorityTasks AS
SELECT [TaskID],[TaskName],[Description],[StartDate],[DueDate],[Priority],[Status],[ProjectID] 
FROM Task
where Priority='High'


--1. Create a cursor that iterates over all active projects and prints the project names.

DECLARE @ProjectName VARCHAR(50);

DECLARE active_projects CURSOR FOR SELECT
ProjectName FROM Project WHERE [Status]='In Progress' or [Status]='Not Started';
BEGIN TRY
	OPEN active_projects
	FETCH NEXT FROM active_projects INTO @ProjectName;
    WHILE @@FETCH_STATUS = 0
    BEGIN 
      PRINT @ProjectName
      FETCH NEXT FROM active_projects INTO @ProjectName;
    END 
      CLOSE active_projects
	  DEALLOCATE active_projects
END TRY
BEGIN CATCH
	  CLOSE active_projects
	  DEALLOCATE active_projects
	  PRINT 'Erros Occurs'
END CATCH

--2. Create a cursor that iterates over all tasks, and if the current date is past the DueDate, update the Status to 'Overdue'.

DECLARE @DueDate DATE,@Status VARCHAR(40),@TaskID INT

DECLARE overdue_task CURSOR FOR SELECT [DueDate],[Status],[TaskID]
FROM Task WHERE [Status]<>'Overdue'
BEGIN try
	  OPEN overdue_task
	  FETCH NEXT FROM overdue_task into @DueDate,@Status,@TaskID
	  WHILE @@FETCH_STATUS=0
	  BEGIN 
			IF(Format(GETDATE(),'yyyy-MM-dd')>@DueDate)
					UPDATE Task
					SET Status='Overdue'
					WHERE @TaskID=TaskID
			 FETCH NEXT FROM overdue_task into @DueDate,@Status,@TaskID
	  END
	     PRINT 'Updated Successfully'
		 CLOSE overdue_task
		 DEALLOCATE overdue_task
END TRY
BEGIN CATCH
	 CLOSE overdue_task
     DEALLOCATE overdue_task
	 PRINT 'Erros Occurs'
END CATCH  
