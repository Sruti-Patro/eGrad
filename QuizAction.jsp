<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>

<%
    // Retrieve the selected subject from the query parameter
    String subject = request.getParameter("subject");
    
    if (subject == null || subject.isEmpty()) {
        response.sendRedirect("quiz.jsp");
    }

    // Fetch questions for the selected subject
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    List<Map<String, String>> questions = new ArrayList<>();

    try {
        String dbURL = "jdbc:mysql://localhost:3307/egrad";
        String dbUsername = "root";
        String dbPassword = "";
        con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);

        // Query to get questions based on the selected subject
        String sql = "SELECT * FROM questions WHERE subject = ?";
        ps = con.prepareStatement(sql);
        ps.setString(1, subject);
        rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, String> question = new HashMap<>();
            question.put("id", String.valueOf(rs.getInt("id")));
            question.put("text", rs.getString("question"));
            question.put("a", rs.getString("option_a"));
            question.put("b", rs.getString("option_b"));
            question.put("c", rs.getString("option_c"));
            question.put("d", rs.getString("option_d"));
            question.put("correct_option", rs.getString("correct_option"));
            questions.add(question);
        }
    } catch (SQLException e) {
        out.println("Database error: " + e.getMessage());
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            out.println("Error closing resources: " + e.getMessage());
        }
    }

    // Store questions in session for later processing
    session.setAttribute("questions", questions);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Quiz - <%= subject %> | e-GRAD Portal</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #e9ecef;
            color: #495057;
            margin: 0;
            padding: 20px;
        }

        .quiz-container {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            max-width: 800px;
            margin: 0 auto;
        }

        .question {
            margin-bottom: 40px;
        }

        .options input[type="radio"] {
            margin-right: 10px;
        }

        button[type="submit"] {
            background-color: #28a745;
            color: white;
            padding: 15px;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            cursor: pointer;
            width: 100%;
            margin-top: 20px;
        }
        h1{
            text-align: center;
        }
    </style>
</head>
<body>
    <h1>Quiz on <%= subject %></h1>

    <div class="quiz-container">
        <form action="results.jsp" method="post">
            <% 
                int questionNumber = 1;
                for (Map<String, String> question : questions) {
                    String id = question.get("id");
                    String text = question.get("text");
                    String optionA = question.get("a");
                    String optionB = question.get("b");
                    String optionC = question.get("c");
                    String optionD = question.get("d");
            %>
                <div class="question">
                    <p>Question <%= questionNumber++ %></p>
                    <h3><%= text %></h3>
                    <div class="options">
                        <input type="radio" name="question_<%= id %>" value="a" id="q_<%= id %>_a">
                        <label for="q_<%= id %>_a"><%= optionA %></label><br>
                        <input type="radio" name="question_<%= id %>" value="b" id="q_<%= id %>_b">
                        <label for="q_<%= id %>_b"><%= optionB %></label><br>
                        <input type="radio" name="question_<%= id %>" value="c" id="q_<%= id %>_c">
                        <label for="q_<%= id %>_c"><%= optionC %></label><br>
                        <input type="radio" name="question_<%= id %>" value="d" id="q_<%= id %>_d">
                        <label for="q_<%= id %>_d"><%= optionD %></label><br>
                    </div>
                </div>
            <% } %>

            <button type="submit">Submit Quiz</button>
        </form>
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
</script>
</html>
