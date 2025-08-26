use exercise;

EXEC sp_rename 'ProjectDescription', 'Project';

--Query 1: Retrieve all tasks ordered by their start date

SELECT * 
FROM [Task]
ORDER BY StartDate;

--Query 2: Retrieve the number of tasks for each project, ordered by the number of tasks in descending order

SELECT COUNT(Task.TaskID) AS NumberOfTasks,[Project].ProjectName
FROM [Task] JOIN [Project] ON [Project].ProjectID=[Task].ProjectID
GROUP BY [Project].ProjectName
ORDER BY count(Task.TaskID) DESC;

--Query 3: Retrieve the total number of tasks and total budget for projects, ordered by total budget.

SELECT COUNT(TaskID) AS TotalNumberOfTasks,SUM(Budget) AS TotalBudgets
FROM [Task] JOIN [Project]  ON [Project].ProjectID=[Task].ProjectID
ORDER BY SUM(Budget);

--Query 4: Retrieve all projects with a status of 'In Progress' and a budget between $10,000 and $50,000.

SELECT * 
FROM [Project]
WHERE STATUS='In Progress' AND Budget BETWEEN 10000 AND 50000;

--Query 5: Retrieve all tasks with a start date in 2024 and a status of 'Completed'

SELECT * 
FROM [Task]
WHERE YEAR(StartDate)=2024 and Status='Completed';

--Query 6: Retrieve all tasks with a due date in the next month and a status of 'Pending'

SELECT * 
FROM [Task]
WHERE MONTH(DueDate)= Month(GETDATE()+1) and Status='Pending'

--Query 7: Retrieve all tasks that belong to the 'Website Redesign' project and have a high priority

SELECT * 
FROM [Task]
JOIN [Project] ON [Project].ProjectID=[Task].ProjectID
WHERE ProjectName='Website Redesign' and Priority ='High';

--Query 8: Retrieve projects that have at least one task that is overdue (i.e., DueDate is in the past and Status is not 'Completed', Note: Use Sub Query)

SELECT * 
FROM [Project]
WHERE ProjectID IN(
	SELECT ProjectID 
	FROM [Task] 
	WHERE DueDate< GETDATE() and Status != 'Completed'
)


--Query 9: Retrieve tasks that belong to the most recent project started (i.e., the project with the latest StartDate)
 
SELECT [Task].TaskName,[Project].StartDate 
FROM [Project]
JOIN [Task] ON [Task].ProjectID=[Project].ProjectID
ORDER BY [Project].StartDate DESC;


--Query 10: Retrieve all projects that have both tasks with 'High' priority and tasks with 'Low' priority (Note: Use Subquery).

SELECT * 
FROM [Project]
WHERE ProjectID IN(
	SELECT ProjectID 
	FROM  [Task]
	WHERE Priority='High' or Priority='Low'
)

--Query 11: Retrieve all tasks where the task name starts with 'Design'.

SELECT * 
FROM [Task]
WHERE TaskName LIKE 'Design%';

--Query 12: Retrieve tasks where the task name contains 'Review' but does not start with 'Pre':

SELECT TaskName 
FROM [Task]
WHERE TaskName='%Review%' OR TaskName NOT LIKE 'Pre%';

--Query 13: Retrieve tasks where the task name contains any letter from 'A' to 'M' followed by exactly three characters.

SELECT TaskName 
FROM [Task]
WHERE TaskName LIKE '[a-m]___';




