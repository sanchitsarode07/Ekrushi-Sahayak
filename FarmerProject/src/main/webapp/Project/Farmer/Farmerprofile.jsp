
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>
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

  

<h2>My Profile</h2>


    
    
       <label for="name">Full Name:</label>
    <input type="text" id="name" name="name" value="<%= session.getAttribute("name") %>" required>
    
    
   <label for="number">Mobile Number:</label>
    <input type="text" id="number" name="number" value="<%= session.getAttribute("number") %>" required>
   
   

    <label for="location">Location/Address:</label>
    <input type="text" id="location" name="location" value="<%= session.getAttribute("location") %>" required>
    
       <br></br>
   <label for="password">Password:</label>
    <input type="password" id="password" name="password" value="<%= session.getAttribute("password") %>" required>
   
   
   
   

  <input type="submit" value="Modify">
    

</body>
</html>
