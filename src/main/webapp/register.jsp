<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="css/style.css">
<script src="js/validation.js"></script>
<title>Register</title>
</head>

<body>

<h2 style="text-align:center;">Register User</h2>

<form action="RegisterServlet" method="post" onsubmit="return validate()">

    <label for="name">Name</label>
    <input type="text" id="name" name="name">

    <label for="email">Email</label>
    <input type="text" id="email" name="email">

    <label for="password">Password</label>
    <input type="password" id="password" name="password">

    <input type="submit" value="Register">

</form>

</body>
</html>