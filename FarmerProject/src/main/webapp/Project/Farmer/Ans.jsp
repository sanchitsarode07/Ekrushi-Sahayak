<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Answer - CampusVoice Farmer</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f7f9fc;
        padding: 30px 50px;
    }

    h1 {
        text-align: center;
        color: #0072ff;
        margin-bottom: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    th {
        background: linear-gradient(90deg,#00c6ff,#0072ff);
        color: white;
        padding: 15px;
    }

    td {
        padding: 15px;
        border-bottom: 1px solid #eee;
    }

    tr:hover {
        background: #f1f7ff;
    }
</style>
</head>

<body>

<h1>Answer List</h1>

<table>
<thead>
<tr>
    <th>Farmer ID</th>
    <th>Question</th>
    <th>Answer</th>
    <th>Company</th>
    <th>Date</th>
</tr>
</thead>

<tbody>
<%

int fid= (int)session.getAttribute("fid");

Class.forName("com.mysql.jdbc.Driver");

String url = "jdbc:mysql://localhost:3306/FarmerPjsp";
String username = "root";
String pwd = "root";

Connection con = DriverManager.getConnection(url, username, pwd);

/* JOIN QUERY */

String sql =
"SELECT q.fid, q.question, a.answer, a.company, a.date " +
"FROM question q " +
"INNER JOIN answer a ON q.qid = a.qid " +
"WHERE q.fid = ?";


PreparedStatement pst = con.prepareStatement(sql);
pst.setInt(1, fid);
ResultSet rs = pst.executeQuery();

while(rs.next()) {
%>
<tr>
    <td><%= rs.getInt("fid") %></td>
    <td><%= rs.getString("question") %></td>
    <td><%= rs.getString("answer") %></td>
    <td><%= rs.getString("company") %></td>
    <td><%= rs.getString("date") %></td>
</tr>
<%
}

rs.close();
pst.close();
con.close();
%>
</tbody>
</table>

</body>
</html>
