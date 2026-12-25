from database import connect_db

connection = connect_db()
cursor = connection.cursor()

# Student registration
name = input("Enter your name: ")
email = input("Enter your email: ")

cursor.execute(
    "INSERT INTO Students (StudentName, Email) VALUES (%s, %s)",
    (name, email)
)

connection.commit()
student_id = cursor.lastrowid

# Get quiz ID
cursor.execute(
    "SELECT QuizID FROM Quizzes WHERE QuizTitle = %s",
    ("Computer Science Basics",)
)

quiz_id = cursor.fetchone()[0]

# Start quiz
cursor.execute("SELECT * FROM Questions")
questions = cursor.fetchall()

score = 0

for question in questions:
    print("\n" + question[2])
    print("A.", question[3])
    print("B.", question[4])
    print("C.", question[5])
    print("D.", question[6])

    answer = input("Enter your answer (A/B/C/D): ").upper()

    if answer == question[7]:
        score += 1

print("\nQuiz completed!")
print("Your score:", score, "/", len(questions))

# Save result
cursor.execute(
    "INSERT INTO Results (StudentID, QuizID, Score) VALUES (%s, %s, %s)",
    (student_id, quiz_id, score)
)

connection.commit()

print("Your result has been saved in the database!")

cursor.close()
connection.close()