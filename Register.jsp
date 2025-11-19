<%@ page import="java.sql.*, java.io.*, javax.servlet.http.Part" %>
<%@ page import="javax.servlet.annotation.MultipartConfig" %>
<jsp:directive.page contentType="text/html;charset=UTF-8" %>

<%@ page import="java.util.*" %>
<jsp:include page="dbConnection.jsp" />

<%
    // Form fields
    String sic = request.getParameter("id");
    String name = request.getParameter("name");
    String password = request.getParameter("password");
    String email = request.getParameter("email");
    String age = request.getParameter("age");
    String gender = request.getParameter("gender");
    String collegeAddress = request.getParameter("collegeAddress");
    String branch = request.getParameter("branch");

    String[] skillsArray = request.getParameterValues("technicalSkills");
    String skills = (skillsArray != null) ? String.join(", ", skillsArray) : "";

    // File upload handling
    Part filePart = request.getPart("resume"); 
    String fileName = filePart.getSubmittedFileName();
    String uploadPath = application.getRealPath("") + File.separator + "uploads";

    File uploadDir = new File(uploadPath);
    if (!uploadDir.exists()) uploadDir.mkdir();

    String resumePath = uploadPath + File.separator + fileName;
    filePart.write(resumePath);  // Save file physically

    try {
        Connection con = (Connection) session.getAttribute("dbConnection");

        if (con != null) {
            String query = "INSERT INTO users (sic, name, password, email, age, gender, college_address, branch, skills, resume_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, sic);
            ps.setString(2, name);
            ps.setString(3, password);  // should hash
            ps.setString(4, email);
            ps.setInt(5, (age != null && !age.isEmpty()) ? Integer.parseInt(age) : 0);
            ps.setString(6, gender);
            ps.setString(7, collegeAddress);
            ps.setString(8, branch);
            ps.setString(9, skills);
            ps.setString(10, "uploads/" + fileName); // Save path in DB, not actual file

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<script>alert('Registration successful! Please log in.'); window.location.href='Login.html';</script>");
            } else {
                out.println("<script>alert('Registration failed! Try again.'); window.location.href='RegisterError.jsp';</script>");
            }
        } else {
            out.println("Database connection not found.");
        }
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>
