
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Question</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        form {
            max-width: 400px;
            margin: 0 auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        label {
            font-weight: bold;
        }

        .gender, .course {
            margin: 10px 0;
        }

        input[type="radio"] {
            margin-right: 10px;
        }

        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

  

<h2>Ask Question !</h2>


    <form action="Quesuceess.jsp" method="post">
    
       <label for="name">Full Name:</label>
    <input type="text" id="name" name="name" value="<%= session.getAttribute("name") %>" required>

    <label for="location">Location/Address:</label>
    <input type="text" id="location" name="location" value="<%= session.getAttribute("location") %>" required>
    
          <label for="category">Category :</label>
      <select id="category" name="category" required>
        <option value="" disabled selected>Select Category</option>
        <option value="crop">Crop</option>
        <option value="soil">Soil</option>
        <option value="pest">Pest</option>
        <option value="fertilizer">Fertilizer</option>
        <option value="weather">Weather</option>
      </select>
 
      </br>
       
        </br>
    <label for="question">Ask Question :</label>
      <input type="text" id="question" name="question" placeholder="Enter your question" required />
      
   
<button type="submit" class="btn-submit">Submit</button> 
    </form>

</body>
</html>
