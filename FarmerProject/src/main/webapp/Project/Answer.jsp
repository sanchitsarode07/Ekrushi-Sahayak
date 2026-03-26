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
   /* ================================
   e-KRISHI SAHAYAK – GLOBAL STYLE
   ================================ */

:root {
    --primary: #2e7d32;       /* Dark Green */
    --secondary: #66bb6a;     /* Light Green */
    --accent: #aed581;       /* Soft Green */
    --danger: #e53935;       /* Red */
    --bg: #f3f7f3;           /* Light natural background */
    --card: #ffffff;
    --text: #2f3e2f;
    --muted: #6b8e6b;
}

/* Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Body */
body {
    font-family: 'Poppins', sans-serif;
    background: var(--bg);
    color: var(--text);
    line-height: 1.6;
}

/* ================= HEADER ================= */
header {
    background: linear-gradient(90deg, var(--primary), var(--secondary));
    padding: 18px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 5px 15px rgba(0,0,0,0.15);
}

.logo {
    font-size: 28px;
    font-weight: 700;
    color: white;
    text-decoration: none;
}

nav a {
    color: white;
    margin-left: 25px;
    text-decoration: none;
    font-weight: 500;
    transition: opacity 0.3s ease;
}

nav a:hover {
    opacity: 0.8;
}

/* ================= PAGE TITLE ================= */
h1, h2 {
    text-align: center;
    margin: 30px 0;
    color: var(--primary);
}

/* ================= CARD ================= */
.card {
    background: var(--card);
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    margin-bottom: 30px;
}

/* ================= TABLE ================= */
table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 12px;
}

thead th {
    background: linear-gradient(90deg, var(--primary), var(--secondary));
    color: white;
    padding: 15px;
    text-align: left;
    border-radius: 10px 10px 0 0;
}

tbody tr {
    background: var(--card);
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    transition: transform 0.2s ease;
    border-radius: 10px;
}

tbody tr:hover {
    transform: translateY(-3px);
}

tbody td {
    padding: 15px;
}

/* ================= BUTTONS ================= */
.btn {
    padding: 8px 18px;
    border-radius: 25px;
    border: none;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.btn-primary {
    background: var(--primary);
    color: white;
}

.btn-primary:hover {
    background: #1b5e20;
}

.btn-danger {
    background: var(--danger);
    color: white;
}

.btn-danger:hover {
    background: #b71c1c;
}

/* ================= FORM ================= */
input, textarea, select {
    width: 100%;
    padding: 12px 15px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #cfd8dc;
    font-family: 'Poppins', sans-serif;
}

input:focus, textarea:focus, select:focus {
    outline: none;
    border-color: var(--primary);
}

/* ================= FOOTER ================= */
footer {
    background: var(--primary);
    color: white;
    text-align: center;
    padding: 15px;
    margin-top: 40px;
}

/* ================= RESPONSIVE ================= */
@media (max-width: 768px) {
    header {
        flex-direction: column;
        gap: 10px;
    }

    nav a {
        margin-left: 15px;
    }
}

    </style>
</head>
<body>
 <%@ include file="Header.jsp" %>




<%

String qid=request.getParameter("qid");

Class.forName("com.mysql.jdbc.Driver");


String url = "jdbc:mysql://localhost:3306/FarmerPjsp";


String username="root";
String pwd="root";
Connection con = DriverManager.getConnection(url, username, pwd);


String query="select * from  question where qid=?";


PreparedStatement pst= con.prepareStatement(query);

pst.setString(1, qid);


ResultSet rs =pst.executeQuery();

while(rs.next()){
	%>
	
	  <form action="Admin/AnsSuccess.jsp" method="post" >
	  <input type="hidden" name="qid" value="<%= rs.getString("qid") %>">
	  
	 <label for="question">Question :</label>
    <input type="text" id="question" name="question" value="<%= rs.getString("question")%>" required>
    
    <label for="category">Category :</label>
    <input type="text" id="category" name="category" value="<%= rs.getString("category")%>" required>
     
     <label for="date">Date And Time :</label>
    <input type="text" id="date" name="date" value="<%= rs.getString("date")%>" required>
    
     <label for="company">Company/Expert :</label>
      <input type="text" id="company" name="company" placeholder="Enter your company name" required />
     
     <label for="answer">Answer :</label>
      <input type="text" id="answer" name="answer" placeholder="Enter your answer" required />

     <button type="submit" class="btn-submit">Submit</button>

    

    </form>
     
    
 
	<% 
}

%>


</body>
</html>