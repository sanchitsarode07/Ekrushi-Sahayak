<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Farmer Dashboard - e-Krushi Sahayak</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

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

<header>
    <a class="logo" href="#">e-Krushi Sahayak</a>
    <nav>
        <a href="FarmerHome.jsp">Home</a>
        <a href="Farmerprofile.jsp">View Profile</a>
        <a href="MyComplaints">My Question</a>
        <a href="../Home.jsp">Logout</a>

    </nav>
</header>

<main>
    <h2>Welcome, <%= session.getAttribute("name") %>!</h2>
    <div class="card-container">
        <div class="card">
            <h3>Ask New Question</h3>
            <p>Report any academic or facility-related issues quickly.</p>
            <a href="FarmerQue.jsp">Ask Question</a>
        </div>
        <div class="card">
            <h3>Track Question</h3>
            <p>View the status of your submitted complaints in one place.</p>
            <a href="QueStatus.jsp">View Status</a>

        </div>
        <div class="card">
            <h3>Profile Settings</h3>
            <p>Update your email, password, or personal information.</p>
            <a href="Farmerprofile.jsp">View Profile</a>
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
