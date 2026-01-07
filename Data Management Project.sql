CREATE DATABASE Project;

# Memberhip Type:
USE Project;

CREATE TABLE Project.MembershipType (
MemberTypeID INTEGER NOT NULL,
TypeName VARCHAR(10) NOT NULL,
Price DECIMAL(13,2),
PRIMARY KEY (MemberTypeID)
);

SHOW CREATE TABLE Project.MembershipType;

INSERT INTO  Project.MembershipType (MemberTypeID, TypeName, Price)
VALUES
(1, 'Bronze', 10.75), 
(2, 'Silver', 19.99),
(3, 'Gold', 35.75);

SHOW CREATE TABLE Project.MembershipType; 

SELECT * FROM Project.MembershipType
ORDER BY MemberTypeID;

# Goal:
USE Project;

CREATE TABLE Project.Goal (
GoalID INTEGER NOT NULL,
GoalName VARCHAR(20) NOT NULL,
PRIMARY KEY (GoalID)
);

SHOW CREATE TABLE Project.Goal;

INSERT INTO  Project.Goal (GoalID, GoalName)
VALUES
(1, 'General Fitness'), 
(2, 'Weight Loss'),
(3, 'Endurance'),
(4, 'Flexibility'),
(5, 'Strength Training');
SHOW CREATE TABLE Project.Goal; 

SELECT * FROM Project.Goal
ORDER BY GoalID;

# Members:
USE Project;

CREATE TABLE Project.Members (
MemberID INTEGER NOT NULL,
FirstName VARCHAR(20) NOT NULL,
LastName VARCHAR(20) NOT NULL,
PhoneNumber VARCHAR(15),
JoinDate DATE NOT NULL,
MemberTypeID INTEGER NOT NULL,
GoalID INTEGER NOT NULL,
PRIMARY KEY (MemberID),
CONSTRAINT fk_member_membershiptype
        FOREIGN KEY (MemberTypeID)
        REFERENCES Project.MembershipType(MemberTypeID),
CONSTRAINT fk_member_goal
        FOREIGN KEY (GoalID)
        REFERENCES Project.Goal(GoalID)
);
SHOW CREATE TABLE Project.Members;

INSERT INTO  Project.Members (MemberID, FirstName, LastName, PhoneNumber, JoinDate, MemberTypeID, GoalID)
VALUES
(135, 'Sydney', 'Mallot', '(777)-777-777', '2019-01-01', 2, 3 ), 
(125, 'Charles', 'Gfeller', '(222)-222-222', '2015-04-14', 1, 4),
(115, 'Arlene', 'Carmona', '(333)-333-333', '2020-12-05', 1, 2),
(105, 'Odis', 'Allen','(101)-101-101', '2024-03-23', 2, 5),
(145, 'Taylor', 'Durham', '(999)-999-999', '2022-05-07', 3, 4),
(155, 'Robert', 'Smith', '(123)-123-123', '2024-03-23', 3, 1);

SHOW CREATE TABLE Project.Members; 

SELECT * FROM Project.Members
ORDER BY MemberID;

# Class:
USE Project;

CREATE TABLE Project.Class (
ClassID INTEGER NOT NULL,
ClassName VARCHAR(20) NOT NULL,
PRIMARY KEY (ClassID)
);

SHOW CREATE TABLE Project.Class;

INSERT INTO  Project.Class (ClassID, ClassName)
VALUES
(1, 'Pilate'), 
(2, 'Cardio'),
(3, 'Yoga'),
(4, 'Lift');

SHOW CREATE TABLE Project.Class; 

SELECT * FROM Project.Class
ORDER BY ClassID;

# Instructor:
USE Project;

CREATE TABLE Project.Instructor (
InstructorID INTEGER NOT NULL,
InstructorFirstName VARCHAR(20) NOT NULL,
InstructorLastName VARCHAR(20) NOT NULL,
ClassID INTEGER NOT NULL,
PRIMARY KEY (InstructorID),
CONSTRAINT fk_instructor_class
        FOREIGN KEY (ClassID)
        REFERENCES Project.Class(ClassID)
);

SHOW CREATE TABLE Project.Instructor;

INSERT INTO  Project.Instructor (InstructorID, InstructorFirstName, InstructorLastName,ClassID)
VALUES
(1, 'Sam', 'Val', 1), 
(2, 'Tony', 'Stark', 1),
(3, 'Smith', 'Cal', 2),
(4, 'Rachel', 'Blank', 3),
(5, 'Stephen', 'Lin', 3),
(6, 'Steve', 'Jog', 3),
(7, 'Bob', 'Griffen', 4);

SHOW CREATE TABLE Project.Instructor; 

SELECT * FROM Project.Instructor
ORDER BY InstructorID;

# Equipment:
USE Project;

CREATE TABLE Project.Equipment (
EquipmentID INTEGER NOT NULL,
EquipmentName VARCHAR(20) NOT NULL,
ClassID INTEGER NOT NULL,
PRIMARY KEY (EquipmentID),
CONSTRAINT fk_equipment_class
        FOREIGN KEY (ClassID)
        REFERENCES Project.Class(ClassID)
);

SHOW CREATE TABLE Project.Equipment;

INSERT INTO  Project.Equipment (EquipmentID, EquipmentName, ClassID)
VALUES
(1, 'Treadmill', 2), 
(2, 'Dumbells', 1),
(3, 'Yoga Mat', 3),
(4, 'Squat Rack', 4),
(5, 'Bench Press', 4);

SHOW CREATE TABLE Project.Equipment; 

SELECT * FROM Project.Equipment
ORDER BY EquipmentID;

# MemberClass
USE Worker;

CREATE TABLE Project.MemberClass (
MemberID 	INTEGER NOT NULL,
ClassID INTEGER NOT NULL,
PRIMARY KEY (MemberID, ClassID),
CONSTRAINT fk_memberclass_member
        FOREIGN KEY (MemberID)
        REFERENCES Members(MemberID),
CONSTRAINT fk_memberclass_class
        FOREIGN KEY (ClassID)
        REFERENCES Class(ClassID)
);

SHOW CREATE TABLE Project.MemberClass;

INSERT INTO Project.MemberClass (MemberID, ClassID)
VALUES
(135, 1), 
(135, 2),
(125, 3),
(115, 2),
(105, 1),
(105, 4),
(145, 1),
(155, 1),
(155, 2),
(155, 4);

SHOW CREATE TABLE Project.MemberClass; 
SELECT * FROM Project.MemberClass
ORDER BY MemberID, ClassID;

# Problem 2
Select project.members.FirstName, project.members.LastName, project.class.ClassName
From project.members
Inner Join project.memberclass
On project.members.memberID = project.memberclass.memberID
Inner Join project.class
On project.memberclass.classID = project.class.classID
Order By project.class.ClassName;

# Problem 3
Select project.members.FirstName, project.members.LastName, project.class.ClassName
From project.members
Left Outer Join project.memberclass
On project.members.memberID = project.memberclass.memberID
Left Outer Join project.class
On project.memberclass.classID = project.class.classID
Order By project.members.memberID;

# Problem 4
SELECT * FROM Project.MemberShiptype
WHERE Price = (SELECT MAX(Price) FROM Project.MembershipType);

# Problem 5
SELECT MemberID, FirstName, LastName, MemberTypeID
FROM Project.Members
WHERE MemberTypeID IN (
        SELECT MemberTypeID
        FROM Project.MembershipType
        WHERE Price > (
            SELECT AVG(Price) 
            FROM Project.MembershipType
        )
)
ORDER BY MemberID;

# Problem 6
SELECT project.membershiptype.TypeName, project.goal.GoalName, COUNT(project.members.MemberID) AS NumberOfMembers
FROM Project.Members 
INNER JOIN Project.MembershipType 
    ON project.members.MemberTypeID = project.membershiptype.MemberTypeID
INNER JOIN Project.Goal 
    ON project.members.GoalID = project.goal.GoalID
GROUP BY project.membershiptype.TypeName, project.goal.GoalName
ORDER BY project.membershiptype.TypeName, project.goal.GoalName;

# Problem 7
SELECT project.members.MemberID, project.members.FirstName, project.members.LastName
FROM Project.Members 
WHERE project.members.MemberID NOT IN (
    SELECT project.memberclass.MemberID
    FROM Project.MemberClass 
    INNER JOIN Project.Class 
        ON project.memberclass.ClassID = project.class.ClassID
    WHERE project.class.ClassName = 'Cardio'
)
ORDER BY project.members.MemberID;

# Problem 8
SELECT project.members.MemberID, project.members.FirstName, project.members.LastName,
project.membershiptype.TypeName, project.membershiptype.Price,
    CASE
        WHEN project.membershiptype.Price < 15 THEN 'Affordable'
        WHEN project.membershiptype.Price BETWEEN 16 AND 20 THEN 'Moderate'
        ELSE 'Expensive'
    END AS PriceCategory
FROM Project.Members 
INNER JOIN Project.MembershipType 
    ON project.members.MemberTypeID = project.membershiptype.MemberTypeID
ORDER BY project.members.MemberID;

# Problem 9
SELECT project.members.MemberID, project.members.FirstName, project.members.LastName
FROM Project.Members 
WHERE NOT EXISTS (
    SELECT 1
    FROM Project.MemberClass 
    INNER JOIN Project.Class 
        ON project.memberclass.ClassID = project.class.ClassID
    WHERE project.memberclass.MemberID = project.members.memberID
      AND project.class.ClassName = 'Cardio'
)
ORDER BY project.members.MemberID;

# Problem 10
SELECT project.members.MemberID, project.members.FirstName, project.members.LastName, project.goal.GoalName
FROM Project.Members
INNER JOIN Project.Goal 
    ON project.members.GoalID = project.goal.GoalID 
WHERE project.members.GoalID IN (
    SELECT GoalID
    FROM Project.Goal
    WHERE GoalName IS NOT NULL
)
ORDER BY project.members.MemberID;

