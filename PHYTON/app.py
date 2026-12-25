
from flask import Flask, render_template, request, redirect, session, send_file
import os
from database import connect_db

app = Flask(
    __name__,
    template_folder="../frontend",
    static_folder="../frontend",
    static_url_path=""
)

app.secret_key = "quiz_project_key"


@app.route("/")
def home():
    return render_template("index.html")


@app.route("/instructions")
def instructions():
    return render_template("instructions.html")


@app.route("/analytics")
def analytics():
    return render_template("analytics.html")


@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        name = request.form["student_name"]
        email = request.form["email"]

        connection = connect_db()
        cursor = connection.cursor()

        cursor.execute(
            "INSERT INTO Students (StudentName, Email) VALUES (%s, %s)",
            (name, email)
        )

        connection.commit()
        session["student_id"] = cursor.lastrowid

        cursor.close()
        connection.close()

        return redirect("/quiz")

    return render_template("register.html")


@app.route("/quiz", methods=["GET", "POST"])
def quiz():
    if "student_id" not in session:
        return redirect("/register")

    connection = connect_db()
    cursor = connection.cursor()

    if request.method == "POST":
        cursor.execute("SELECT QuestionID, CorrectAnswer FROM Questions")
        answers = cursor.fetchall()

        score = 0

        for question in answers:
            selected = request.form.get(str(question[0]))

            if selected == question[1]:
                score += 1

        cursor.execute(
            "SELECT QuizID FROM Quizzes WHERE QuizTitle = %s",
            ("Computer Science Basics",)
        )

        quiz_id = cursor.fetchone()[0]

        cursor.execute(
            "INSERT INTO Results (StudentID, QuizID, Score) VALUES (%s, %s, %s)",
            (session["student_id"], quiz_id, score)
        )

        connection.commit()
        cursor.close()
        connection.close()

        return render_template("result.html", score=score)

    cursor.execute(
        "SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD FROM Questions"
    )

    questions = cursor.fetchall()

    cursor.close()
    connection.close()

    return render_template("quiz.html", questions=questions)


@app.route("/chart")
def chart():
    chart_path = os.path.abspath(
        os.path.join(
            app.root_path,
            "..",
            "analytics",
            "quiz_performance.png"
        )
    )

    return send_file(chart_path)


if __name__ == "__main__":
    app.run(debug=True)
