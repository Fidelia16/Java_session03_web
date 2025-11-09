<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Cập nhật dự án</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #f4f4f4;
      margin: 0;
      padding: 20px;
    }
    h1 {
      text-align: center;
      color: #333;
    }
    form {
      background-color: #fff;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      max-width: 500px;
      margin: auto;
    }
    label {
      display: block;
      margin-bottom: 8px;
      font-weight: bold;
    }
    input[type="text"] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }
    input[type="submit"] {
      background-color: #007bff;
      color: white;
      border: none;
      padding: 10px 15px;
      cursor: pointer;
      border-radius: 5px;
      transition: background-color 0.3s;
      width: 100%;
    }
    input[type="submit"]:hover {
      background-color: #0056b3;
    }
  </style>
</head>
<body>
<h1>Cập nhật dự án</h1>
<form action="editProject" method="post">
  <input type="hidden" name="id" value="${project.id}"/>
  <label for="name">Name:</label>
  <input type="text" name="name" id="name" value="${project.name}" required/>

  <label for="descriptions">Descriptions:</label>
  <input type="text" name="descriptions" id="descriptions" value="${project.descriptions}" required/>

  <label for="image">Image URL:</label>
  <input type="text" name="image" id="image" value="${project.image}" required/>

  <input type="submit" value="Cập nhật dự án"/>
</form>
</body>
</html>