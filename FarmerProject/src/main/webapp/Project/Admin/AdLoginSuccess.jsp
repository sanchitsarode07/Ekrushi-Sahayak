<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%

String email=request.getParameter("email");

String password=request.getParameter("password");

if(email.equals("admin@gmail.com") && password.equals("admin")){
	%>
	<script >
	alert("Valid Admin");
	window.location="AdminHome.jsp";
	
	</script>
	<%
}
else{
	%>
	<script >
	alert("InValid Username Or Password");
	window.location="AdminLogin.jsp";
	
	</script>
	<%
}
%>

</body>
</html>