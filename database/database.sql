
CREATE DATABASE OnlineQuizDB;

USE OnlineQuizDB;

CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentName VARCHAR(100),
    Email VARCHAR(100)
);

CREATE TABLE Quizzes (
    QuizID INT AUTO_INCREMENT PRIMARY KEY,
    QuizTitle VARCHAR(100),
    TotalMarks INT
);

CREATE TABLE Questions (
    QuestionID INT AUTO_INCREMENT PRIMARY KEY,
    QuizID INT,
    QuestionText VARCHAR(255),
    OptionA VARCHAR(100),
    OptionB VARCHAR(100),
    OptionC VARCHAR(100),
    OptionD VARCHAR(100),
    CorrectAnswer CHAR(1),
    FOREIGN KEY (QuizID) REFERENCES Quizzes(QuizID)
);

CREATE TABLE Results (
    ResultID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    QuizID INT,
    Score INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (QuizID) REFERENCES Quizzes(QuizID)
);

INSERT INTO Quizzes (QuizTitle, TotalMarks)
VALUES ('Computer Science Basics', 5);

INSERT INTO Questions
(QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer)
VALUES
(1, 'What does CPU stand for?', 'Central Processing Unit', 'Computer Personal Unit', 'Central Program Utility', 'Control Processing User', 'A'),

(1, 'Which language is used to structure web pages?', 'Python', 'HTML', 'C++', 'Java', 'B'),

(1, 'Which is an input device?', 'Monitor', 'Printer', 'Keyboard', 'Speaker', 'C'),

(1, 'What does RAM stand for?', 'Read Access Memory', 'Random Access Memory', 'Run Active Memory', 'Ready Application Memory', 'B'),

(1, 'Which number system uses only 0 and 1?', 'Decimal', 'Hexadecimal', 'Octal', 'Binary', 'D');
