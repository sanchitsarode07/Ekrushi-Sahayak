<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>e-Krushi Sahayak - Registration</title>


  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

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

  <main>
    <h1>Farmer Registration</h1>
    <form action="RegSuccess.jsp" method="post">

      <label for="name">Full Name</label>
      <input type="text" id="name" name="name" placeholder="Enter your full name" required />

      <label for="number">Mobile Number</label>
      <input type="text" id="number" name="number" placeholder="Enter your Mobile Number" required />

     
      
      <label for="location">Location/Address</label>
      <input type="text" id="location" name="location" placeholder="Enter your location/Address" required />
      

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter a password" required />

      <button type="submit" class="btn-submit">Register</button>

      

    </form>

    <a href="Login.jsp" class="login-link">Already have an account? Login here</a>
  </main>

</body>
</html>
