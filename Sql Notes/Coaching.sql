Create Database If Not Exists My_db;

Use My_db;
# Tables
# Creating Schema Contains Tables: Trainers,Learners,HR,Course,Feedback,Placement

# create table : Learners
CREATE TABLE Learners (
    Learner_Id INT PRIMARY KEY AUTO_INCREMENT,
    Learner_Name VARCHAR(100) NOT NULL,
    Learner_Age INT NOT NULL,
    Learner_Mobileno BIGINT NOT NULL,
    Learner_Email VARCHAR(255) NOT NULL,
    Learner_Address VARCHAR(10) NOT NULL,
    Learner_Status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


# Create Table : Trainers
CREATE TABLE Faculty (
    Faculty_Id INT PRIMARY KEY AUTO_INCREMENT,
    Faculty_Name VARCHAR(100) NOT NULL,
    Faculty_Mobileno BIGINT NOT NULL,
    Faculty_Email VARCHAR(100) UNIQUE,
    Faculty_Salary DECIMAL(10 , 2 ) NOT NULL,
    Faculty_Experienceyears INT NOT NULL,
    Faculty_Specialization VARCHAR(100),
    Faculty_Joining_Date Date,
    Faculty_Address TEXT NOT NULL,
    Faculty_Status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

# Create Table Courses
CREATE TABLE Courses (
    Course_Id INT PRIMARY KEY AUTO_INCREMENT,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Months INT,
    Course_Fees DECIMAL(10 , 2 ),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

# Create Table Batches

CREATE TABLE Batches (
    Batch_Id INT PRIMARY KEY AUTO_INCREMENT,
    Batch_Name VARCHAR(50) NOT NULL,
    Course_Id INT NOT NULL,
    Faculty_Id INT NOT NULL,
    start_Date DATE,
    End_Date DATE,
    Current_Strength INT DEFAULT 0,
    Batch_Status ENUM('upcoming', 'ongoing', 'completed', 'cancelled') DEFAULT 'upcoming',
    FOREIGN KEY (Course_Id)
        REFERENCES Courses (Course_Id),
    FOREIGN KEY (Faculty_id)
        REFERENCES Faculty (Faculty_Id)
);

# Create Table Batch_Enrollment 
CREATE TABLE Learner_Batch_Enrollment (
    Enrollment_Id INT PRIMARY KEY AUTO_INCREMENT,
    Learner_Id INT NOT NULL,
    Batch_Id INT NOT NULL,
    Fees_Paid DECIMAL(10 , 2 ) NOT NULL,
    Total_Fees DECIMAL(10 , 2 ) NOT NULL,
    Discount DECIMAL(10 , 2 ) DEFAULT 0,
    Enrollment_Status ENUM('pending', 'confirmed', 'cancelled') DEFAULT 'pending',
    FOREIGN KEY (Learner_Id)
        REFERENCES Learners (Learner_Id),
    FOREIGN KEY (Batch_Id)
        REFERENCES Batches (Batch_Id),
    UNIQUE KEY unique_enrollement (Learner_id , Batch_Id)
);

# Create Payments

# Create Table : Payments

CREATE TABLE Payments (
    Payment_Id INT PRIMARY KEY AUTO_INCREMENT,
    Enrollment_Id INT NOT NULL,
    Amount DECIMAL(10 , 2 ) NOT NULL,
    Payment_Date DATE,
    Payment_Mode ENUM('Cash', 'Card', 'Online', 'Cheque') DEFAULT 'Cash',
    Transaction_Id VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Enrollment_Id)
        REFERENCES Learner_Batch_Enrollment (Enrollment_Id)
);

# Create Table : Attendance
CREATE TABLE Attendance (
    Attendance_Id INT Primary Key AUTO_INCREMENT,
    Learner_Id INT NOT NULL,
    Batch_Id INT NOT NULL,
    class_date DATE,
    Attendance_Status ENUM('present', 'absent', 'leave') DEFAULT 'absent',
    FOREIGN KEY (Learner_Id)
        REFERENCES Learners (Learner_Id),
    FOREIGN KEY (Batch_Id)
        REFERENCES Batches (Batch_Id)
);