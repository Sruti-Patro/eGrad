<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3307/egrad", "root", "");
        session.setAttribute("dbConnection", con); // Save connection to session
    } catch (Exception e) {
        out.println("Database Connection Error: " + e.getMessage());
    }
%>
