<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - CampusVoice</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: #f4f9ff;
            color: #333;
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
            font-size: 26px;
            font-weight: bold;
            text-decoration: none;
            color: white;
        }

        nav a {
            color: white;
            margin-left: 30px;
            text-decoration: none;
            font-weight: 500;
        }

        nav a:hover {
            text-decoration: underline;
        }

        main {
            padding: 40px;
            max-width: 1000px;
            margin: auto;
        }

        h2 {
            color: #0072ff;
            margin-bottom: 30px;
        }

        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 25px 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
            transition: 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        }

        .card h3 {
            margin-bottom: 10px;
            color: #0072ff;
        }

        .card p {
            font-size: 0.95rem;
            color: #555;
        }

        .card a {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: #00c6ff;
            color: white;
            border-radius: 25px;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .card a:hover {
            background: #0072ff;
        }

        footer {
            margin-top: 40px;
            background: #0072ff;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

<header>
    <a class="logo" href="#">CampusVoice</a>
    <nav>
        <a href="AdminHome.jsp">Home</a>
        <a href="StuList.jsp">View Profile</a>
        
        <a href="../Home.jsp">Logout</a>

    </nav>
</header>

<main>
    <h2>Welcome, Admin</h2>
    <div class="card-container">
    
        <div class="card">
            <h3>Farmer List</h3>
            <p>Update your email, password, or personal information.</p>
            <a href="FList.jsp">Farmer List</a>
        </div>
        
        <div class="card">
            <h3>See Question</h3>
            <p>View the status of your submitted complaints in one place.</p>
            <a href="QueList.jsp">View Question</a>

        </div>
       
        <div class="card">
            <h3>See Answer</h3>
            <p>View the status of your submitted complaints in one place.</p>
            <a href="ViewAns.jsp">View Answer</a>

        </div>
       
        <div class="card">
            <h3>Need Help?</h3>
            <p>Contact support or view FAQs about how the platform works.</p>
            <a href="#">Get Support</a>
        </div>
    </div>
</main>


</body>
</html>
