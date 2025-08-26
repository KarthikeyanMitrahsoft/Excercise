use exercise;



CREATE OR ALTER PROCEDURE [dbo.CrudProcedure](
			@TaskID INT=NULL,
			@TaskName VARCHAR(100)=NULL,
			@Description VARCHAR(150)=NULL,
			@StartDate DATE=NULL,
			@DueDate DATE=NULL,
			@Priority VARCHAR(100)=NULL,
			@Status VARCHAR(100)=NULL,
			@ProjectID INT=NULL,
			@ExecuteType VARCHAR(50)='')
AS
BEGIN 
		IF (@ExecuteType is null or @ExecuteType='')
			PRINT 'Please enter the Procudre'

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
				PRINT 'Duedate is less than Startdate or Startdate is empty'
			ELSE IF(@DueDate is null OR @DueDate='' )
				PRINT 'Duedate is less than Startdate or Duedate is empty'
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
END

--Insert

EXEC [dbo.CrudProcedure] @TaskName='userdefined functions',@Description='Finanaical56',@StartDate='2025-09-08',@DueDate='2025-12-08',@Priority='Low',@Status='Pending',@ProjectID=2,@ExecuteType='insert';
	
--Update

EXEC [dbo.CrudProcedure] @TaskID=10,@TaskName='inbuild functions ans userdefined functions',@Description='Finanaical',@StartDate='2025-08-30',@DueDate='2025-12-08',@Priority='Low',@Status='Pending',@ProjectID=2,@ExecuteType='update';

--Delete

EXEC [dbo.CrudProcedure] @TaskID=17,@ExecuteType='delete';

--Select

EXEC [dbo.CrudProcedure]  @ExecuteType='select';



