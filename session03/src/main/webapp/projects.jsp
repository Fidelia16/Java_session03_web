<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Danh sách dự án</title>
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
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
      background-color: #fff;
    }
    th, td {
      padding: 12px;
      text-align: left;
      border-bottom: 1px solid #ddd;
    }
    th {
      background-color: #007bff;
      color: white;
    }
    tr:hover {
      background-color: #f1f1f1;
    }
    img {
      width: 100px; /* Đặt kích thước cho ảnh */
      height: auto;
    }
    button {
      background-color: #28a745;
      color: white;
      border: none;
      padding: 10px 15px;
      cursor: pointer;
      margin-right: 5px;
      border-radius: 5px;
      transition: background-color 0.3s;
    }
    button:hover {
      background-color: #218838;
    }
    a {
      color: white;
      text-decoration: none;
    }
  </style>
</head>
<body>
<button><a href="/addProject">Thêm mới dự án</a></button>
<h1>Danh sách dự án</h1>
<table>
  <tr>
    <th>ID</th>
    <th>Name</th>
    <th>Descriptions</th>
    <th>Image</th>
    <th>Action</th>
  </tr>
  <c:forEach var="project" items="${projects}">
    <tr>
      <td>${project.id}</td>
      <td>${project.name}</td>
      <td>${project.descriptions}</td>
      <td><img src="${project.image}" alt="Project Image"/></td>
      <td>
        <button><a href="editProject?id=${project.id}">Chỉnh sửa</a></button>
        <button><a href="deleteProject?id=${project.id}" onclick="return confirm('Bạn chắc chắn muốn xoóa dự án này chứ ?')">Xóa</a></button>
      </td>
    </tr>
  </c:forEach>
</table>
</body>
</html>