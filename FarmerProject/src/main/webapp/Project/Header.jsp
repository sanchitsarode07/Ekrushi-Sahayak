<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title> Header</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet">


<style>
  header {
    background: linear-gradient(90deg, #2e7d32, #66bb6a); /* Farming Green */
    padding: 20px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: white;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
    font-family: 'Poppins', sans-serif;
  }

  .logo {
    font-size: 28px;
    font-weight: 700;
    text-decoration: none;
    color: #ffffff;
    letter-spacing: 1px;
  }

  nav ul {
    display: flex;
    gap: 25px;
    list-style: none;
  }

  nav ul li a {
    color: #ffffff;
    text-decoration: none;
    font-size: 16px;
    font-weight: 500;
    position: relative;
    transition: all 0.3s ease;
  }

  /* underline animation */
  nav ul li a::after {
    content: '';
    position: absolute;
    bottom: -6px;
    left: 0;
    width: 0%;
    height: 2px;
    background: #c8e6c9; /* light leaf color */
    transition: width 0.3s ease;
  }

  nav ul li a:hover::after {
    width: 100%;
  }

  nav ul li a:hover {
    color: #e8f5e9;
  }

  @media (max-width: 768px) {
    header {
      flex-direction: column;
      align-items: flex-start;
      gap: 12px;
    }

    nav ul {
      flex-direction: column;
      gap: 12px;
    }
  }
</style>


</head>
<body>

  <header>
    <a href="#" class="logo">e-Krushi Sahayak</a>
    <nav>
      <ul>
        <li><a href="Home.jsp">Home</a></li>
        <li><a href="Admin/AdminLogin.jsp">admin</a></li>
        <li><a href="StuLogin">View Profile</a></li>
        <li><a href="#">Contact</a></li>
      </ul>
    </nav>
  </header>

</body>
</html>
