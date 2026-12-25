
import os
import sys
import matplotlib.pyplot as plt

# Find the main project folder
project_folder = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Connect to the database
sys.path.insert(0, os.path.join(project_folder, "backend"))
from database import connect_db

connection = connect_db()
cursor = connection.cursor()

# Get average scores for each quiz
cursor.execute("""
    SELECT Quizzes.QuizTitle, AVG(Results.Score)
    FROM Results
    INNER JOIN Quizzes
    ON Results.QuizID = Quizzes.QuizID
    GROUP BY Quizzes.QuizID, Quizzes.QuizTitle
""")

average_data = cursor.fetchall()

# Get the number of students who passed and failed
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
axes[0].tick_params(axis="x", rotation=30)

# Passed and failed chart
labels = [row[0] for row in pass_data]
counts = [row[1] for row in pass_data]

axes[1].bar(labels, counts)
axes[1].set_title("Students Passed and Failed")
axes[1].set_ylabel("Number of Students")

plt.tight_layout()

# Save to the exact analytics folder
chart_path = os.path.join(
    project_folder,
    "analytics",
    "quiz_performance.png"
)

plt.savefig(chart_path)
plt.close()

cursor.close()
connection.close()

print("Chart updated successfully!")
print("Saved at:", chart_path)
