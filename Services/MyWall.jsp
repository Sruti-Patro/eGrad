<%@ page import="java.sql.*" %>
<%@ page contentType="application/json;charset=UTF-8" %>
<%
    // Use a standard Java String variable to build the JSON response
    String jsonResponse = "";
    String username = request.getParameter("username");

    if(username != null && !username.isEmpty()){
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        // **START OF DATABASE LOGIC**
        try {
            String dbURL ="jdbc:mysql://localhost:3307/egrad";
            String dbUsername = "root";
            String dbPassword = "";
            con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);
            
            String sql = "SELECT profile_picture FROM users WHERE username =?";
            ps = con.prepareStatement(sql);
            ps.setString(1, username);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                String profilePicture = rs.getString("profile_picture");
                
                // *** ALTERNATIVE: MANUAL JSON CONSTRUCTION ***
                // Build a successful JSON response string
                jsonResponse = "{ \"profilePicture\": \"" + (profilePicture != null ? profilePicture : "") + "\" }";
                
            } else {
                 // User not found - still return a valid JSON object with an empty profile picture
                jsonResponse = "{ \"profilePicture\": \"\" }";
            }
        } catch (SQLException e) {
            // *** ALTERNATIVE: MANUAL JSON CONSTRUCTION FOR ERROR ***
            // Build an error JSON response string. We escape the quotes inside the message.
            jsonResponse = "{ \"error\": \"Database error: " + e.getMessage().replace("\"", "\\\"") + "\" }";
            
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                // If closing resources fails, try to update the error message in the JSON
                if (jsonResponse.isEmpty() || jsonResponse.contains("\"profilePicture\"")) {
                    jsonResponse = "{ \"error\": \"Error closing resources: " + e.getMessage().replace("\"", "\\\"") + "\" }";
                }
            }
        }
        // **END OF DATABASE LOGIC**

    } else {
        // *** ALTERNATIVE: MANUAL JSON CONSTRUCTION ***
        jsonResponse = "{ \"error\": \"Invalid or missing username.\" }";
    }
    
    // Print the manually constructed JSON string
    out.print(jsonResponse);
%>
