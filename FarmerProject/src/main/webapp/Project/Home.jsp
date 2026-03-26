<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome | CampusVoice</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    margin: 0;
    background: linear-gradient(to right, #00c6ff, #0072ff);
    color: white;
    padding-bottom: 60px;
}

.hero-section {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 100px 20px 60px;
}

.hero-section h1 {
    font-size: 48px;
    font-weight: bold;
    margin-bottom: 20px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
}

.hero-section p {
    font-size: 20px;
    max-width: 800px;
    line-height: 1.6;
    margin-bottom: 40px;
    text-shadow: 1px 1px 3px rgba(0,0,0,0.2);
}

.button-group {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
    justify-content: center;
}

.btn {
    border-radius: 30px;
    border: 2px solid white;
    background-color: transparent;
    color: white;
    font-size: 16px;
    font-weight: bold;
    padding: 12px 35px;
    letter-spacing: 1px;
    text-transform: uppercase;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
}

.btn:hover {
    background-color: white;
    color: #0072ff;
    transform: scale(1.05);
}

footer {
    background-color: #111;
    color: #ccc;
    font-size: 14px;
    bottom: 0;
    position: fixed;
    left: 0;
    right: 0;
    text-align: center;
    z-index: 999;
}

footer p {
    margin: 10px 0;
}

footer a {
    color: #3c97bf;
    text-decoration: none;
}
</style>
</head>


<%@ include file="Header.jsp" %>
<div class="hero-section">
    <h1>Welcome to e-Krushi Sahayak</h1>
    <p>Submit your Questions, track updates, and raise your voice for a better campus experience.</p>
    <div class="button-group">
        <a href="Register.jsp" class="btn" color="green">Register</a>
        <a href="Login.jsp" class="btn">Login</a>
    </div>
</div>
<%@ include file="Footer.jsp" %>

</body>
</html>