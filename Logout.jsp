<%
    session.invalidate(); // End the session
    out.println("<script>
                    alert('You have been logged out successfully.');
                    window.location.href='index.html';
                </script>");
%>
