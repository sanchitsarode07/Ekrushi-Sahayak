<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Student Login - CampusVoice</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500&display=swap" rel="stylesheet">

  <style>
    /* Header styles */
    header {
      background: linear-gradient(90deg, #00c6ff, #0072ff);
      padding: 20px 40px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      color: white;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
      font-family: 'Poppins', sans-serif;
    }

    .logo {
      font-size: 28px;
      font-weight: bold;
      text-decoration: none;
      color: #fff;
      letter-spacing: 1px;
    }

    nav ul {
      display: flex;
      gap: 25px;
      list-style: none;
      margin: 0;
      padding: 0;
    }

    nav ul li a {
      color: #fff;
      text-decoration: none;
      font-size: 16px;
      position: relative;
      transition: 0.3s ease;
    }

    nav ul li a::after {
      content: '';
      position: absolute;
      bottom: -4px;
      left: 0;
      width: 0%;
      height: 2px;
      background: #fff;
      transition: width 0.3s ease;
    }

    nav ul li a:hover::after {
      width: 100%;
    }

    @media (max-width: 768px) {
      header {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
      }

      nav ul {
        flex-direction: column;
        gap: 10px;
      }
    }

    /* Body and form styling */
    body {
      margin: 0;
      font-family: 'Poppins', sans-serif;
      background: #f0f4f8;
      color: #333;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    main {
      flex-grow: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 60px 20px;
    }

    .login-container {
      background: white;
      padding: 40px 50px;
      border-radius: 10px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.1);
      width: 100%;
      max-width: 400px;
      text-align: center;
    }

    .login-container h2 {
      margin-bottom: 30px;
      color: #0072ff;
      font-weight: 700;
    }

    .form-group {
      margin-bottom: 20px;
      text-align: left;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      color: #333;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 12px 15px;
      font-size: 1rem;
      border: 1.8px solid #ddd;
      border-radius: 6px;
      transition: border-color 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
      border-color: #00c6ff;
      outline: none;
      box-shadow: 0 0 8px rgba(0,198,255,0.4);
    }

    button {
      background: #00c6ff;
      border: none;
      color: white;
      padding: 14px;
      font-size: 1.1rem;
      width: 100%;
      border-radius: 30px;
      font-weight: 700;
      cursor: pointer;
      box-shadow: 0 6px 12px rgba(0, 198, 255, 0.3);
      transition: background-color 0.3s ease;
    }

    button:hover {
      background: #0072ff;
      box-shadow: 0 8px 15px rgba(0, 114, 255, 0.5);
    }

    .register-link {
      margin-top: 20px;
      display: block;
      font-size: 0.95rem;
      color: #555;
      text-decoration: none;
    }

    .register-link:hover {
      text-decoration: underline;
    }

    footer {
      background: #0072ff;
      color: white;
      text-align: center;
      padding: 15px 10px;
      font-size: 0.9rem;
      font-weight: 500;
      margin-top: auto;
    }
  </style>
</head>
<body>

   <%@ include file="Header.jsp" %>

  <main>
    <div class="login-container">
      <h2>Farmer Login</h2>
      <form action="LoginSuccess.jsp" method="Post">
        <div class="form-group">
          <label for="number">Mobile Number</label>
          <input type="text" id="number" name="number" placeholder="Enter Mobile Number" required />
        </div>
        <div class="form-group">
          <label for="password">Password</label>
          <input type="password" id="password" name="password" placeholder="Enter password" required />
        </div>
        <button type="submit">Login</button>
      </form>
      <a href="Register.jsp" class="register-link">Don't have an account? Register here</a>
    </div>
  </main>
  

</body>
</html>
