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
String name=request.getParameter("name");
String number=request.getParameter("number");
String location=request.getParameter("location");
String password=request.getParameter("password");

Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/farmerpjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="insert into details(name,number,location,password) values(?,?,?,?)";
PreparedStatement pst= con.prepareStatement(query);
pst.setString(1, name);
pst.setString(2, number);
pst.setString(3, location);
pst.setString(4, password); 

int n=pst.executeUpdate();
if(n>0){
	
	%>
	<script >
	alert("Register Successfully");
	window.location="Login.jsp";
	
	</script>
	<% 
}
else{
	%>
	<script >
	alert("Registraion UnSuccessfull");
	window.location="Register.jsp";
	</script>
	<% 
}

con.close();

%>
</body>
</html>