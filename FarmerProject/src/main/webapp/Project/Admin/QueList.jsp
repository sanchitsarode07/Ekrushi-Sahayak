<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Que List - CampusVoice Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">

    <style>
        /* Reset and base */
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: #f7f9fc;
            margin: 0;
            padding: 30px 50px;
            color: #2c3e50;
        }

        header {
    background: linear-gradient(90deg, #00c6ff, #0072ff);
    padding: 20px 40px;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 28px;
    font-weight: 700;
    color: white;
    text-decoration: none;
}

nav a {
    color: white;
    font-weight: 500;
    margin-left: 25px;
    text-decoration: none;
    transition: color 0.3s ease;
}

nav a:hover {
    color: #b3d9ff;
    text-decoration: underline;
}


        h1 {
            text-align: center;
            font-weight: 700;
            color: #0072ff;
            margin-bottom: 40px;
            letter-spacing: 1.5px;
        }

        table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 10px;
            background: transparent;
        }

        thead tr th {
            background: linear-gradient(90deg, #00c6ff, #0072ff);
            color: white;
            font-weight: 700;
            padding: 15px 20px;
            text-align: left;
            border-radius: 8px 8px 0 0;
            user-select: none;
        }

        tbody tr {
            background: white;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            border-radius: 8px;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        tbody tr:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }

        tbody tr td {
            padding: 15px 20px;
            vertical-align: middle;
            border-bottom: none;
        }

        tbody tr td:first-child {
            font-weight: 600;
            color: #0072ff;
        }

        .delete-form {
            margin: 0;
        }

        .delete-btn {
            background-color: #ff4c4c;
            border: none;
            color: white;
            padding: 8px 18px;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
            font-size: 0.9rem;
            box-shadow: 0 4px 8px rgba(255, 76, 76, 0.3);
        }

        .delete-btn:hover {
            background-color: #cc0000;
            box-shadow: 0 6px 12px rgba(204, 0, 0, 0.5);
        }

        /* Responsive tweaks */
        @media (max-width: 768px) {
            body {
                padding: 20px;
            }
            table, thead, tbody, th, td, tr {
                display: block;
            }
            thead tr {
                display: none;
            }
            tbody tr {
                margin-bottom: 20px;
                box-shadow: none;
                border-radius: 0;
                background: #fff;
                padding: 15px;
            }
            tbody tr td {
                padding-left: 50%;
                position: relative;
                text-align: right;
                border-bottom: 1px solid #eee;
            }
            tbody tr td::before {
                content: attr(data-label);
                position: absolute;
                left: 20px;
                width: 45%;
                padding-left: 15px;
                font-weight: 600;
                text-align: left;
                color: #0072ff;
            }
            .delete-btn {
                width: 100%;
                padding: 10px 0;
            }
        }
    </style>
</head>
<body>

<h1>Question List</h1>

<table>
    <thead>
        <tr>
            <th>Farmer_Id</th>
            
            <th>Que_id</th>
            <th>Category</th>
            <th>Question</th>
            <th>Status</th>
            <th>Answer</th>
        </tr>
    </thead>
<%


Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/FarmerPjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="select * from  question";

PreparedStatement pst= con.prepareStatement(query);




ResultSet rs =pst.executeQuery();

while(rs.next()){
	%>
	<tr>
    <td ><%= rs.getInt("fid")%></td>
      <td ><%= rs.getInt("qid")%></td>
      <td ><%= rs.getString("category")%></td>
       <td ><%= rs.getString("question")%></td>
       <td ><%= rs.getString("status")%></td>
    <td ><form class="delete-form" action="../Answer.jsp" method="post" 
                          onsubmit="return confirm('Are you sure you want to answer this student?');">
                      <input type="hidden" name="qid" value="<%= rs.getString("qid") %>">


                        <button type="submit" class="delete-btn">Answer</button>
                    </form></td>
        
    </tr>
	<% 
}

%>

</table>
</body>
</html>