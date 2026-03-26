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
int fid= (int)session.getAttribute("fid");
String category=request.getParameter("category");
String question=request.getParameter("question");


Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/FarmerPjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="insert into question(fid,category,question) values(?,?,?)";
PreparedStatement pst= con.prepareStatement(query);
pst.setInt(1, fid);
pst.setString(2, category);
pst.setString(3, question);


int n=pst.executeUpdate();
if(n>0){
	
	%>
	<script >
	alert("Register Successfully");
	window.location="FarmerQue.jsp";
	
	</script>
	<% 
}
else{
	%>
	<script >
	alert("Registraion UnSuccessfull");
	window.location="FarmerQue.jsp";
	</script>
	<% 
}

con.close();

%>
</body>
</html>