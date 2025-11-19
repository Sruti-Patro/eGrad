<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*" %>
<% // Check if the user is logged in
    if (session.getAttribute("username") == null) {
      response.sendRedirect("Login.jsp");
      return; // Ensure further code is not executed
    }
    // Connect to the database and fetch the subjects
    Connection con =null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    List<String>  subjects = new ArrayList<>();
    try {
      String dbURL =  "jdbc:mysql://localhost:3307/egrad";
      String dbUsername = "root";
      String  dbPassword = "";
      con = DriverManager.getConnection(dbURL, dbUsername,  dbPassword); // Query to get available subjects 
      String sql = "SELECT DISTINCT  subject FROM questions";
      ps = con.prepareStatement(sql);
      rs =  ps.executeQuery();
      while (rs.next()) {
        subjects.add(rs.getString("subject"));
      }
    } catch (SQLException e) {
        out.println("Database error: " + e.getMessage());
    } finally {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if  (con != null) con.close();
        } catch (SQLException e) {
            out.println("Error closing resources: " + e.getMessage());
        }
    }
%>

  <!DOCTYPE html>
  <html lang="en">
    <head>
      <meta charset="UTF-8" />
      <meta name="viewport" content="width=device-width, initial-scale=1.0" />
      <title>Select Subject | e-GRAD Portal</title>
      <style>
        body {
          font-family: "Roboto", sans-serif;
          background-color: #f4f7f6;
          display: flex;
          justify-content: center;
          align-items: center;
          height: 100vh;
          margin: 0;
        }

        .container {
          background-color: #fff;
          padding: 40px;
          border-radius: 10px;
          box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
          width: 400px;
          text-align: center;
        }

        h2 {
          color: #333;
        }

        select {
          width: 100%;
          padding: 10px;
          margin: 20px 0;
          font-size: 16px;
          border-radius: 5px;
          border: 1px solid #ccc;
        }

        button {
          padding: 15px 20px;
          background-color: #0d5249;
          color: white;
          border: none;
          border-radius: 5px;
          font-size: 18px;
          cursor: pointer;
          width: 100%;
          transition: background-color 0.3s ease;
        }

        button:hover {
          background-color: #ffcc00;
          color: #1c5412;
        }
      </style>
    </head>
    <body>
      <div class="container">
        <h2>Select a Subject to Begin the Quiz</h2>
        <form action="QuizAction.jsp" method="get">
          <select name="subject" required>
            <option value="">Select Subject</option>
            <% for (String subject : subjects) { %>
            <option value="<%= subject %>"><%= subject %></option>
            <% } %>
          </select>
          <button type="submit">Start Quiz</button>
        </form>
      </div>
      <script>
        document.addEventListener("DOMContentLoaded", function () {
          const username = sessionStorage.getItem("username");

          // Redirect to index.html if the user is not logged in
          if (!username) {
            window.location.href = "index.html";
          }
        });
      </script>
    </body>
  </html>
</String>
