<%@ page import="java.sql.*, com.user.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="css/style.css">
<title>Update User</title>
</head>

<body>

<h2 style="text-align:center;">Update User</h2>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
ps.setInt(1,id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<form action="UpdateServlet" method="post">

    <input type="hidden" name="id" value="<%=rs.getInt(1)%>">

    Name
    <input type="text" name="name" value="<%=rs.getString(2)%>">

    Email
    <input type="text" name="email" value="<%=rs.getString(3)%>">

    Password
    <input type="text" name="password" value="<%=rs.getString(4)%>">

    <input type="submit" value="Update">

</form>

</body>
</html>