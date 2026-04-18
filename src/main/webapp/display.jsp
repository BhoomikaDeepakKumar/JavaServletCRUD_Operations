<%@ page import="java.util.*, com.user.model.User" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Users</title>

<!-- CSS LINK -->
<link rel="stylesheet" href="css/style.css">

</head>

<body>

<h2 style="text-align:center;">All Users</h2>

<div class="container">

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Action</th>
</tr>

<%
List<User> list = (List<User>)request.getAttribute("list");

if(list != null){
    for(User u : list){
%>

<tr>
    <td><%=u.getId()%></td>
    <td><%=u.getName()%></td>
    <td><%=u.getEmail()%></td>

    <td>
        <a class="action edit" href="update.jsp?id=<%=u.getId()%>">Edit</a>
        <a class="action delete" href="DeleteServlet?id=<%=u.getId()%>">Delete</a>
    </td>
</tr>

<%
    }
}
%>

</table>

</div>

</body>
</html>