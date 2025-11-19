<%@ page import="java.sql.*" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="dbConnection.jsp" />

<%
    String name = request.getParameter("name");
    String password = request.getParameter("password");
    String email = request.getParameter("email");

    try {
        Connection con = (Connection) session.getAttribute("dbConnection");
        if (con != null) {
            String query = "SELECT * FROM users WHERE name = ? AND password = ?";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, password);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                // Set session attributes on successful login
                session.setAttribute("username", rs.getString("name"));
                session.setAttribute("email", rs.getString("email"));
                
                // Set sessionStorage items on the client side (JavaScript)
                out.println("<script>");
                out.println("sessionStorage.setItem('username', '" + rs.getString("name") + "');");
                out.println("sessionStorage.setItem('email', '" + rs.getString("email") + "');");
                out.println("window.location.href = 'home.html';");  // Redirect to home page
                out.println("</script>");
            } else {
                out.println("<script>alert('Invalid credentials! Try again.');</script>");
                response.sendRedirect("LoginError.jsp");
            }
        } else {
            out.println("Database connection not found.");
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
