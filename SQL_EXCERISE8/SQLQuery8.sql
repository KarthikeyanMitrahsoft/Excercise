USE exercise

--1. Create a trigger named trg_UpdateProjectStatus on the Project table.Note this needs to Automatically update the Status of a project to 'Completed' when the EndDate is set.

CREATE or ALTER TRIGGER [trg_UpdateProjectStatus] 
ON Project
AFTER UPDATE
AS
BEGIN
   BEGIN TRY
		UPDATE Project  
		SET Project.[Status]='Completed'  
		FROM inserted 
		INNER JOIN Project 
		ON inserted.[ProjectID] = Project.[ProjectID] 
		WHERE Project.[EndDate] IS NOT NULL;
   END TRY
   BEGIN CATCH
		PRINT 'Error Occured in the statement'
   END CATCH
END

--1. Create a trigger named trg_AuditTaskChanges on the Task table.Note this needs to Automatically log changes to the Task table into a TaskAudit table whenever a task is updated.

CREATE TABLE TaskAudit(
	[Id] INT IDENTITY(1,1) PRIMARY KEY,
	[TaskID] INT,
	[TaskName] VARCHAR(100),
	[Description] VARCHAR(200),
	[StartDate] DATE,
	[DueDate] DATE,
	[Priority] VARCHAR(40),
	[Status] VARCHAR(40),
	[ProjectID] INT,
	[UpdatedDate] DATETIME DEFAULT GETDATE()
)

CREATE OR ALTER TRIGGER [trg_AuditTaskChanges]
ON Task 
AFTER UPDATE 
AS 
BEGIN
    BEGIN TRY
	    INSERT INTO TaskAudit([TaskID],[TaskName],[Description],[StartDate],[DueDate],[Priority],[Status],[ProjectID])
	    SELECT [TaskID],[TaskName],[Description],[StartDate],[DueDate],[Priority],[Status],[ProjectID]
		FROM deleted
	END TRY
	BEGIN CATCH
		PRINT 'Error Occured in the statement'
    END CATCH
END

