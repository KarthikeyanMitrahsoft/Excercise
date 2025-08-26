USE exercise;
GO
drop table Project
CREATE TABLE [Project](
	ProjectID  INT IDENTITY(1,1) PRIMARY KEY,
	ProjectName VARCHAR(200) UNIQUE,
	StartDate DATE,
	EndDate DATE,
	Budget DECIMAL(8,2), 
    Status VARCHAR(200) DEFAULT 'Not Started',
	check (EndDate > StartDate)
);
drop table Task
GO 
CREATE TABLE [Task](
	TaskID INT IDENTITY(1,1) PRIMARY KEY,
	TaskName VARCHAR(200),
	Description VARCHAR(200), 
	StartDate DATE,
	DueDate DATE,
	Priority VARCHAR(200) CHECK (Priority='Low' OR Priority='Medium' OR Priority='High'),
	Status VARCHAR(200) DEFAULT 'Pending',
	--ProjectID INT FOREIGN KEY REFERENCES Project(ProjectID),
	CHECK (DueDate > StartDate)
);
GO
INSERT INTO [Project] VALUES
	('Website Redesign', '2024-01-01', '2024-06-30', 15000.00, 'In Progress'),
	('Mobile App Development', '2024-02-15', '2024-07-15', 25000.00, 'Not Started'),
	('Market Research', '2024-03-01', '2024-05-31', 10000.00, 'Completed'),
	('Annual Report Preparation', '2024-04-01', '2024-12-31', 12000.00, 'In Progress'),
	('Final Report Preparation', '2024-04-01', '2024-12-31', 20000.00, 'Not Started')
GO
INSERT INTO [Task] VALUES
	('Initial Design', 'Design phase for the new website', '2024-01-02', '2025-09-28', 'High', 'Completed', 1),
	('Initial Design', 'Design phase for the new website', '2024-01-02', '2024-02-28', 'High', 'Completed', 1),
	('UI Development', 'Development of user interface components', '2024-03-01', '2024-05-15', 'Medium', 'In Progress', 1),
	('Quality Assurance', 'Testing and quality assurance', '2024-05-16', '2024-06-15', 'High', 'Pending', 1),
	('API Development', 'Developing APIs for the mobile app', '2024-02-16', '2024-04-30', 'Medium', 'Completed', 2),
	('Beta', 'Conducting beta testing for the mobile app', '2024-05-01', '2024-06-30', 'High', 'In Progress', 2),
	('Survey Analysis', 'Analyzing market research surveys', '2024-03-02', '2024-04-15', 'Low', 'Completed', 3),
	('Report Drafting', 'Drafting the final report based on research', '2024-04-16', '2024-05-30', 'Medium', 'Pending', 3),
	('Financial Statements', 'Preparing financial statements for the annual report', '2024-04-02', '2024-07-15', 'High', 'In Progress', 4),
	('Final Review', 'Final review and submission of the annual report', '2024-07-16', '2024-12-15', 'High', 'Pending', 4),
	('Client Feedback Incorporation', 'Incorporating feedback from the client into the project', '2024-02-01', '2024-03-15', 'Medium', 'In Progress', 1),
	('Launch Preparation', 'Preparing for the official launch of the mobile app', '2024-06-01', '2024-07-01', 'High', 'Pending', 2),
	('Launch Preparation', 'Preparing for the official launch of the mobile app', '2024-06-01', '2024-08-01', 'High', 'Pending', 2),
	('Launch0', 'Preparing for the official launch of the mobile app', '2024-06-01', '2025-08-07', 'High', 'Pending', 2),
	('Launch1', 'Preparing for the official launch of the mobile app', '2024-06-01', '2025-12-01', 'High', 'Pending', 2),
	('Launch2', 'Preparing for the official launch of the mobile app', '2024-06-01', '2025-08-06', 'High', 'Pending', 2),
	('Launch3', 'Preparing for the official launch of the mobile app', '2024-06-01', '2025-08-08', 'High', 'Pending', 2),
	('Launch', 'Preparing for the official launch of the mobile app', '2024-06-01', '2025-08-05', 'High', 'Pending', 2)
go
