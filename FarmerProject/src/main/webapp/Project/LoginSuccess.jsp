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

String number=request.getParameter("number");

String password=request.getParameter("password");

Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/FarmerPjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="select * from Details where number=? and  password=?";
PreparedStatement pst= con.prepareStatement(query);

pst.setString(1, number);

pst.setString(2, password); 

ResultSet rs =pst.executeQuery();
if(rs.next()){
	int fid = rs.getInt("fid");
	String name = rs.getString("name");
	String Pnumber = rs.getString("number");
	String location = rs.getString("location");
	String Upassword = rs.getString("password");
	
	session.setAttribute("fid", fid);
	session.setAttribute("name", name);
	session.setAttribute("number", Pnumber);
	session.setAttribute("location", location);
	session.setAttribute("password", Upassword);
	
	%>
	<script >
	alert("valid username or password");
	window.location="Farmer/FarmerHome.jsp";
	
	</script>
	<% }
else{
	%>
	<script >
	alert("Invalid username or password");
	window.location="Login.jsp";
	</script>
	<% 
}
con.close();

%>
</body>
</html>