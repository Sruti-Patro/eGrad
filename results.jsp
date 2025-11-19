<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    Map<String, String[]> userAnswers = request.getParameterMap();
    List<Map<String, String>> questions = (List<Map<String, String>>) session.getAttribute("questions");
    int correctCount = 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Results</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            color: #f4f4f4;
            padding: 20px;
            line-height: 1.6;
            background: url('./assets/preview.jpg');
        }
        .question {
            background-color: #353333be;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 15px;
            padding: 15px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .question h4 {
            margin: 0;
            margin-bottom: 10px;
            font-size: 18px;
        }
        .correct {
            color: green;
            font-weight: bold;
        }
        .incorrect {
            color: red;
            font-weight: bold;
        }
        .retry-btn, .home-btn {
            background-color: #28a745;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 18px;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }
        .retry-btn:hover, .home-btn:hover {
            background-color: #218838;
        }
        .centt {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 2rem;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <h1>Quiz Results</h1>
    <p>Total Questions: <%= questions.size() %></p>
    <p>Correct Answers: <%= correctCount %></p>

    <% for (Map<String, String> question : questions) {
        String questionId = question.get("id");
        String userAnswer = userAnswers.get("question_" + questionId) != null ? userAnswers.get("question_" + questionId)[0] : "Not Attempted";
        String correctAnswer = question.get("correct_option");

        if (userAnswer.equals(correctAnswer)) {
            correctCount++;
        }
    %>
        <div class="question">
            <h4>Question: <%= question.get("text") %></h4>
            <p>Your Answer: <span class="<%= userAnswer.equals(correctAnswer) ? "correct" : "incorrect" %>"><%= userAnswer %></span></p>
            <p>Correct Answer: <%= correctAnswer %></p>
        </div>
    <% } %>

    <p>Final Score: <%= correctCount %> / <%= questions.size() %></p>

    <div class="centt">
        <button class="retry-btn" onclick="retry()">Retry Quiz</button>
        <button class="home-btn" onclick="home()">Home</button>
    </div>
</body>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const username = sessionStorage.getItem("username");

        // Redirect to index.html if the user is not logged in
        if (!username) {
            window.location.href = "index.html";
        }
    });
    function home() {
        window.location.href = "home.html";
    }
    function retry() {
        window.location.href = "Quiz.jsp";
    }
</script>
</html>