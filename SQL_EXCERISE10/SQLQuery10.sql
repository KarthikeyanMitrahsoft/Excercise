use exercise;
select * from Project
select * from Task

--1. Write a transaction that inserts a new project and multiple associated tasks. Ensure that if any part of the transaction fails, all changes are rolled back.

CREATE OR ALTER PROCEDURE [dbo.InsertFunction](
	@ProjectID int=NULL,
	@ProjectName varchar(50)=null,
	@StartDate date=NULL,
	@EndDate date=NULL,
	@Budget decimal(7,2)=NULL,
	@Status varchar(30)=NULL,
	@TaskID INT=NULL,
	@TaskName VARCHAR(1)=NULL,
	@Description VARCHAR(150)=NULL,
	@DueDate DATE=NULL,
	@Priority VARCHAR(100)=NULL

)
AS
BEGIN 
SET NOCOUNT ON;
   BEGIN TRY
       BEGIN TRANSACTION
			
			declare @Id int;

			INSERT INTO Project(ProjectName,StartDate,EndDate,Budget,Status)
			VALUES(@ProjectName,@StartDate,@EndDate,@Budget,@Status)
			
			set @Id=@@IDENTITY
		     
			INSERT INTO Task(TaskName,Description,StartDate,DueDate,Priority,Status,ProjectID)
			VALUES(@TaskName ,@Description ,@StartDate ,@DueDate ,@Priority,@Status,@Id)
			PRINT 'Commands executed successfully'
			COMMIT TRANSACTION
   END TRY 
   BEGIN CATCH
      PRINT 'Error Occurs'
      ROLLBACK TRANSACTION
   END CATCH
END 

EXEC [dbo.InsertFunction] @ProjectName='NewProject26789', @TaskName ='Interface33390023',@StartDate='2024-04-01',@Description='Preparing financial statements for the annual report',@EndDate='2024-12-01',@DueDate='2025-12-08',@Budget='15000.00',@Priority='high',@Status='In Progress',@ProjectID=0;

--2. Write a transaction that updates the budget of an existing project and adjusts the priority of all associated tasks. Ensure that if any part of the transaction fails, all changes are rolled back.

CREATE OR ALTER PROCEDURE [dbo.UpdateFunction](
	@Priority VARCHAR(10),
	@Budget DECIMAL(8,2),
	@ProjectID INT)
AS
BEGIN 
SET NOCOUNT ON;
   BEGIN TRY
       BEGIN TRANSACTION
	     UPDATE Project 
		 SET Budget=@Budget
		 WHERE ProjectID=@ProjectID;
		 print 'hello'
		 UPDATE Task
		 SET Priority=@Priority 
		 WHERE ProjectID=@ProjectID;
		 print 'hi'
		 COMMIT TRANSACTION
   END TRY 
   BEGIN CATCH
      PRINT 'Error Occurs'
      ROLLBACK TRANSACTION 
   END CATCH
END 

EXEC [dbo.UpdateFunction] @Priority='Medium',@Budget=95000.00, @ProjectID=63;

--3. Do The CRUD Operations to Insert, Update, Delete, Select the Data in Task Table Along with Add Transaction and Error Handling.(Create Seperate SP).

CREATE OR ALTER PROCEDURE [dbo.CrudProcudre](
			@TaskID INT=NULL,
			@TaskName VARCHAR(1)=NULL,
			@Description VARCHAR(150)=NULL,
			@StartDate DATE=NULL,
			@DueDate DATE=NULL,
			@Priority VARCHAR(100)=NULL,
			@Status VARCHAR(100)=NULL,
			@ProjectID INT=NULL,
			@ExecuteType VARCHAR(50)='')
AS
BEGIN 
   BEGIN TRY
   BEGIN TRAN
    	-- For Insert Operation
		IF @ExecuteType='insert'
		BEGIN
		    IF(@TaskName is null OR @TaskName='') 
				PRINT 'Task Name is empty or null'
		    ELSE IF(@Description is null OR @Description='')
				PRINT 'Description is empty or null'
			ELSE IF(@StartDate is null OR @StartDate='')
				PRINT 'Startdate is empty'
			ELSE IF(@DueDate is null OR @DueDate='')
				PRINT 'Duedate is empty'
			ELSE IF(@Priority is null OR @Priority='')
				PRINT 'Priority is empty'
			ELSE IF(@Status is null OR @Status='')
				PRINT 'Status is empty or null'
			ELSE IF(@ProjectID is null OR @ProjectID= 0)
				PRINT 'Project Id is empty or null'
			ELSE
				INSERT INTO Task(TaskName,Description,StartDate,DueDate,Priority,Status,ProjectID)
				VALUES(@TaskName,@Description,@StartDate,@DueDate,@Priority,@Status,@ProjectID)
		End
		-- For Select Operation
		ELSE IF @ExecuteType='select'
		BEGIN
			SELECT * 
			FROM Task
		END
		-- For Update Operation
		ELSE IF @ExecuteType='update'
		BEGIN
		    IF(@TaskID<=0)
			    PRINT 'Task Id is cannot be zero '
			ELSE IF(@TaskName is null OR @TaskName='') 
				PRINT 'Task Name is empty or null'
		    ELSE IF(@Description is null OR @Description='')
				PRINT 'Description is empty or null'
			ELSE IF(@StartDate is null OR @StartDate='')
				PRINT 'Startdate is empty'
			ELSE IF(@DueDate is null OR @DueDate='')
				PRINT 'Duedate is empty'
			ELSE IF(@Priority is null OR @Priority='')
				PRINT 'Priority is empty'
			ELSE IF(@Status is null OR @Status='')
				PRINT 'Status is empty or null'
			ELSE IF(@ProjectID is null OR @ProjectID= 0)
				PRINT 'Project Id is empty or null'
			ELSE
				UPDATE Task
				SET TaskName=@TaskName,
					Description=@Description,
					StartDate=@StartDate,
					DueDate=@DueDate,
					Priority=@Priority,
					Status=@Status,
					ProjectID=@ProjectID
				WHERE TaskID=@TaskID
		END
		-- For Delete Operation
		ELSE IF @ExecuteType='delete'
		BEGIN
		 IF(@TaskID<=0)
			PRINT 'Task Id cannot be Zero'
		 ELSE
			DELETE 
			FROM Task 
			WHERE TaskID=@TaskID
	    END
	END TRY
	BEGIN CATCH
	  PRINT 'Error Occurs'
      ROLLBACK TRANSACTION
    END CATCH
END

	




