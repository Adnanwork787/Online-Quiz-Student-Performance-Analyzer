import sys
sys.path.append("backend")

from database import connect_db
import matplotlib.pyplot as plt

connection = connect_db()

cursor = connection.cursor()

# Get average scores for each quiz
cursor.execute("""
    SELECT Quizzes.QuizTitle, AVG(Results.Score)
    FROM Results
    INNER JOIN Quizzes
    ON Results.QuizID = Quizzes.QuizID
    GROUP BY Quizzes.QuizTitle
""")

average_data = cursor.fetchall()

# Get number of students who passed and failed
cursor.execute("""
    SELECT
        CASE
            WHEN Score >= 3 THEN 'Passed'
            ELSE 'Failed'
        END,
        COUNT(*)
    FROM Results
    GROUP BY
        CASE
            WHEN Score >= 3 THEN 'Passed'
            ELSE 'Failed'
        END
""")

pass_data = cursor.fetchall()

# Create two charts
fig, axes = plt.subplots(1, 2, figsize=(12, 5))

# Average scores chart
quiz_names = [row[0] for row in average_data]
average_scores = [float(row[1]) for row in average_data]

axes[0].bar(quiz_names, average_scores)
axes[0].set_title("Average Quiz Scores")
axes[0].set_ylabel("Average Score")

# Pass and fail chart
labels = [row[0] for row in pass_data]
counts = [row[1] for row in pass_data]

axes[1].bar(labels, counts)
axes[1].set_title("Students Passed and Failed")
axes[1].set_ylabel("Number of Students")

plt.tight_layout()
plt.savefig("analytics/quiz_performance.png")
plt.show()

cursor.close()
connection.close()