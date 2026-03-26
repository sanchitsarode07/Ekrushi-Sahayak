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
String qid = request.getParameter("qid");
String answer=request.getParameter("answer");
String company=request.getParameter("company");

if(qid == null || answer == null || company == null){
    out.println("Invalid request data");
    return;
}

try{
Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/FarmerPjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="insert into answer(qid,answer,company) values(?,?,?)";
PreparedStatement pst= con.prepareStatement(query);
pst.setString(1, qid);
pst.setString(2, answer);
pst.setString(3, company);
 

int n=pst.executeUpdate();
if(n>0){
	
	%>
	<script >
	alert("Answered Submited");
	window.location="ViewAns.jsp";
	
	</script>
	<% 
}
else{
	%>
	<script >
	alert("Answer Not Submited");
	window.location="../Answer.jsp";
	</script>
	<% 
}


con.close();}
catch(Exception e){
    e.printStackTrace();
}

%>
</body>
</html>